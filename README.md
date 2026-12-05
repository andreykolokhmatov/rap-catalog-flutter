# Рэп-каталог на Flutter

Тот же каталог хип-хоп исполнителей, что в ЛР1 на Compose Multiplatform, на Flutter.
ЛР2 — каркас на моках, ЛР3 — данные из сети, ЛР6 — хранилище и платформа: настройки
и избранное на диске, список без сети, две колонки на широком окне, экспорт избранного в файл.

## Запуск

```bash
flutter pub get              # заодно генерирует lib/l10n/app_localizations*.dart
dart run build_runner build --delete-conflicting-outputs   # после правки DTO
flutter run -d chrome --web-port 8080   # браузер
flutter run -d linux                    # второй таргет (на Windows: -d windows)
```

`--web-port` обязателен: хранилище браузера привязано к адресу, и без постоянного порта
каждый запуск начинается с пустого `localStorage`. В режиме инкогнито хранилище тоже
пустое при каждом открытии.

Если `flutter test`/`flutter run` падает на `WebSocketException ... 503`, системный
прокси перехватывает localhost: добавьте `127.0.0.1,localhost` в `NO_PROXY`.

## Источник данных

[MusicBrainz](https://musicbrainz.org/doc/MusicBrainz_API), как в ЛР1. Моков больше нет.

| Что | Запрос |
|---|---|
| список и поиск | `GET artist?query=tag:"hip hop" AND tag:rap AND (type:person OR type:group) [AND artist:(слово*)]&limit=30&offset=…` |
| деталь | `GET artist/{id}?inc=aliases+tags+artist-rels+url-rels+release-groups&type=album` |
| справка «Об исполнителе» | Викиданные `wbgetentities` → параллельно `en/ru.wikipedia.org/api/rest_v1/page/summary/{title}` |
| фото | `query.wikidata.org/sparql`: P18 у элементов с MBID (P434), один запрос на страницу списка или на деталь со связанными |

MusicBrainz пускает не чаще запроса в секунду, иначе отвечает 503. Поэтому запросы к нему
идут через очередь в `DioClient` (интервал 1,1 с), поиск отправляется через 400 мс после
последнего нажатия, а связанные исполнители берутся из связей в ответе детали, без отдельных
запросов. На 503 экран показывает «слишком много запросов» и «Повторить».

Жанры — теги MusicBrainz, которые совпадают с жанрами каталога (`Genre`), по убыванию голосов.
Фото у всех исполнителей — миниатюра с Викисклада по фото из Викиданных. Адрес миниатюры собирается из MD5 имени файла: `Special:FilePath`
отвечает редиректами без CORS, и в браузере картинка не загрузилась бы. Нет фото
в Викиданных — буквенная плитка. Справка и фото — дополнения с других серверов:
их сбой не роняет экран, сбой MusicBrainz — роняет.

## Раскладка

| Путь | Что это |
|---|---|
| `lib/main.dart`, `lib/app.dart` | вход, корень: `Dio` → API → датасорс → `RepositoryProvider` по интерфейсу, `MultiBlocProvider`, `MaterialApp.router` |
| `common/network/` | `DioClient` (базовый адрес, таймауты, очередь к MusicBrainz, `LogInterceptor` в debug), `sealed LoadException` (нет связи, ошибка сервера, непонятный ответ, нет записи) |
| `common/navigation/` | `go_router`: `ShellRoute` с `AppShell` — общая шапка и раскладка; `/` — список, `/favorites` — избранное, `artist/:id` вложена в оба раздела (глубокая ссылка возвращает в свой раздел), неизвестный адрес — `NotFoundScreen` с переходом на список |
| `common/settings/` | `SettingsStorage` над `SharedPreferencesWithCache` (создаётся в `main` до `runApp`), `SettingsCubit`: тема и язык, одно состояние с `copyWith` |
| `common/layout/` | `AppLayout`: порог 840 точек, `TwoPane`: список слева, деталь справа |
| `common/platform/` | `sealed ExportResult` (сохранено по пути, скачано, не поддерживается, ошибка), `file_export.dart` — условный импорт `file_export_io.dart` (`path_provider` + `dart:io`) или `file_export_web.dart` (`package:web`, скачивание через ссылку) |
| `common/theme/` | `AppColors` (палитры и цвета жанров), `AppTheme` |
| `common/widgets/` | шапка с переключателями, рамка ширины, секция, сообщение, ошибка с «Повторить» |
| `features/artist/domain/` | `ArtistModel` и вложенные модели, `ArtistPage`, `Fetched<T>` (данные и флаг `fromCache`), `IArtistRepository`, `IFavoritesRepository` |
| `features/artist/data/api/` | `ArtistApi` (MusicBrainz), `WikiApi` (Викиданные, Википедия): метод на адрес, возвращают DTO |
| `features/artist/data/dto/` | DTO на `json_serializable`, `*.g.dart` в git; `StoredArtistDto`, `StoredCatalogDto` — формат хранилища, с `toJson` |
| `features/artist/data/data_sources/` | `IArtistDataSource`, `NetworkArtistDataSource`: запрос Lucene, `DioException` → `LoadException`; `ILocalArtistDataSource`, `LocalArtistDataSource` над `SharedPreferencesAsync`: каталог, открытые карточки и избранное — JSON-строкой под своим ключом |
| `features/artist/data/mappers/` | `ArtistDtoMapper.toModel()`: теги → жанры, альбомы, псевдонимы, связанные; `WikidataImagesMapper`: адреса миниатюр; `stored_artist_mapper.dart`: модель ↔ `StoredArtistDto` |
| `features/artist/data/artist_repository.dart` | сеть или хранилище: DTO → модель, справка из Википедии, фото из Викиданных, каждая страница и карточка сохраняются сразу |
| `features/artist/data/favorites_repository.dart` | избранное целыми записями и его экспорт в JSON |
| `features/artist/presentation/bloc/` | `ArtistListCubit` и `ArtistDetailCubit`, состояния — `sealed`; `FavoritesCubit` в корне приложения |
| `features/artist/presentation/view/` | экраны и их виджеты |
| `features/artist/presentation/utils/` | расширения для показа: подписи жанров, факты, год релиза, текст ошибки |
| `lib/l10n/` | ARB на русском и английском |
| `tool/check_arb.dart` | сверяет ключи и параметры во всех ARB |

## Правила

**State manager — `flutter_bloc`, Cubit.** Событий у экранов мало и все они прямые
(«загрузи», «найди»), поэтому публичные методы Cubit проще событий Bloc и не теряют
в проверяемости. Экран рисует состояние и вызывает методы; навигацию делает виджет
через `context.push`, Cubit про неё не знает.

**Состояние — один неизменяемый тип.** Список: `Loading(query) | Loaded(artists, query, total, nextOffset, nextPage) | NotFound(query) | Error(query, error)`,
где `nextPage` — `idle | loading | error` догрузки под списком. Деталь: `Loading | Loaded(artist, related) | NotFound | Error(error)`.
Противоречивых флагов нет.

**Ошибка — не пустой список.** Data-слой бросает `LoadException` наверх, Cubit кладёт её
в `Error`, экран показывает сообщение и «Повторить». Про `dio` и DTO Cubit не знает.
Исключение — справка и фото из Википедии и Викиданных: это дополнения с других серверов, их сбой экран не роняет.

**Строк и цветов в виджетах нет.** Подписи — в ARB, цвета — в `AppColors`/`ColorScheme`.
Проверка ARB:

```bash
dart run tool/check_arb.dart
```

**Данные каталога не переводятся.** Локализуется интерфейс. Исключение, как и в ЛР1, —
справка «Об исполнителе»: у неё есть отдельная русская версия (`biographyRu`), это первый
абзац статьи русской Википедии, а не перевод.

**Сеть или хранилище решает репозиторий.** Сеть ответила — данные сохраняются и отдаются.
`ConnectionLoadException` (нет связи, таймаут) — отдаётся сохранённое с флагом `fromCache`,
экран рисует плашку «показаны сохранённые данные». Сохранённого нет — ошибка уходит дальше,
экран показывает её и «Повторить». Ответ сервера с ошибкой (404, 503) сохранённым не подменяется.
Без сети поиск идёт по всему сохранённому: каталог, открытые карточки, избранное.

**Хранилище читается в `try`.** Не разобралось (битая запись, старый формат) — значит,
сохранённого нет, а не падение на запуске.

**Где лежат данные.** В браузере — `localStorage` (F12 → Application → Local Storage,
ключи `settings.*` и `artists.*`), на Linux — `~/.local/share/<приложение>/shared_preferences.json`.
`SharedPreferences`, `jsonEncode`, `dart:io` и `package:web` есть только в data-слое и `common/`,
в Cubit и виджетах — нет.

**Раскладка — по ширине окна, не по платформе.** От 840 точек список или избранное слева,
деталь справа, нажатие на другую запись меняет деталь, список остаётся на месте. Уже —
одна колонка, деталь поверх списка, «назад» возвращает к нему.

**Экспорт** — JSON с именами, жанрами и ссылками на MusicBrainz. В браузере файл скачивается,
на Linux пишется в папку загрузок, путь показывается на экране. На любой исход — сообщение.
