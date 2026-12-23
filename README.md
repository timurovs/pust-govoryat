# Пусть говорят — итоги 2026

Сайт-галерея. Всё лежит в этой папке: `index.html`, фото (`photos/`, `thumbs/`), видео (`videos/`).

## Как выложить на GitHub Pages
1. Создай на GitHub новый репозиторий, например `pust-govoryat` (публичный).
2. Add file → Upload files → перетащи ВСЁ содержимое этой папки (не саму папку) → Commit.
3. Settings → Pages → Source: "Deploy from a branch", Branch: `main` / `(root)` → Save.
4. Через 1–2 минуты сайт откроется по адресу `https://ТВОЙ-НИК.github.io/ИМЯ-РЕПОЗИТОРИЯ/`.

## Свой домен
Settings → Pages → Custom domain → впиши домен → Save. У регистратора домена добавь CNAME-запись на `ТВОЙ-НИК.github.io`. Поставь галочку Enforce HTTPS, когда она станет доступна.

## Общие голоса, посты, комменты и счётчик (Supabase)
Пока это не сделано, сайт в демо-режиме: каждый видит только свои голоса и комменты.
1. supabase.com → New project.
2. SQL Editor → вставь весь `supabase.sql` → Run.
3. Settings → API: скопируй Project URL и anon public key.
4. В `index.html` найди строку `const SUPABASE={url:'',key:''};` и вставь их туда (на GitHub можно прямо в браузере: открыть файл → карандаш → Commit).

## Поисковики
Сайт закрыт от индексации: в `index.html` стоит `noindex`, а `robots.txt` не пускает роботов к фото и видео. В Google сайт не найдётся, но любой, у кого есть ссылка (или кто найдёт репозиторий), сможет его открыть.
