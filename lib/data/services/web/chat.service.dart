import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:r4m/data/cache/database-keys.dart';
import 'package:r4m/data/services/local/user.service.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:get_storage/get_storage.dart';

import '../../../locator.dart';
import '../../model/default.model.dart';
import '../../model/get-chat-response.dart';
import '../../model/sent-message-response.dart';
import '../../repository/repository.service.dart';
import 'base.api.service.dart';

Repository _repository = locator<Repository>();

class ChatServices {

  static var messageStream = StreamController<List<GetChatResponse>>.broadcast();

  static IO.Socket? socket;

  static initSocket() {
    final box = GetStorage();
    String? value = box.read(DbTable.TOKEN_TABLE_NAME); // Replace with your actual token table name

    if (socket != null || value == null) {
      socket?.close();
      return;
    }

    // Headers map
    Map<String, dynamic> headers = {
      'Authorization': "Bearer $value",
      'Connection':'Upgrade',
      'Upgrade':'websocket',
    };

    // Initializing socket with headers
    socket = IO.io(
      'wss://chat.r4m.io',
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .enableReconnection()
          .setExtraHeaders(headers)
          .build(),
    );

    socket?.auth = headers;

    socket!.connect();

    socket!.onConnect((_) async {
      print("CONNECTION SUCCESSFUL");
      // await getAllMessagesSocket();
    });

    socket!.on('messageSent', (data) async {
      if (data != null) {
        print('messageSent: $data');
        SentMessageResponse _sentMessageResponse = SentMessageResponse.fromJson(data);
        List<GetChatResponse> chats = await _repository.getLocalChatsForMatch(matchID: _sentMessageResponse.matchId ?? "") ?? [];
        int index = chats.indexWhere((chat) => chat.tempId == _sentMessageResponse.tempId);
        if (index != -1) {
          GetChatResponse old = chats[index];
          GetChatResponse newMessage = GetChatResponse(
            content: old.content,
            recipientId: old.recipientId,
            sId: _sentMessageResponse.messageId,
            senderId: userService.user.id,
            viewed: old.viewed,
            type: old.type,
            matchId: old.matchId,
            timestamp: old.timestamp,
            received: old.received
          );
          chats[index] = newMessage;

          print("NEW LENGTH:::  ${chats.length}");

          messageStream.sink.add(chats);

          await storageService.storeItem(
              key: "${DbTable.CHAT_RESPONSE_USER}${_sentMessageResponse.matchId}",
              value: getChatResponseDataListToJson(chats)
          );

        }
      }
    });

    socket!.on('messageReceived', (data) async {
      if (data != null) {
        GetChatResponse chat = GetChatResponse.fromJson(data);
        List<GetChatResponse> chats = await _repository.getLocalChatsForMatch(matchID: chat.matchId??"")??[];
        print(chats.length);
        chats.add(chat);
        messageStream.sink.add(chats);
        await _repository.storeChats(response: chats, matchID: chat.matchId??"");
        print('messageReceived: $data');
      }
    });

    socket!.on('messageDelivered', (data) async {
      if (data != null) {
        print('messageDelivered: $data');
        SentMessageResponse _sentMessageResponse = SentMessageResponse.fromJson(data);
        List<GetChatResponse> chats = await _repository.getLocalChatsForMatch(matchID: _sentMessageResponse.matchId??"")??[];
        int index = chats.indexWhere((chat) => chat.sId == _sentMessageResponse.messageId);
        GetChatResponse? old = chats.firstWhere((chat) => chat.sId == _sentMessageResponse.messageId);
        GetChatResponse newMessage = GetChatResponse(
          content: old.content,
          recipientId: old.recipientId,
          sId: _sentMessageResponse.messageId,
          senderId: userService.user.id,
          viewed: old.viewed,
          type: old.type,
          matchId: old.matchId,
          timestamp: old.timestamp,
          received: true,
        );
        chats.removeAt(index);
        chats.insert(index, newMessage);

        print("NEW LENGTH:::  ${chats.length}");

        messageStream.sink.add(chats);

        await storageService.storeItem(
            key: "${DbTable.CHAT_RESPONSE_USER}${_sentMessageResponse.matchId}",
            value: getChatResponseDataListToJson(chats)
        );

      }
    });

    socket!.on('messageViewed', (data) async {
      if (data != null) {
        print('messageViewed: $data');

        SentMessageResponse _sentMessageResponse = SentMessageResponse.fromJson(data);
        List<GetChatResponse> chats = await _repository.getLocalChatsForMatch(matchID: _sentMessageResponse.matchId??"")??[];
        int index = chats.indexWhere((chat) => chat.sId == _sentMessageResponse.messageId);
        GetChatResponse? old = chats.firstWhere((chat) => chat.sId == _sentMessageResponse.messageId);
        GetChatResponse newMessage = GetChatResponse(
          content: old.content,
          recipientId: old.recipientId,
          sId: _sentMessageResponse.messageId,
          senderId: userService.user.id,
          viewed: true,
          type: old.type,
          matchId: old.matchId,
          timestamp: old.timestamp,
          received: true,
        );
        chats.removeAt(index);
        chats.insert(index, newMessage);

        messageStream.sink.add(chats);

        await storageService.storeItem(
            key: "${DbTable.CHAT_RESPONSE_USER}${_sentMessageResponse.matchId}",
            value: getChatResponseDataListToJson(chats)
        );
      }
    });

    socket!.onError((data) => {
      print("ERROR MESSAGE::: $data")
    });

    socket!.onDisconnect((_) {
      print("DISCONNECTED");
    });
  }

  static closeSocket() {
    socket?.close();
  }

  static checkPendingMessages (String matchID) async {
    List<GetChatResponse> chats = await _repository.getLocalChatsForMatch(matchID: matchID)??[];
    for(var chat in chats){
      if(chat.tempId != null && chat.sId == null){
        GetChatResponse oldMessage = chat;

        int index = chats.indexOf(chat);

        chats.removeAt(index);

        _repository.getLocalChatsForMatch(matchID: matchID);

        sendMessageChange(
          message: chat.content?.message??"",
          matchID: matchID,
          recipientId: chat.recipientId??"",
          tempId: chat.tempId??"",
          index: index
        );
      }
    }
  }

  static sendMessageChange({required String message, required String matchID, required String recipientId, required String tempId, String? type, String? url, int? index }) async {

    Map<String, dynamic> datas = {
      "tempId": tempId,
      "recipientId": recipientId,
      "type": type??"text",
      "content": {
        "message": message
      }
    };

    socket!.emit('sendMessage', datas);

    GetChatResponse res = GetChatResponse(
      content: Content(message: message),
      recipientId: recipientId,
      tempId: tempId,
      senderId: userService.user.id,
      viewed: false,
      type: type??"text",
      matchId: matchID,
      timestamp: DateTime.now().toString(),
      received: false
    );

    List<GetChatResponse> chats = await _repository.getLocalChatsForMatch(matchID: matchID)??[];

    if(index !=null){
      chats.insert(index, res);
      await storageService.storeItem(
          key: "${DbTable.CHAT_RESPONSE_USER}$matchID",
          value: getChatResponseDataListToJson(chats)
      );
    }else{
      _repository.storeChats(response: [res], matchID: matchID);
    }


  }


  static markMessagesViewed({required List<String> messageIds}) async {
    if(messageIds.isNotEmpty){
      socket!.emit('markMessagesViewed', messageIds);
    }
  }

  static iAmTyping({required String recipientId, required bool isTyping}) async {
    Map<String, dynamic> datas = {
      "typing": isTyping,
      "recipientId": recipientId
    };
    socket!.emit('typing', datas);
  }

  static Future<Either<ResModel, List<GetChatResponse>>> getChat({required String matchId}) async {
    try {
      Response response = await connect().get("chat/messages/$matchId");
      return Right(getGetChatResponseDataListFromJson(response.data));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }


}