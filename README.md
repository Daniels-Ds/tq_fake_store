# FakeStore app 🛍
Тестовой Flutter-приложение для отображения списка товаров с API:
* Splash-screen при загрузке приложения

![tq1](https://github.com/user-attachments/assets/4f83962a-971e-44fe-bbb2-bb2cd56966dd)

* Onboarding экран при первом запуске

![tq2](https://github.com/user-attachments/assets/064cd212-fc48-4516-b7e4-abe191753226)

* Загрузка списка товаров с API

![tq3](https://github.com/user-attachments/assets/bad4a459-a8c3-49d4-8050-759e2d7b6bc3)

* Пагинация (подгрузка при скролле)
* Pull-to-refresh

![tq4](https://github.com/user-attachments/assets/a8f0a055-98d7-4dce-92f3-be92c9219974)

![tq5](https://github.com/user-attachments/assets/1c5cf064-25f2-4ff6-b02c-5264f6348480)

* Обработка ошибок сети
* Отображение состояния загрузки
* Заглушка при отсутствии изображений



## Архитектура 🏗
Проект разделен на слои:
* presentation/ UI
* domain / бизнес-логика и интерфейсы
* data / работа с api и маппинг
* core / общие зависимости

## Используемые технологии 🛠
* Flutter
* Provider (state management)
* Dio (Работа с сетью)
* SharedPreferences
* Clean rchitecture principles

## Запуск проекта 🚀
1. Клонировать репозиторий
2. Выполнить: "flutter pub get"
3. Запустить: "flutter run"

## API 🌐
Используется публичный API:
https://fakestoreapi.com/

## Обработка ошибок ⚠️
* перехват сетевых ошибок
* Отображение сообщения при отсутствии интернета
* Обработка ошибок загрузки изображений
