import 'package:flutter/material.dart';

class ContactModel {
  final String name;
  final String lastMessage;
  final String time;
  final String online;
  final bool isOnline;
  final Color avatarColor;
  final String? callDate;

  ContactModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarColor,
    required this.online,
    required this.isOnline,
    this.callDate,
  });
}

List<ContactModel> chatList = [
  ContactModel(
    name: "Амир",
    lastMessage: "Салам! Пошли в компы?",
    time: "19:30",
    avatarColor: Colors.blueAccent,
    online: "Не в сети",
    isOnline: false,
    callDate: null,
  ),
  ContactModel(
    name: "Красотка)",
    lastMessage: "Приветик) Отведешь в рестик?",
    time: "19:15",
    avatarColor: Colors.orange,
    online: "В сети",
    isOnline: true,
    callDate: "Сегодня",
  ),
  ContactModel(
    name: "Алихан",
    lastMessage: "Погнали в майн?",
    time: "18:02",
    avatarColor: Colors.pinkAccent,
    online: "Не в сети",
    isOnline: false,
    callDate: null,
  ),
  ContactModel(
    name: "Папа",
    lastMessage: "Здарова, сын. Завтра вечером помой мою машину.",
    time: "Вчера",
    avatarColor: Colors.blue,
    online: "Не в сети",
    isOnline: false,
    callDate: null,
  ),
  ContactModel(
    name: "Сестренка",
    lastMessage: "Затопите завтра вечером печку, а то приеду и замерзну!",
    time: "Вчера",
    avatarColor: Colors.blueGrey,
    online: "В сети",
    isOnline: true,
    callDate: null,
  ),
  ContactModel(
    name: "Куратор работа",
    lastMessage: "Если завтра не выполнишь план - уволен!",
    time: "Вчера",
    avatarColor: Colors.redAccent,
    online: "Не в сети",
    isOnline: false,
    callDate: null,
  ),
  ContactModel(
    name: "Geeks",
    lastMessage: "Завтра вечером у вас 3 менти, помогите им усвоить материал",
    time: "Вчера",
    avatarColor: Colors.yellow,
    online: "Не в сети",
    isOnline: false,
    callDate: null,
  ),
  ContactModel(
    name: "Мама",
    lastMessage: "Послезавтра вечером у нас семейный ужин. Не опоздай!",
    time: "Позавчера",
    avatarColor: const Color.fromARGB(255, 133, 133, 133),
    online: "Не в сети",
    isOnline: false,
    callDate: "Сегодня",
  ),
  ContactModel(
    name: "Странный тип",
    lastMessage: "Можешь одолжить 5000?",
    time: "Позавчера",
    avatarColor: const Color.fromARGB(255, 255, 154, 59),
    online: "В сети",
    isOnline: true,
    callDate: null,
  ),
  ContactModel(
    name: "Синематика",
    lastMessage: "Вы уже 6-й раз за неделю отменяете билет, мы блокируем вас.",
    time: "Позавчера",
    avatarColor: const Color.fromARGB(255, 59, 193, 255),
    online: "В сети",
    isOnline: true,
    callDate: null,
  ),
  ContactModel(
    name: "Нурайым",
    lastMessage:
        "Забери из садика своего племянника послезавтра вечером, ладно?",
    time: "Позавчера",
    avatarColor: Colors.deepOrange,
    online: "Не в сети",
    isOnline: false,
    callDate: "Вчера"
  ),
  ContactModel(
    name: "Mbank",
    lastMessage: "Здравствуйте, на вас оформили кредит в размере \$1 000 000",
    time: "Позавчера",
    avatarColor: const Color.fromARGB(255, 9, 197, 65),
    online: "Не в сети",
    isOnline: false,
    callDate: null,
  ),
  ContactModel(
    name: "Куратор уник",
    lastMessage: "Вы прошли на программу обмена на Марс!",
    time: "Позавчера",
    avatarColor: const Color.fromARGB(255, 252, 0, 0),
    online: "В сети",
    isOnline: true,
    callDate: "2 дня назад"
  ),
];