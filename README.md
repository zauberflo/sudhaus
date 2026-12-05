# Sudhaus – Brauplaner für den Edelhelfer Brauverein

Sudhaus läuft als Webseite auf **GitHub Pages**. Die Daten (Rezepte, Sude, Lager) liegen in **Supabase**. Beides ist im Gratis-Tarif kostenlos.

## Inhalt dieses Ordners

| Datei | Wofür |
| --- | --- |
| `index.html` | die App |
| `config.js` | Verbindung zu eurer Supabase-Datenbank (einmal ausfüllen) |
| `ingredients.json`, `profiles.json` | Zutatendatenbank, Bierstile, Standardprofile |
| `manifest.json`, `icon-*.png` | damit Sudhaus am Handy wie eine App aussieht |

## Einrichten in 5 Schritten (etwa 1 Stunde)

### 1. Supabase-Projekt anlegen
1. Auf supabase.com ein Konto anlegen (geht auch mit dem GitHub-Konto).
2. **New project**: Name `sudhaus`, ein Datenbank-Passwort vergeben und gut aufheben, Region **Central EU (Frankfurt)**.
3. Warten, bis das Projekt bereit ist (1–2 Minuten).

### 2. Datenbank einrichten
1. Links **SQL Editor** → **New query**.
2. Den kompletten Inhalt von `schema.sql` (liegt in der ZIP neben dem Ordner `sudhaus`, kommt nicht auf GitHub) einfügen → **Run**. Es sollte „Success“ erscheinen.

### 3. Zugang absichern und Mitglieder anlegen
1. **Authentication** → **Sign In / Providers**: **Allow new users to sign up** ausschalten und speichern. So kann sich niemand Fremdes selbst registrieren.
2. **Authentication** → **Users** → **Add user** → **Create new user**: E-Mail und ein Startpasswort eingeben, **Auto Confirm User** anhaken. Für jedes Mitglied wiederholen und das Passwort persönlich weitergeben.
3. Die Schlüssel holen: **Project Settings** → **API Keys** (oder **Connect** oben): **Project URL** und **Publishable key** kopieren. (Ältere Projekte: „anon public“-Key.)

### 4. App auf GitHub stellen
1. Auf github.com ein Konto anlegen.
2. **New repository**: Name `sudhaus`, **Public**, anlegen.
3. Auf **uploading an existing file** klicken, auf **choose your files** klicken und alle Dateien aus dem Ordner `sudhaus` auswählen (es gibt keine Unterordner). Unten **Commit changes**.
4. In der Liste `config.js` öffnen → Stift-Symbol → die zwei Werte aus Schritt 3 eintragen → **Commit changes**.
5. **Settings** → **Pages** → bei **Branch** `main` und `/ (root)` wählen → **Save**. Nach 1–2 Minuten steht oben die Adresse, z. B. `https://DEIN-NAME.github.io/sudhaus/`.
6. Zurück in Supabase: **Authentication** → **URL Configuration** → **Site URL** auf diese Adresse setzen (für „Passwort vergessen“).

### 5. Eure Daten umziehen
1. In der bisherigen Sudhaus-App bei Claude: **Daten** → **Sudhaus-Sicherung herunterladen**.
2. In der neuen App anmelden → **Daten** → **Sudhaus-Sicherung wählen** → die Datei auswählen.

Fertig. Am Handy die Adresse öffnen und über das Browser-Menü **Zum Home-Bildschirm** hinzufügen.

## Mitglieder verwalten (in der App)
1. Einmalig: In Supabase **SQL Editor** → **New query** → den Inhalt von `mitglieder.sql` einfügen → **Run**. Wer bei Supabase schon ein Konto hat, wird übernommen; das zuerst angelegte Konto bekommt die Rolle **Verwaltung**.
2. In Supabase **Authentication** → **Sign In / Providers**: **Allow new users to sign up** wieder **einschalten**. Fremde können trotzdem kein Konto anlegen: Nur freigeschaltete E-Mail-Adressen werden angenommen.
3. Ab jetzt in Sudhaus: **Mehr** → **Mitglieder** → E-Mail und Name eintragen → **Freischalten**.
4. Das neue Mitglied öffnet Sudhaus, klickt **„Neu hier? Konto anlegen“**, wählt ein Passwort und bestätigt die E-Mail von Supabase.

## Gut zu wissen
- **Pause im Gratis-Tarif:** Supabase pausiert kostenlose Projekte nach längerer Zeit ohne Nutzung. Dann im Supabase-Dashboard auf **Restore** klicken; die Daten bleiben erhalten.
- **Sicherung:** Regelmäßig unter **Daten** eine Sicherung herunterladen.
- **Updates:** Neue Versionen von `index.html` (oder den `.json`-Dateien) einfach wie in Schritt 4.3 hochladen und überschreiben. `config.js` dabei nicht überschreiben.
- **Der Schlüssel in `config.js` ist öffentlich** – das ist so gedacht. Zugriff auf die Daten haben trotzdem nur angemeldete Mitglieder (Regeln in `schema.sql`).
