import 'package:flutter/material.dart';

class ChatModel {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;
  final Color avatarColor;
  final String avatarInitial;
  final bool isArchived;

  const ChatModel({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.isOnline = false,
    required this.avatarColor,
    required this.avatarInitial,
    this.isArchived = false,
  });
}
