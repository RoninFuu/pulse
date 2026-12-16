# Pulse

Gra rytmiczna na palce z edytorem poziomów. Wgrywasz własny utwór, robisz do niego poziom (automatycznie albo nagrywając stukaniem i jazdą palcem), udostępniasz go znajomym razem z utworem i rywalizujecie w rankingu.

- Gra: jeden plik `index.html` (GitHub Pages).
- Dane: Supabase — tabele `levels` i `scores`, publiczny schowek `songs`. Konfiguracja bazy: `supabase-setup.sql`.
- Adres i klucz Supabase są w `index.html` (`SB_URL`, `SB_KEY`; klucz `anon` jest publiczny z założenia).
