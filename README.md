# Пусть говорят — итоги 2026

Сайт-галерея. Всё лежит в этой папке: `index.html`, фото (`photos/`, `thumbs/`), видео (`videos/`).

## Как выложить на GitHub Pages
1. Создай на GitHub новый репозиторий, например `pust-govoryat` (публичный).
2. Add file → Upload files → перетащи ВСЁ содержимое этой папки (не саму папку) → Commit.
3. Settings → Pages → Source: "Deploy from a branch", Branch: `main` / `(root)` → Save.
4. Через 1–2 минуты сайт откроется по адресу `https://ТВОЙ-НИК.github.io/ИМЯ-РЕПОЗИТОРИЯ/`.

## Свой домен
Settings → Pages → Custom domain → впиши домен → Save. У регистратора домена добавь CNAME-запись на `ТВОЙ-НИК.github.io`. Поставь галочку Enforce HTTPS, когда она станет доступна.

## Общие голоса, комменты и счётчик (Firebase)
Пока это не сделано, сайт в демо-режиме: каждый видит только свои голоса и комменты.
1. console.firebase.google.com → Create a project (Google Analytics можно выключить).
2. Build → Firestore Database → Create database → регион в Европе (например `eur3`) → Start in production mode.
3. Вкладка Rules → удали всё и вставь содержимое `firestore.rules` → Publish.
4. ⚙ Project settings → General → Your apps → значок `</>` (Web) → любое имя, Firebase Hosting НЕ включать → Register app.
5. Скопируй значения `apiKey`, `authDomain`, `projectId`, `appId` в строку `const FIREBASE={...}` в `index.html`.

Удалить неприятный коммент: консоль Firebase → Firestore Database → коллекция `comments` → документ → Delete.

## Поисковики
Сайт закрыт от индексации: в `index.html` стоит `noindex`, а `robots.txt` не пускает роботов к фото и видео. В Google сайт не найдётся, но любой, у кого есть ссылка (или кто найдёт репозиторий), сможет его открыть.
