# Changelog

## v1.187.0 — 2026-12-18

- **Plugins deinstallieren.** Eine Lösung mit einem Plugin, das HiCAD gerade geladen hat, lässt sich jetzt deinstallieren:
  Die gesperrte Datei wird weggeräumt statt gelöscht. Das Plugin bleibt bis zum nächsten Start von HiCAD im Speicher und
  ist danach weg; die weggeräumte Datei löscht MSTools später selbst.
- **Ruhigeres Update-Zeichen.** Das Import-Symbol bleibt, wie es ist; liegen Updates bereit, kommt nur eine kleine blaue
  Zahl dazu – kein Rot und kein großer Kreis mehr. Der Pfeil für Updates zeigt überall nach unten (⬇).
- Die Rückfrage beim Deinstallieren einer Lösung ohne Befehl nennt den Titel der Lösung statt „X gehört zur Lösung X“.

## v1.186.0 — 2026-12-18

- **Übersicht „Lösungen und Consulting-Portal“.** Jeder Punkt hat ein Symbol. Nach dem Schließen eines geöffneten Fensters
  kommt man in die Übersicht zurück – außer es wurde etwas installiert, dann geht es zurück zu HiCAD.
- **Zustand der Einrichtung.** Der Punkt „Zugang zum Consulting-Portal“ ist grün hinterlegt, wenn der Zugang gespeichert
  ist und das Portal antwortet, und schwach rot, wenn er fehlt oder nicht geht. MSTools prüft das beim Öffnen der Übersicht.
- **„Ansicht als“ zeigt das Portal richtig.** In der Vorschau als „ISD intern“ oder als eingetragener Kollege erscheint
  der Punkt „Lösungen und Consulting-Portal …“ jetzt so, wie ihn diese Kollegen sehen. Bisher blendete die Vorschau ihn
  immer aus; die Kollegen selbst hatten ihn schon. Kunden sehen ihn weiterhin nie.

## v1.185.0 — 2026-12-18

- **Lösungen, die in HiCAD selbst starten.** Die Gruppe heißt jetzt „Installierte Lösungen (Start in HiCAD)“. An jeder
  Zeile steht, wie die Lösung zum Zug kommt: „eigenes Plugin“, „läuft mit HiCAD-Befehl“, „Taste S“ oder „ergänzt HiCAD“.
  MSTools leitet das aus den installierten Dateien ab; nennt der Hersteller den Aufruf im Paket (Manifest „aufruf“), gilt
  sein Text.
- Die Zeilen starten nichts: Ein Klick sagt in der Statuszeile, wie die Lösung aufgerufen wird; der Tooltip erklärt es
  ausführlich. Ansehen und Deinstallieren über den Rechtsklick.
- Als Name steht der Titel der Lösung aus dem Portal statt des Projektnamens, sobald MSTools das Portal einmal gelesen hat.

## v1.184.0 — 2026-12-18

- **Ein Fenster statt vieler Menüpunkte.** Import ▾ → „Lösungen und Consulting-Portal …“ öffnet ein Fenster mit allen
  Möglichkeiten in drei Abschnitten (Lösung holen, Installiertes, Einrichten) – jede mit einem Satz, was sie tut. Das
  Import-Menü selbst ist wieder kurz.
- **Lösungen ohne Befehl sind sichtbar.** Installierte Lösungen, die in HiCAD selbst arbeiten und keinen Befehl haben,
  stehen in der Seitenleiste unter „Installierte Lösungen (ohne Befehl)“. Ein Klick zeigt, was installiert ist; per
  Rechtsklick lässt sich die Lösung deinstallieren.
- **Freigabe.** Befehle aus installierten Lösungen (Consulting-Portal, Paket eines Kollegen) stehen nicht mehr in der
  eigenen Freigabe und können nicht auf das eigene GitHub hochgeladen werden; das Fenster sagt, welche es betrifft.

## v1.183.0 — 2026-12-18

- **HiDrive-Links im Katalog.** Lösungen, deren Link im Portal eine HiDrive-Freigabe ist, werden jetzt wie bei
  „Lösung über Link installieren“ direkt geladen (bisher kam die Freigabe-Seite statt der Datei).
- **Klare Meldung, wenn kein Paket kommt.** MSTools sagt, ob der Link ein Setup-Programm, eine Seite (Anmeldung, Freigabe
  eines Ordners) oder etwas anderes liefert – statt nur „keine ZIP“.
- **Paket ansehen.** Die Vorschau vor der Installation hat die Knöpfe „Paket öffnen“ (Inhalt der ZIP im Explorer) und
  „Im Ordner zeigen“.
- **Katalogfenster.** Die Quellen-Knöpfe erscheinen nur noch, wenn es mehr als eine Quelle gibt, und heißen dann
  „Quellen ein- und ausblenden“.
- **Update, das keines ist.** Nennt das Portal eine neuere Version, liefert der Link aber nur die schon installierte
  Fassung, sagt MSTools das und zeigt dieses Update nicht weiter an, bis das Portal eine höhere Version nennt.

## v1.182.0 — 2026-12-18

- **Zurück zu HiCAD.** Nach einer Installation aus dem Portal-Fenster fragt MSTools: „Zurück zu HiCAD“ schließt das
  Portal-Fenster und holt HiCAD nach vorn, „Im Portal bleiben“ lässt es offen. Der Text nennt die Gruppe, in der die neuen
  Befehle stehen; die Gruppe wird aufgeklappt. Bei der Mehrfachauswahl kommt die Rückfrage einmal am Ende.
- **Lösungen ohne Befehl.** Bringt eine Lösung keinen Befehl für MSTools mit (sie arbeitet in HiCAD selbst), sagt der
  Abschlusstext das ausdrücklich und verweist auf „Installierte Lösungen …“.
- **Paket älter als im Portal genannt.** Liefert der Link im Portal noch ein älteres Paket als die genannte Version, sagt
  MSTools das nach der Installation deutlich und bietet dasselbe Update nicht endlos wieder an.

## v1.181.0 — 2026-12-18

- **Consulting-Portal: Projekt-Abfrage.** MSTools liest die Lösungen jetzt über die neue Abfrage des Portals
  (`hcs/v1/projects`, nur lesend, ab Rolle ISD-Mitarbeiter, Anmeldung mit Benutzer und Anwendungspasswort).
  Damit funktionieren „Consulting-Lösungen …“, „Nach Update suchen“ und „Alles aktualisieren“ für Lösungen aus dem Portal.
- **Updates über die Projekt-GUID.** Installierte Lösungen werden über ihre Projekt-GUID mit dem Portal verglichen
  (bisher nur über den Projektnamen, den das Portal nicht kennt).
- **Mehrfachauswahl aus dem Portal.** Die ZIP „Auswahl für Installation“ aus dem Portal lässt sich über
  „Lösung oder Portal-Auswahl aus ZIP installieren …“ einlesen: MSTools zeigt, welche Lösungen einen Download haben,
  lädt sie nacheinander und installiert jede mit der gewohnten Vorschau.
- **Werte aus dem Portal.** Beim Installieren aus dem Portal kommt der Ansprechpartner Technik an die Befehle
  („Fehler melden“ geht dorthin). Nur Admin: „Werte aus dem Portal aktualisieren (Admin) …“ zeigt je installierter Lösung,
  was das Portal liefert, und übernimmt Ansprechpartner, fehlende Stichwörter und eine fehlende Beschreibung.
- Der Link des Portals ist nicht an eine Version gebunden: Weicht die Version des Pakets von der im Portal ab,
  gibt es einen Hinweis in der Vorschau statt eines Abbruchs.

## v1.180.0 — 2026-12-17

- **„Ansicht als“ mit Ordnern.** Die Einträge aus dem Lizenzregister stehen in zwei Ordnern: „Kunden“ (Lizenznummern) und
  „Intern“ (persönliche Kennungen), jeweils nach Namen sortiert und mit Anzahl. Persönliche Kennungen heißen jetzt
  „Intern …“ statt „Kunde …“, ohne den Vorsatz „USER:“.
- **Hinweis am Update.** Update-Fenster und Statuszeile sagen schon vor dem Laden, dass das Update ohne Neustart von HiCAD
  wirksam wird (wenn MSTools über den Starter läuft).

## v1.179.0 — 2026-12-17

- **Werkzeug deinstallieren.** Rechtsklick auf ein Werkzeug in der Seitenleiste oder im Werkzeugkasten →
  „Deinstallieren…“ (ISD intern und Admin). Der Eintrag verschwindet aus der Werkzeugliste und aus den Favoriten;
  Startskript und zugehörige Dateien werden nicht gelöscht, sondern nach `%LOCALAPPDATA%\\MSTools\\entfernt` verschoben.
  Was ein anderes Werkzeug noch braucht, bleibt liegen. Andere HiCAD-Installationen werden nur mit aufgeräumt, wenn
  sie dieselbe Werkzeugliste benutzen.
- Gehört das Werkzeug zu einer installierten Lösung, wird nach Rückfrage die ganze Lösung deinstalliert
  (wie unter Import ▾ → „Installierte Lösungen …“).
- „Löschen…“ bleibt wie bisher: nur der Eintrag, die Dateien bleiben.

## v1.178.0 — 2026-12-17

- **Update ohne HiCAD-Neustart.** MSTools besteht jetzt aus einem kleinen Starter (`exe\\Plugins\\MSTools.dll`) und der
  Kerndatei (`exe\\Plugins\\MSTools\\MSTools.Kern.bin`). HiCAD sperrt nur den Starter. Ein Update tauscht die Kerndatei
  sofort und lädt sie beim Schließen des Update-Fensters neu; Seitenleiste und Werkzeugkasten sind danach aktuell.
  Der Starter selbst wird wie bisher nach dem Beenden von HiCAD ersetzt.
- **Hilfe ▾ → „MSTools neu laden“** lädt die Kerndatei von Hand neu.
- **Einmalig:** Das Update auf diese Version braucht noch den HiCAD-Neustart, weil der Starter erst damit ankommt.
- Stil-Dateien werden mit Fassungsnummer geladen, damit nach dem Nachladen nicht die Stile der alten Fassung gelten.
- Neue Menüpunkte im HiCAD-Menü können erst nach dem nächsten HiCAD-Start erscheinen.

## v1.177.0 — 2026-12-17

- **Symbole im Import-Menü.** Vor jedem Punkt steht ein erkennbares Symbol: GitHub-Marke, Weltkugel für das
  Consulting-Portal, Paket für die ZIP, Kette für den Link, Ordner für „Aus Datei“, Liste für „Installierte Lösungen“.
- **Symbolgröße im unteren Bereich.** Der Regler geht jetzt von 24 bis 128 Bildpunkten statt von 16 bis 64: ganz klein
  bleibt das Symbol erkennbar, dafür lässt es sich doppelt so groß ziehen wie bisher.

## v1.176.0 — 2026-12-17

- **Korrektur für verlegte Ordner.** Liegt `custom` bzw. `sys` laut `exe\\filegrup.dat` nicht unter der HiCAD-Installation
  und liegen Werkzeugdateien noch am alten Platz, fragt MSTools einmal je Sitzung, ob sie in den eingestellten Ordner
  kopiert werden sollen. Kopiert werden Startskript und Dateien der Werkzeuge aus der Liste; die alten Dateien bleiben,
  Neueres im Ziel wird nicht überschrieben. Ein „Nein“ wird gemerkt; der Punkt steht dann unter Hilfe ▾.
- 4 neue Tests.

## v1.175.0 — 2026-12-17

- **custom-Ordner an anderer Stelle.** Wo `custom` und `sys` liegen, liest MSTools jetzt je HiCAD-Installation aus
  `exe\\filegrup.dat` (Y: bzw. Z:). Werkzeuge werden dorthin installiert und von dort gestartet, auch wenn der
  Ordner nicht unter der HiCAD-Installation liegt. Vorher landeten sie immer unter der Installation; Werkzeuge, die
  ihre Dateien über HiCAD suchen (z. B. Varianten), fanden sie dann nicht.
- Schon installierte Dateien am alten Platz werden weiter gefunden; beim nächsten Installieren bzw. Update gehen sie
  in den eingestellten Ordner.
- Lösungs-Installer: die erste Zeile der `filegrup.dat` (ohne Kennbuchstaben) wurde als Laufwerk „C“ gelesen und
  hat den eingestellten Szenen-Ordner verdeckt – behoben.
- 5 neue Tests.

## v1.174.0 — 2026-12-17

- **Updates für installierte Lösungen.** MSTools fragt einmal je Sitzung im Hintergrund, ob Portal bzw. Katalog für eine
  installierte Lösung eine höhere Version anbieten. Dann: Kennzeichen „⬆ Version“ am Befehl, Zahl am Import-Knopf,
  Eintrag im Import-Menü. Rechtsklick am Befehl: „Update … installieren …“ (laden, prüfen, Vorschau, installieren)
  und „Nach Update suchen“.
- **Herkunft am Befehl.** Der Rechtsklick zeigt Lösung, installierte Version und Quelle; ein Download im Portal-Fenster
  steht jetzt mit der Quelle „Consulting-Portal“ im Register.
- Nur für interne Kollegen (wie die übrigen Lösungs-Punkte); ohne installierte Lösung gibt es keine Abfrage.
- **Alles aktualisieren.** Oberster Punkt im Import-Menü: prüft Werkzeuge auf GitHub und Lösungen im Portal und
  aktualisiert beides (Lösungen je mit Vorschau).
- **Herkunftszeichen.** Neben der Version zeigt eine Weltkugel, dass der Befehl aus dem Consulting-Portal kommt
  (Paketzeichen: aus einer Datei); der Tooltip nennt Lösung, Version und Quelle.
- 3 neue Tests.

## v1.173.0 — 2026-12-17

- **Fehler melden geht an den Hersteller des Werkzeugs.** Ist am Befehl ein Ansprechpartner Technik hinterlegt
  (`meldenAn` in der Werkzeugliste), gehen „Fehler melden“ und „Verbesserung vorschlagen“ dorthin, sonst wie bisher
  an den Betreiber von MSTools. Bei mehreren Adressen gilt die erste gültige.
- Die Adresse kommt beim Installieren einer Lösung aus den internen Angaben des Katalogs bzw. Portals
  (`intern.mailTechnik`) oder aus dem Feld `mailTechnik` des Paket-Manifests; bei einer neuen Paketversion ohne
  Angabe bleibt die bisherige.
- 12 neue Tests.

## v1.172.0 — 2026-12-17

- **Lösung aus ZIP: Befehl in der Werkzeugliste.** Enthält ein Consulting-Paket keine `werkzeug.json`, aber ein Makro,
  das ein Programm startet (`FUNC sNet.StartAssembly…`), legt MSTools daraus einen Befehl an: Titel, Beschreibung,
  Version und HiCAD-Versionen aus dem Paket, Gruppe „Ohne Gruppe“ (von dort verschieben), vorläufiges Symbol.
  Gestartet wird über ein kleines Startskript neben dem Makro; „Entfernen“ räumt es wieder weg.
- **Belegte Tasten bleiben.** Bringt so ein Paket ein Tastenmakro für eine schon belegte Taste mit, bleibt die Taste
  zunächst wie sie ist. In der Vorschau wählbar: bleibt, ersetzen (mit Sicherung) oder auf eine freie Taste legen.
- Neue Paketversion: der Befehl wird dort aktualisiert, wohin er verschoben wurde; ein selbst gewähltes Symbol bleibt.
- Titel des Pakets wird auch gelesen, wenn er im Manifest als einfacher Text steht (einsprachige Pakete).
- 7 neue Tests. Start aus der Liste in HiCAD noch nicht abgenommen.

## v1.171.0 — 2026-12-17

### Geändert
- **Lösungen installieren – Optionen des Pakets:** Nennt ein Consulting-Paket eine Wahl (zum Beispiel die Sprache der Vorlagen), kopiert MSTools nur noch die Dateien der vorgewählten Variante statt aller Varianten. Die Vorschau zeigt, welche Variante gilt. Selbst umstellen lässt sich die Wahl in MSTools noch nicht.
- **Hinweis bei HELiOS-Bedingungen:** Knüpft ein Paket Dateien an eine HELiOS-Version, weist die Vorschau darauf hin, dass MSTools das nicht prüfen kann.
- **Portal – nur veröffentlichte Versionen:** Eine Version, die in `hicad-consulting-versionen.json` als nicht zu veröffentlichen markiert ist, geht nicht mehr ins Portal; übertragen wird die neueste freigegebene.
- **Portal – neue Dateinamen:** Der Leistungsumfang mit dem neuen Namen `Consulting-solution_<Projekt>_Scope` wird nicht mehr als Projektbeschreibung hochgeladen.
- **Portal – Änderungszeilen:** Zeilen ohne Vorsatz („Neu: “, „Änderung: “, „Korrektur: “) meldet die Prüfung vor dem Hochladen; geändert wird nichts.

## v1.170.0 — 2026-12-17

### Geändert
- **Download-Punkte für alle internen Kollegen:** Consulting-Portal, weitere GitHub-Konten, Consulting-Lösungen, Lösung aus ZIP bzw. über Link und installierte Lösungen sehen jetzt alle Arbeitsplätze mit ISD-Lizenz und alle Kollegen mit eingetragenem Benutzer – auch wenn ihr Rechner eine andere Lizenznummer hat. Kunden sehen sie weiterhin nicht.

## v1.169.0 — 2026-12-17

### Geändert
- **Anmeldung im Portal-Fenster bleibt erhalten:** Auf der Anmeldeseite des Consulting-Portals ist „Angemeldet bleiben“ vorgewählt, und die Sitzung übersteht das Schließen des Fensters und von HiCAD. Die Anmeldung gilt für alle HiCAD-Versionen auf dem Rechner. Zugangsdaten speichert MSTools dabei nicht.

## v1.168.0 — 2026-12-17

### Neu
- **Lösungen nach Kollege bzw. Quelle ein- und ausblenden:** Im Katalog „Consulting-Lösungen“ steht über der Liste je Quelle ein Umschalter mit der Anzahl ihrer Lösungen. Per Rechtsklick merkt man sich „meine Quelle“ (★) – eigene Quellen sind beim Öffnen immer zu sehen, die der Kollegen blendet man mit einem Klick dazu. „Nur meine“ und „Alle“ schalten in einem Schritt um; die Wahl wird je Benutzer gemerkt. Installierte Lösungen bleiben immer sichtbar.
- **Version je Quelle:** Die Liste zeigt je Lösung, von wem sie kommt und welche Version jede Quelle anbietet (z. B. „ISD 2.0 · Kollege 1.9“).

## v1.167.0 — 2026-12-17

### Geändert
- **Hardware-ID aus mehreren Hardware-Teilen:** Die Kennung „HW-…“ wird jetzt aus vier Teilen zusammengesetzt – Geräte-UUID, Seriennummer des Geräts, Seriennummer der Hauptplatine und Prozessor-Kennung – und zu einer Nummer verrechnet. Das Lizenzfenster zeigt, aus wie vielen Teilen sie gebildet wurde. Die Kennung aus 1.166.0 wird weiter erkannt. Festplatte und Netzwerkkarte gehören bewusst nicht dazu, weil sie getauscht werden.

## v1.166.0 — 2026-12-17

### Geändert
- **Hardware-ID für die Gerätebindung:** MSTools liest eine Kennung aus der Hardware des Rechners („HW-…“, abgeleitet aus der Geräte-UUID und der Seriennummer der Hauptplatine). Sie übersteht eine Neuinstallation von Windows. Die bisherige Gerätekennung „PC-…“ gilt weiter; passt eine der beiden, ist das Gerät erkannt.
- **Immer in der Lizenzanfrage:** Jede Anfrage enthält „Hardware-ID“ und „Gerätekennung“. „Lizenzanfrage einfügen“ vermerkt sie am Eintrag, ohne etwas zu sperren.
- **Schalter je Lizenz:** „Gerätebindung verwenden“ entscheidet, ob die Freigabe nur auf den vermerkten Geräten gilt. Aus = die Geräte sind nur vermerkt.

## v1.165.0 — 2026-12-17

### Neu
- **Gerätebindung (Lizenzierung):** Je Kunde bzw. Kollege lassen sich Gerätekennungen („PC-…“) eintragen. Ohne Eintrag gilt die Freigabe wie bisher auf jedem Rechner; mit Einträgen nur auf diesen Geräten – auf einem anderen Rechner zeigt MSTools keine Werkzeuge aus dieser Freigabe und nennt den Grund. Veröffentlicht werden nur Fingerabdrücke der Gerätekennungen.
- **Lizenzanfrage mit Gerätekennung:** Die Anfrage enthält die Gerätekennung des Rechners (abgeleitete Kennung, kein Rechnername). „Lizenzanfrage einfügen“ schlägt sie zum Eintragen vor; bei einem schon gebundenen Eintrag fragt MSTools, ob das weitere Gerät dazukommen soll.

### Hinweis
- Die Gerätebindung wirkt bei Anwendern ab MSTools 1.165.0. Ältere Versionen prüfen das Gerät nicht.

## v1.164.0 — 2026-12-17

### Neu
- **Benutzer kopieren** (Werkzeuge & Kunden, Symbolleiste unter der Kundenliste): Der gewählte Kollege bzw. Kunde dient als Vorlage; die Kopie steht in derselben Gruppe und hat dieselben Werkzeuge. Es genügt der Benutzer (domäne\name) – Nummer und Anzeigename werden daraus gebildet. Gibt es den Benutzer schon (in jeder Schreibweise), wird nichts angelegt.
- **Richtiger Name, E-Mail und Telefon** je Kollege bzw. Kunde (Neu, Bearbeiten, Kopieren). Die Angaben bleiben auf dem Rechner des Admins und werden nie veröffentlicht; in der Liste steht der richtige Name vorn, Mail und Telefon im Tooltip.

## v1.163.0 — 2026-12-17

### Geändert
- **Rollen des Portals gelten auch beim Download:** Der Katalog „Consulting-Lösungen“ wertet die Mindestrolle einer Lösung aus (extern, isd, consultant, administrator). Wer die Rolle nicht hat, sieht die Lösung ausgegraut mit dem Grund. Beim Veröffentlichen in eine Git-Quelle geht die Mindestrolle aus der Projektdatei in den Katalog; fehlt sie, gilt „isd“.

## v1.162.0 — 2026-12-17

### Geändert
- **Portal und Lösungen nur für eingetragene ISD-Kollegen:** Das Consulting-Portal, „Lösung aus ZIP/über Link installieren“, „Installierte Lösungen“ und weitere GitHub-Konten sehen nur noch der Admin und Arbeitsplätze mit ISD-Lizenz, für deren Windows-Anmeldung ein Benutzer im Lizenzregister steht. Kunden sehen und erreichen diese Funktionen nicht.

## v1.161.0 — 2026-12-17

### Geändert
- **Portal-Fenster lädt Download-Links selbst:** Ein Klick auf einen Download im Consulting-Portal – auch wenn er auf HiDrive, GitHub oder eine ZIP auf einer anderen Seite zeigt – lädt die Datei in MSTools und bietet die Installation an, statt den Standardbrowser zu öffnen.

## v1.160.0 — 2026-12-17

### Neu
- **Lösung über Link installieren** (Import-Menü, ISD intern/Admin): https-Link einfügen – auch eine HiDrive-Freigabe –, MSTools lädt die ZIP, zeigt den Plan und kopiert erst nach Bestätigung.

### Geändert
- **Setup-ZIPs nach dem Consulting-Standard:** Projekt-ID und Sprache aus dem Dateinamen, Titel und Projektbeschreibung in der Sprache der Oberfläche (auch bei unterschiedlich benannten Beschreibungsdateien). Setup-Programme und Befehle im Paket werden nicht gestartet – MSTools kopiert die Dateien.
- **Hinweis auf den HiCAD-Neustart:** Nach dem Installieren oder Deinstallieren eines Plugins sagt MSTools deutlich, dass HiCAD neu gestartet werden muss.

## v1.159.0 — 2026-12-16

### Geändert
- **Auch die Fenster aus „Werkzeuge & Kunden“ im ISD-Group-Stil:** Rückfragen und Meldungen (z. B. „Freigaben veröffentlichen?“, „Neuere auf GitHub aktualisieren“, „Änderungen speichern?“), „Werkzeuge freigeben“, die Freigaben-Übersicht und die Kundenverwaltung samt Kennwort- und Outlook-Fenstern – mit dunkler Titelleiste.
- **Neues HiCAD-Logo als Fenstersymbol:** Alle MSTools-Fenster zeigen in der Titelleiste und Taskleiste den neuen Würfel – auch in HiCAD 2026.

## v1.158.0 — 2026-12-16

### Geändert
- **„Werkzeuge & Kunden“ im ISD-Group-Stil (Schritt 2):** Auch Kunden-Übersicht, HiCAD-Versionen, Importieren, Kundendaten und Lizenzregister sind jetzt dunkel – Tabellen, Eingabefelder, Kennwortfelder, Auswahllisten, Statusmarken und Rechtsklick-Menüs (mit Untermenüs) passen dazu. Außerhalb dieses Fensters (z. B. Tools Manager, Seitenleiste) bleibt alles wie bisher.

## v1.157.0 — 2026-12-16

### Geändert
- **Neues Logo auch in HiCAD 2026:** Seitenleiste und Werkzeugkasten zeigen in jeder HiCAD-Version das neue Würfel-Logo.
- **Titelleiste nahtlos:** In „Werkzeuge & Kunden“ hat die Windows-Titelleiste (samt Rand) genau die Farbe des Fensterkopfs.

## v1.156.0 — 2026-12-16

### Geändert
- **„Werkzeuge & Kunden“ im ISD-Group-Stil (Schritt 1):** dunkles Fenster mit ISD-Logo, Reitern mit Symbolen, Karten für Kunde und Werkzeuge. Symbole statt Text für Kundenknöpfe (Neu, Bearbeiten, Entfernen, Lizenzanfrage, Kundenverwaltung, Kundenakte), Alle/Keine/Nur geänderte, Ausgeblendete, Nur angehakte, Auf-/Zuklappen sowie die Spalten Stand, Test, Kunden, Freigabe und Hinweis – jeweils mit erklärendem Tooltip. Kundenliste mit Symbol (Kollege, Kunde, Intern). Die übrigen Reiter folgen im nächsten Schritt und stehen bis dahin hell in einer Karte. Die Seitenleiste bleibt unverändert.

## v1.155.0 — 2026-12-16

### Behoben
- **Update-Dialog:** Die Animationen (drehender Ring, Lauflicht im Balken) stoppen nach dem Download und beim Schließen vollständig – keine Rechenzeit im Leerlauf.

## v1.154.0 — 2026-12-16

### Geändert
- **Update-Dialog im ISD-Group-Stil:** dunkles Blau mit feinem Raster, ISD-Group-Logo im Ring (dreht sich nur während des Downloads), schlanker Fortschrittsbalken mit Farbverlauf, abgerundete Knöpfe. Das Fenster lässt sich am Kopf verschieben.

## v1.153.0 — 2026-12-16

### Geändert
- **Testfreigaben für ein paar Tage:** Zeiträume ab 1 Tag (1, 2, 3 Tage, 1 Woche, 2 Wochen, 1 Monat, 3 Monate) oder „Bis Datum …“ – je Werkzeug über die Spalte „Test“, für eine ganze Gruppe per Rechtsklick. Abgelaufene Tests verschwinden beim nächsten HiCAD-Start.
- **Export-Dialog übersichtlicher:** Links unten „Neue Haken gelten: dauerhaft / zum Testen für …“ und die Liste der laufenden Tests. Alle Aktionen unten in einer Leiste: „⬆ Neuere auf GitHub (n)“, „⬆ Freigaben veröffentlichen (n offene Änderungen)“, „Exportieren“.
- **Nicht vergessen:** Beim Schließen mit unveröffentlichten Freigaben fragt der Dialog „Jetzt veröffentlichen?“.

## v1.152.0 — 2026-12-16

### Behoben
- **„Neuere auf GitHub“ wollte zu viel hochladen:** Werkzeuge ohne Versionsnummer in der Werkzeugliste galten als „geändert“ und wären mit hochgeladen worden. Sie zählen jetzt als aktuell; hochgeladen wird nur, was hier nachweislich eine höhere Version hat als auf GitHub.

## v1.151.0 — 2026-12-16

### Geändert
- **Update-Knopf:** Liegen neue oder neuere Werkzeuge bereit, wird der Knopf „Von GitHub“ zum blauen Update-Zeichen mit Anzahl; der Tooltip listet sie. Ein Klick installiert sie sofort (ISD intern und Admin: oberster Menüeintrag). Es gibt dafür keine zusätzliche Abfrage – genutzt wird der vorhandene Abgleich beim Start und einmal pro Stunde im Leerlauf.

## v1.150.0 — 2026-12-16

### Geändert
- **Update direkt am Werkzeug:** Wer ein Werkzeug anklickt, für das es eine neuere Version gibt (Zeile rot hinterlegt, „⬆ Version“), bekommt die Frage „Neuere Version verfügbar“: „Jetzt aktualisieren“ installiert sie sofort, „Diese Version starten“ startet die vorhandene.

## v1.149.0 — 2026-12-16

### Geändert
- **Werkzeug-Updates ohne Umweg:** In der Meldung „… Updates verfügbar“ lädt und installiert „Jetzt übernehmen“ alle aufgelisteten Werkzeuge sofort. Die zweite Liste („Von GitHub übernehmen“) öffnet sich dabei nicht mehr; sie bleibt über ? ▾ erreichbar.

## v1.148.0 — 2026-12-16

### Geändert
- **Kundenordner ohne Namen:** Die Ordner unter „Kunden“ heißen in Seitenleiste, HiCAD-Menü, Werkzeugkasten und Export für alle außer dem Admin der Reihe nach „Kunde A“, „Kunde B“ … (englisch „Customer A“ …). Der Admin sieht die echten Namen; „Ansicht als …“ zeigt die getarnte Fassung.

## v1.147.0 — 2026-12-16

### Geändert
- **„Von GitHub übernehmen“ verständlicher:** Status „Neu für dich“, „Update“, „✔ Aktuell“, „Deine ist neuer“ statt „neu/neuer/gleich/älter“, mit Erklärung beim Darüberfahren. Oben steht z. B. „33 Werkzeuge verfügbar: 9 neu für dich, 2 Updates, 22 schon aktuell“. Spalte „Version GitHub“ heißt jetzt „Verfügbar“.

## v1.146.0 — 2026-12-16

### Behoben
- **„Von GitHub übernehmen“:** Ein Sammelpaket (z. B. Holzbau) erscheint nur noch, wenn mindestens eines seiner Werkzeuge freigegeben ist, und zeigt nur die Zahl der Werkzeuge, die man bekommt. Bisher sahen ISD-interne Kollegen es auch ohne Freigabe.

## v1.145.0 — 2026-12-16

### Geändert
- **„⬆ Neuere auf GitHub“** (Export-Dialog) und neu im Menü **Verwaltung → „Neuere Werkzeuge auf GitHub aktualisieren …“**: lädt in einem Schritt alle Werkzeuge hoch, die schon auf GitHub liegen und hier neuer sind. Wechselt selbst auf „Intern“, zeigt je Werkzeug „GitHub-Version → neue Version“; noch nie hochgeladene Werkzeuge, Haken und Freigaben bleiben unberührt.

## v1.144.0 — 2026-12-16

### Geändert
- **Export – Schutz vor versehentlichem Abhaken:** Ein Gruppen-Häkchen bzw. „Keine“, das mehr als ein angehaktes Werkzeug abwählen würde, fragt vorher nach (Vorgabe „Nein“). „↶ Rückgängig“ (auch Strg+Z) stellt die Häkchen vor der letzten Massenänderung wieder her.
- Lizenzregister: vor jedem Überschreiben wird höchstens alle 2 Minuten ein Stand in „register-staende“ abgelegt (die letzten 100 bleiben).

## v1.143.0 — 2026-12-16

### Geändert
- **Tasten einrichten** kommt nur noch ein einziges Mal von selbst (erster Start). Danach – auch bei neuen Werkzeugtasten nach einem Update – nur noch über das Tastensymbol unten rechts.

## v1.142.0 — 2026-12-16

### Neu
- Import-Menü (nur ISD intern): „Consulting-Lösungen …“ – Lösungen aus Portal und Git-Quellen in einer Liste, nach HiCAD-Version gefiltert, mit Details, Installieren und Aktualisieren (Laden über den Link, Prüfsumme, Abgleich mit dem Paket, Vorschau).
- Export, Rechtsklick (Admin): „Als Portal-Paket in eine Git-Quelle veröffentlichen …“ – Release-Anhang und Katalog consulting-index.json; Link, Größe und Prüfsumme fürs Portal.

## v1.141.0 — 2026-12-16

### Neu
- **Status für alle sichtbar:** Eine Statusänderung (Alpha, Beta, freigegeben) wird vorgemerkt und mit „Freigaben veröffentlichen“ in die GitHub-Paketliste geschrieben – Kollegen und Kunden sehen sie ab dem nächsten HiCAD-Start, ohne neu zu installieren.
- Export, Rechtsklick auf eine Gruppe: „Status der ganzen Gruppe“ (Alpha, Beta, freigegeben); Werkzeuge mit Status im Skriptkopf bleiben unverändert.

## v1.140.0 — 2026-12-16

### Geändert
- **Import mit Fortschrittsbalken:** Beim Übernehmen von GitHub, aus weiteren Konten und beim Installieren von Lösungen zeigt ein Fenster, was gerade geladen bzw. übernommen wird; danach lädt die Ansicht von selbst neu.
- **Kurze Statuszeile:** Nach dem Import eine Zeile statt einer langen Liste; unveränderte gemeinsame Dateien werden nicht mehr gemeldet (nur im Protokoll). Ein Klick auf die Statuszeile blendet die Meldung aus.
- **Tasten einrichten:** Wer das Fenster beim Start ohne Übernehmen schließt, bekommt es auch bei späteren Updates nicht mehr von selbst; über die Tastenkarte bleibt es erreichbar.

### Behoben
- Import „Von GitHub …“ (ISD intern) lädt vorher die Freigaben neu – neu freigegebene Werkzeuge erscheinen ohne HiCAD-Neustart.
- Ein einzelnes Paket von GitHub zeigte trotzdem die zweite Vorschau.

## v1.139.0 — 2026-12-15

### Neu
- Import-Menü (nur ISD intern): „Lösung aus ZIP installieren …“ – Consulting-Pakete, HiCAD-Ordner und MSTools-Pakete prüfen, Vorschau in einem Fenster, mit Sicherung und Protokoll installieren, Befehle aus werkzeug.json anlegen; „Installierte Lösungen …“ mit Deinstallieren.
- Consulting-Portal (Test): heruntergeladene ZIP direkt installieren.
- Export, Rechtsklick (Admin): „Als Portal-Paket (ZIP) speichern …“.

## v1.138.0 — 2026-12-15

### Geändert
- Seitenleiste: zeitlich begrenzter Messetitel für ISD intern (bis 15.01.2027), danach wieder „MSTools“.

## v1.137.0 — 2026-12-15

### Neu
- Import-Menü (nur ISD intern): „Von weiteren GitHub-Konten …“ – mehrere Repositories eintragen (öffentlich oder mit Zugriffs-Token), am Rechner verschlüsselt gespeichert; Paketliste aus pakete.json oder den .mstools-Dateien der Releases, Übernehmen wie bei GitHub.

## v1.136.0 — 2026-12-15

### Neu
- Import-Menü (nur ISD intern): „Aus dem Consulting-Portal (Test) …“ – Portal im eigenen Fenster, Anmeldung mit dem eigenen Zugang, HiCAD bleibt nebenbei bedienbar; Downloads landen im Ordner „portal-downloads“.

## v1.135.0 — 2026-12-15

### Geändert
- **Werkzeuge von GitHub übernehmen:** nur noch ein Fenster – die Auswahl ist die Bestätigung. Die zweite Vorschau erscheint nur noch, wenn es Warnungen gibt; Hinweise zu Katalogdaten stehen in der Statuszeile statt in einem eigenen Fenster.
- Lizenzanfrage: enthält zusätzlich den Windows-Anmeldenamen; beim Einfügen wird er beim Kunden hinterlegt.

## v1.134.0 — 2026-12-15

### Geändert
- **Export – „⬆ Freigaben veröffentlichen“** steht jetzt rechts unten neben „Exportieren“. Vorher zeigt eine Übersicht (in MSTools-Optik), wer wie viele Werkzeuge bekommt, was neu dazukommt und was entzogen wird; nach dem Veröffentlichen ist der neue Stand die Vergleichsbasis.

## v1.133.0 — 2026-12-15

### Behoben
- Export: Bei bestimmten internen Einträgen wurde das Abwählen von Werkzeugen nicht gespeichert – jetzt schon.

## v1.132.0 — 2026-12-15

### Geändert
- Paket-Updates: interne Ergänzung bei der Zuordnung der Pakete.

## v1.131.0 — 2026-12-15

### Geändert
- Lizenzanfrage: interne Ergänzung des Anfragetexts.

## v1.130.0 — 2026-12-14

### Geändert
- **Meldungen in MSTools-Optik:** Alle Rückfragen und Hinweise (Ja/Nein, Fehler, Warnungen) erscheinen im MSTools-Stil statt als Windows-Meldung – Kopfleiste mit Symbol, fette Frage, Knöpfe wie in den übrigen Fenstern; der Text lässt sich markieren, Strg+C kopiert die ganze Meldung.
- **Export, „3. Ziel und Veröffentlichung“:** aufklappbar; zugeklappt zeigt eine Zeile Ordner und GitHub. Fehlt die GitHub-Anmeldung, klappt der Bereich von selbst auf.

### Behoben
- Kunden-Übersicht: Im Export entfernte oder angelegte Kunden erscheinen beim Wechsel auf den Reiter sofort richtig.

## v1.129.0 — 2026-12-14

### Behoben
- **Update-Fenster:** Während des Herunterladens ließ es sich nicht schließen. Jetzt zeigt es den Fortschritt (Prozent und MB), „Abbrechen“ bzw. das X brechen den Download ab; kommen 60 Sekunden keine Daten, endet er mit einer Meldung statt endlos zu warten. Die installierte Version bleibt bei Abbruch unverändert.

## v1.128.0 — 2026-12-14

### Geändert
- **Menüs aufgeräumt, keine Funktion entfällt:**
  - ?-Menü: „Werkzeug anfragen“ und „Fehler oder Vorschlag melden“ sind ein Eintrag „Anfrage oder Rückmeldung senden …“; die Art wählt man im Fenster (drei Kacheln).
  - Admin: „Werkzeuge & Kunden“, „Lizenzregister“, „Meldungen“ und „Portal-Export“ stehen gesammelt im Zahnrad-Menü unter „Verwaltung ▸“. „Werkzeuge & Kunden“ öffnet beim Reiter „Werkzeuge & Export“.
  - „Lizenzen verwalten“ ist jetzt der Reiter „Lizenzregister“ im Fenster „Werkzeuge & Kunden“ (mit Signierschlüssel, Speichern und Veröffentlichen).
  - Einstellungen: Der Reiter „HiCAD-Lizenz“ entfällt (gleich wie „? → Lizenz …“); das Feld „Empfänger für Lizenzanfragen“ steht jetzt unter „Update“ und gilt im Lizenzfenster.

### Behoben
- Lizenzregister: Speichern verlor die Testzeiträume der Kunden – sie bleiben jetzt erhalten.

## v1.127.0 — 2026-12-14

### Geändert
- Lizenzanfrage einfügen: Auswahl, wofür die Freigabe gilt.

## v1.126.0 — 2026-12-14

### Neu
- **Export – Kunden entfernen:** Knopf 🗑 neben „Bearbeiten …“ (auch Entf-Taste) entfernt den gewählten Eintrag aus der Kundenliste und dem Lizenzregister. Beide Dateien werden vorher gesichert, die Freigaben danach gleich veröffentlicht; die Kundenakte bleibt erhalten.

## v1.125.0 — 2026-12-14

### Geändert
- Kleinere interne Verbesserungen an der Lizenzverwaltung.

## v1.124.0 — 2026-12-14

### Behoben
- **„HiCAD-Tasten“ aus der Tastenkarte:** Das Fenster „HiCAD-Standardtasten“ sprang beim Darüberfahren hinter HiCAD. Es hängt jetzt am HiCAD-Hauptfenster und bleibt vorne; die Karte schließt beim Öffnen.
- Export, Rechtsklick ohne Admin-Rolle: keine doppelte Trennlinie mehr an der Stelle des ausgeblendeten Test-Eintrags.

## v1.123.0 — 2026-12-14

### Geändert
- **Testversionen vergibt nur der Admin** (Anwenderwunsch): Rechtsklick „Als Testversion für diesen Kunden …“, der ⏱-Knopf zum Setzen und „Neu angehakte nur zum Test“ erscheinen nur in der Admin-Rolle. Andere Rollen sehen einen laufenden Test nur als Anzeige („⏱ bis …“) und können ihn nicht ändern.

## v1.122.0 — 2026-12-14

### Neu
- **Export: Testversion per Rechtsklick auf die Zeile** (Anwenderwunsch): Kunde links wählen, Rechtsklick auf das Werkzeug → „Als Testversion für diesen Kunden …“ → 1 Woche, 2 Wochen, 1 Monat oder 3 Monate; bei laufendem Test zusätzlich „um 1 Monat verlängern“ und „dauerhaft freigeben“. Das Werkzeug wird dabei angehakt, in der Zeile steht „⏱ bis TT.MM.JJJJ · noch n Tage“ (blau, abgelaufen rot); in der Kunden-Übersicht „Test bis …“. Nach dem Ablauf sieht der Kunde das Werkzeug nicht mehr. Der kleine „⏱“-Knopf in der Zeile bietet dieselben Dauern.

## v1.121.0 — 2026-12-10

### Geändert
- **Tastatur: neue Farbe „von HiCAD belegt“ (violett).** R und C sind fest von HiCAD belegt (Relativ Return, Einzelpunkte in der Punktwolke) und nicht belegbar – beim Darüberfahren zeigt das Infofeld, wofür HiCAD sie nutzt. D und H (Ansichten sperren, 2D-Hilfslinien) sind violett getönt, bleiben aber belegbar.
- **Karte am Tasten-Symbol:** vierter Knopf „HiCAD-Tasten“ öffnet die Übersicht aller HiCAD-Standardtasten (bisher nur im Dialog „Tasten einrichten“).

## v1.120.0 — 2026-12-10

### Neu
- **HiCAD-Standardtasten** (Anwenderwunsch): Im Dialog „Tasten einrichten“ öffnet der Knopf „HiCAD-Standardtasten …“ eine eigene Übersicht aller Tasten und Kombinationen, die HiCAD selbst belegt – einzelne Tasten, Funktionstasten, Strg, Umschalt, Maus, Ziffern, Teilestruktur (ICN) – mit Suche und Link zur HiCAD-Hilfe. Grundlage ist die HiCAD-Hilfe „Tastaturbelegung“, ergänzt um C (Punktwolke) und R (Relativ Return) aus der Praxis.
- Im Infofeld der Tastatur steht zur Taste nur eine knappe Zeile: die HiCAD-Bedeutung der Taste (z. B. D, H, C) und ihre Strg-Kombinationen (z. B. Strg + S: Konstruktion speichern).

## v1.119.0 — 2026-12-10

### Geändert
- **Taste T („Beschriftung erzeugen“) gestrichen** (Anwenderwunsch – altes Makro, das nicht mehr ging). Ein von MSTools geschriebenes T.MAC wird beim nächsten Start nach sys\MSTools-Tastensicherung geräumt, die gemerkte Belegung vergessen.
- **R ist nicht mehr belegbar:** HiCAD nutzt R bei der Koordinateneingabe für „Relativ Return“. Auf der Tastatur grau, mit Begründung im Tooltip.
- **Hinweise zu HiCAD-Standardtasten** im Infofeld der Tastatur: **C** fängt bei der Punktauswahl einzelne Punkte in der Punktwolke, **D** sperrt die Ansichten gegen Verschieben.

## v1.118.0 — 2026-12-09

### Behoben
- **Tasten einrichten – B, E, S in HiCAD 2026 SP1 (3201):** HiCAD liefert auf diesen Buchstaben Makros der Fließbild-Konstruktion mit, die in der 3D-Konstruktion nichts tun. MSTools hielt sie für eigene Makros des Anwenders, schlug die Tasten deshalb nicht vor und ließ sie unbelegt – die Tasten reagierten nicht. Diese HiCAD-Makros gelten jetzt als frei (beim Belegen werden sie wie immer nach sys\MSTools-Tastensicherung gesichert).
- **Belegung aus anderer HiCAD-Version:** Was in einer anderen HiCAD-Installation schon belegt ist, schlägt der Dialog für eine weitere Version gleich mit Haken auf derselben Taste vor.

## v1.117.0 — 2026-12-09

### Neu
- **Seitenleiste: Strg + Mausrad** vergrößert bzw. verkleinert die Werkzeugliste (80–200 %), die Symbole wachsen scharf mit; die Größe wird gemerkt.
- **Aufklappen wie in HiCAD:** Der Aufklappen-Knopf zeigt „Alle Stufen“, „1 Stufe“, „2 Stufen“ … – je nachdem, wie tief der Baum ist.
- **Rechtsklick auf eine Gruppenüberschrift:** Aufklappen nach Stufen (so viele, wie es darunter gibt), Zuklappen, Gruppe ausblenden.
- **Ausblenden für alle Anwender:** Rechtsklick auf ein Werkzeug → „Ausblenden“. Unter Einstellungen → „Ausgeblendete Befehle“ lässt sich jedes einzeln oder alle wieder einblenden.
- **Große Symbole unten:** links oben auf jeder Kachel der Reifegrad – α Alpha (rot), β Beta (blau), ✓ freigegeben (grün).

## v1.116.0 — 2026-12-09

### Geändert
- **Moderne Optik im Admin-Fenster „Werkzeuge & Kunden“** (Anwenderwunsch): flache Registerkarten (gewählte blau unterstrichen), flache abgerundete Knöpfe, Hauptaktionen blau gefüllt („Neuere für diesen Kunden hochladen“, Importieren), moderne Eingabefelder, ruhige Tabellen (nur waagrechte Linien, helle Kopfzeile, hellblaue Auswahl), Listen mit blauem Auswahlbalken, Import-Möglichkeiten als Karten. Gilt für alle Registerkarten; was schon einen eigenen Stil hat (z. B. die Werkzeugliste im Export), bleibt unverändert.

## v1.115.0 — 2026-12-09

### Geändert
- **Alle Kundenlisten gleich** (Anwenderwunsch): Export, Kunden-Übersicht und Kundendaten zeigen dieselben Kunden in derselben Form – oben der Name, darunter „Nr. … · Lizenz … · n Werkzeuge“ – alphabetisch, „Intern (ohne Kunde)“ jeweils zuerst (in Export und Kunden-Übersicht).
  - **Kundendaten:** neuer Standardfilter „Kunden wie im Export“ (Kundenliste des Exports und Lizenzregister). Kunden, die dort stehen, aber noch nicht in der Kundendatenbank, ergänzt MSTools beim Öffnen automatisch (wie „Aus Bestand übernehmen“: nur ergänzen, nichts überschreiben). Die übrigen Filter bleiben wählbar.
  - **Kunden-Übersicht:** dieselbe Quelle wie der Export; „Intern (ohne Kunde)“ zeigt die interne Freigabe gegen das interne Paket auf GitHub.
- **Kurze Datumsversionen auch im Export und in der Kunden-Übersicht** (Anwenderwunsch): `2026.11.10.0824` erscheint als `10.11.26` – in der Versionsspalte, im „Intern …“-Feld und bei „GitHub …“. Verglichen wird weiter mit der vollen Version.
- **Export: Zeilenfarbe nach GitHub-Stand** (Anwenderwunsch): aktuell hochgeladen = grün, hier geändert = rot, auf GitHub neuer = kräftiger rot; noch nie hochgeladen bleibt hellblau.

## v1.114.0 — 2026-12-09

### Neu
- **„Werkzeuge & Kunden“ ausgebaut** (Anwenderwunsch). Das Fenster hat jetzt diese Registerkarten: Werkzeuge & Export · **Kunden-Übersicht** · HiCAD-Versionen · **Importieren** · Kundendaten. „Werkzeuge & Kunden (Verwaltung)“ im Menü öffnet die Kunden-Übersicht.
  - **Kunden-Übersicht:** links alle Kunden aus dem Lizenzregister, rechts je Werkzeug die Freigabe (dauerhaft, Test bis …, Test abgelaufen), die Version hier, die Version, die der Kunde auf GitHub bekommt (sein Paket oder das interne), und der Stand: aktuell, hier neuer, auf GitHub neuer, noch nicht auf GitHub. **„⬆ Neuere für diesen Kunden hochladen“** springt mit genau diesen Werkzeugen in den Export (die Freigaben bleiben). Was beim Kunden wirklich installiert ist, meldet MSTools nicht zurück – gezeigt wird, was er bekommen kann.
  - **Importieren:** „Von GitHub übernehmen …“ und „Paketdatei importieren …“ direkt aus dem Fenster.
- **HiCAD-Versionen übersichtlicher:** Im gemeinsamen Fenster entfallen dort die Kundenauswahl und „Export und Freigaben …“ (dafür gibt es eigene Registerkarten); eine Zeile erklärt die Zeichen (★ neueste, ↓ älter, ≠ anders bei gleichem Datum) und Farben.

## v1.113.0 — 2026-12-09

### Geändert
- **Export und Verwaltung sind ein Fenster: „Werkzeuge & Kunden“** (Anwenderwunsch). Für den Admin hat das Export-Fenster drei Registerkarten:
  - **Werkzeuge & Kunden** – der bisherige Export: Kunde links, Werkzeuge mit Freigabe, Stand, GitHub und Kunden rechts; exportieren, „Neuere hochladen“, Freigaben.
  - **HiCAD-Versionen** – die bisherige Verwaltungstabelle (Werkzeuge je HiCAD-Installation, Angleichen, Hochladen aus einer Version). „Export und Freigaben …“ springt dort jetzt in die erste Registerkarte, statt ein zweites Fenster zu öffnen.
  - **Kundendaten** – die bisherige Kundenansicht; beim Schließen wird wie bisher gespeichert.
  - „Exportieren“ öffnet das Fenster auf der ersten, „Werkzeuge & Kunden (Verwaltung)“ im Menü auf der zweiten Registerkarte. Ohne Admin bleibt der Export wie bisher ohne die beiden Verwaltungs-Registerkarten.

## v1.112.0 — 2026-12-09

### Neu
- **Entzogene Werkzeuge werden beim Kunden entfernt** (Anwenderwunsch): Nimmt ISD einem Kunden ein Werkzeug aus der Freigabe, entfernt MSTools es bei ihm beim nächsten HiCAD-Start mit Netz – still, ohne Hinweis und ohne zusätzliche Ladezeit (läuft im vorhandenen Lizenzabgleich).
  - Entfernt wird nur, was beim letzten Abgleich freigegeben war und jetzt fehlt. Eigene Werkzeuge des Anwenders bleiben immer.
  - Nur mit frisch geladener, gültig signierter Freigabeliste; offline passiert nichts, der Abgleich kommt beim nächsten Start mit Netz.
  - Nicht bei ISD intern, „alle Werkzeuge“, im Entwicklermodus und auf dem Rechner mit dem Lizenzregister. Ein abgelaufener Testzeitraum blendet weiterhin nur aus.
  - Der Eintrag verschwindet aus der Werkzeugliste (mit Sicherung); Skript und Dateien werden in allen HiCAD-Installationen nach `%LOCALAPPDATA%\MSTools\entfernt\<Zeit>` verschoben, nicht gelöscht. Dateien, die ein anderes Werkzeug derselben Paketfamilie noch braucht, bleiben.

## v1.111.0 — 2026-12-09

### Neu
- **Export: Knopf „⬆ Neuere hochladen“** (Anwenderwunsch): lädt in einem Schritt alle Werkzeuge hoch, die auf GitHub liegen und auf diesem Rechner neuer sind (Stand „geändert“). Vorher zeigt MSTools die Liste und fragt nach. Gilt für „Intern (ohne Kunde)“; die interne Freigabe (Haken) bleibt unverändert, „Auf GitHub veröffentlichen“ wird dafür eingeschaltet. Noch nie hochgeladene Werkzeuge nimmt der Knopf nicht mit.

## v1.110.0 — 2026-12-09

### Geändert
- **Kürzere Versionsanzeige in der Seitenleiste** (Anwenderwunsch: die langen Nummern müllen die Liste zu):
  - Datumsversionen erscheinen kurz als Datum: `2026.09.30.1954` → `30.09.26`. Die volle Version steht im Tooltip.
  - Statt des Worts „GitHub“ steht das **GitHub-Zeichen** in der Standfarbe (grün gleich, orange lokal neuer, blau GitHub neuer).
  - Ist auf GitHub dieselbe Version, steht nur das grüne Zeichen, ohne die Nummer ein zweites Mal. Die Nummer kommt nur, wenn sie abweicht.

## v1.109.0 — 2026-12-09

### Geändert
- Seitenleiste: Werkzeuge, die noch nie auf GitHub hochgeladen wurden, zeigen rechts **nichts** mehr statt „GitHub –“. Der Tooltip sagt weiterhin „Noch nicht auf GitHub“.

## v1.108.0 — 2026-12-09

### Geändert
- **„Tasten einrichten“ zeigt die Tastatur immer oben**, die Liste darunter – kein Umschalter mehr. Maus auf eine Taste zeigt im Infofeld, was sie macht; ein Klick legt einen Befehl darauf oder gibt sie frei. Die Liste folgt sofort, gespeichert wird wie bisher mit „Übernehmen“. Das Fenster ist dafür etwas höher.
- **Tasten-Karte mit Symbolknöpfen** statt Textverweisen: **Einrichten** (öffnet „Tasten einrichten“), **Sichern** und **Laden** – die beiden letzten mit den HiCAD-Symbolen für Speichern und Öffnen.

## v1.107.0 — 2026-12-09

### Behoben
- **Tasten-Karte springt nicht mehr.** Das Infofeld unter der Tastatur hat jetzt eine feste Höhe. Vorher wuchs und schrumpfte es je nach Text der Taste unter der Maus, und weil die Karte unten am Symbol hängt, sprang dabei die ganze Tastatur. Lange Beschreibungen werden gekürzt (voller Text im Tooltip).
- **Versionen auch für Werkzeuge ohne Versionseintrag.** Werkzeuge, die nie exportiert wurden (z. B. Glasgeländer, Passteil, Anschnitte gerade), hatten in der Werkzeugliste keine Version und zeigten in der Seitenleiste nichts. MSTools erkennt die Version jetzt beim Aufbau im Hintergrund so, wie es der Export tut (MSTools-Block, sonst Änderungsdatum, sonst DLL) und zeigt sie an. Die Werkzeugliste selbst wird dabei nicht verändert.

## v1.106.0 — 2026-12-09

### Neu
- **Tastenbelegung sichern und auf einen anderen Rechner übertragen.** In der Tasten-Karte unten rechts:
  - **Sichern …** schreibt die eingerichteten Tasten in eine Datei (`MSTools-Tasten.json`, Vorschlag: OneDrive\MSTools-Sicherung).
  - **Laden …** setzt eine solche Datei ein – auf diesem oder einem anderen Rechner. Befehle werden auf die gesicherten Tasten gelegt, fremde Makros vorher nach `sys\MSTools-Tastensicherung` gesichert. Fehlt dort ein Werkzeug, nennt MSTools die übersprungenen Befehle.
  - Die gewählte Belegung geht außerdem in die bestehende Admin-Datensicherung (`tasten-belegung.txt`).

### Geändert
- **Die Tasten-Karte geht erst auf Klick auf das Symbol auf** (vorher schon beim Überfahren). Ein zweiter Klick schließt sie; verlässt die Maus Symbol und Karte, geht sie nach knapp einer Sekunde zu.
- **Neues Symbol** in der Statuszeile: eine kleine Tastatur (blau, eine rote Taste) statt der dünnen Strichzeichnung.
- **Echte HiCAD-Symbole auch für Werkzeug-Befehle:** HiCAD Clipboard (Kopieren, Einfügen, Ein/Aus) und Struktur umhängen (Ausschneiden, Einfügen) zeigen die passenden HiCAD-Symbole. Werkzeuge können in `werkzeug.json` je Befehl eine Liste `hicadBild` mitgeben.
- Bei HiCAD-eigenen Makros zeigt das Infofeld eine aussagekräftige Kommentarzeile statt der Kopfzeile „HICAD-Next VN:…“.

## v1.105.0 — 2026-12-09

### Geändert
- **Die Tastatur geht jetzt direkt am Tasten-Symbol unten rechts auf.** Fährt die Maus auf das Symbol, zeigt die Karte die ganze Tastatur mit der Belegung in Farbe (statt der bisherigen Liste). Die Karte bleibt offen, solange die Maus darauf ist.
  - **Maus auf eine Taste:** Das Feld unter der Tastatur zeigt sofort, was die Taste macht – Befehl, Beschreibung, Herkunft, bei fremden Makros die erste Kommentarzeile.
  - **Klick auf eine Taste:** Befehl darauf legen oder Taste freigeben – wird sofort gespeichert. Ein fremdes Makro auf der Taste wird vorher nach `sys\MSTools-Tastensicherung` gesichert.
  - Die Liste „Tasten einrichten“ öffnet weiterhin ein Klick auf das Symbol oder auf den Fußtext der Karte.
- Auch im Dialog „Tasten einrichten“ zeigt die Tastatur-Ansicht beim Überfahren ein Infofeld statt eines verzögerten Tooltips.

## v1.104.0 — 2026-12-09

### Neu
- **Tastenübersicht als ganze Tastatur.** „Tasten einrichten“ hat oben rechts den Umschalter **Liste | Tastatur**. Die Tastatur zeigt die deutsche Anordnung (QWERTZ, ohne Ziffernblock) mit der Belegung jeder Taste in Farbe:
  - **frei** · **MSTools** · **Werkzeug** (z. B. HiCAD Clipboard) · **HiCAD- oder eigenes Makro**; Umlaute und Sondertasten sind blass, weil HiCAD dort keine Tastenmakros kennt.
  - Belegte Tasten tragen das Symbol des Befehls. Der Tooltip nennt Titel, Beschreibung und Herkunft, bei fremden Makros die erste Kommentarzeile.
  - **Klick auf eine Taste** legt einen Befehl darauf oder gibt sie frei. Geänderte Tasten sind rot umrandet, bis „Übernehmen“ gedrückt wird; dabei werden fremde Makros wie bisher nach `sys\MSTools-Tastensicherung` gesichert.
  - Die gewählte Ansicht bleibt für die HiCAD-Sitzung gemerkt.

## v1.103.0 — 2026-12-09

### Geändert
- **Paket-Import bricht an einer gesperrten Datei nicht mehr ab.** Bisher endete der Import bei der ersten Datei, die HiCAD gerade geladen hatte (z. B. die Brücken-DLL eines Werkzeugs nach dem Doppelklick auf ein Feature). Alle Dateien danach und die Übernahme in die Werkzeugliste fehlten, das Werkzeug blieb auf dem alten Stand. Jetzt wird jede Datei einzeln behandelt:
  - **inhaltsgleich** → bleibt unberührt, ohne Sicherung;
  - **gesperrt** → die geladene Fassung wird umbenannt und die neue an ihren Platz gelegt – sofort da, ohne HiCAD-Neustart;
  - **lässt sich auch nicht umbenennen** → wird vorgemerkt und nach dem HiCAD-Ende eingesetzt, spätestens beim nächsten Start; die Importmeldung nennt die Datei.
  - Alle übrigen Dateien und die Werkzeugliste werden in jedem Fall übernommen.

## v1.102.0 — 2026-12-06

### Geändert
- Seitenleiste: Die Baumansicht bleibt weiß, wenn irgendwo in HiCAD ein Dialog offen ist. Bisher färbte sie sich grau, sobald HiCAD das Fenster während eines Dialogs sperrte.

## v1.101 — 2026-12-02

- **Seitenleiste merkt sich die Höhe des unteren Bereichs:** Wer die Trennlinie zwischen dem Werkzeugbaum und den Symbolen des gewählten Knotens verschiebt, findet den unteren Bereich nach dem nächsten HiCAD-Start wieder in derselben Höhe (gespeichert in den Einstellungen, `kachelbereichHoehe`).

## v1.100 — 2026-11-26

- **Ruhiger HiCAD-Start:** Fenster, die MSTools von sich aus öffnet – Lizenzhinweis, neue Plugin-Version, neue oder neuere Werkzeuge übernehmen, Werkzeuge reparieren, Tastenkürzel übernehmen –, erscheinen erst etwa **10 Sekunden nach dem Start**, wenn HiCAD nichts mehr zu tun hat, und **immer nur eines**: das nächste erst, wenn das vorige geschlossen ist. Vorher sprangen sie beim Start teils gleichzeitig auf und lagen übereinander.
  - Die Nutzungsbedingungen bei der ersten Installation kommen weiterhin sofort.

## v1.99 — 2026-11-26

- **Sprache: beim Start einmal lesen, danach nur noch von Hand umstellen – die Werkzeug-Dialoge folgen.** MSTools übernimmt beim HiCAD-Start die Sprache (HiCAD bzw. die zuletzt gewählte) und prüft danach nicht mehr laufend. Umgestellt wird über die Fahne in der Seitenleiste.
  - Die gewählte Sprache steht den Werkzeugen im selben HiCAD als Umgebungsvariable `MSTOOLS_SPRACHE` bereit. Werkzeuge, die sie lesen, stellen auch einen schon offenen Dialog innerhalb einer Sekunde um.
  - Die Werkzeugvorlagen (MSBaukasten, MSGehrung) lesen sie ab jetzt zuerst. Vorhandene Werkzeuge folgen, sobald sie mit der neuen Vorlage gebaut werden; bis dahin bleiben sie bei der HiCAD-Sprache.

## v1.98 — 2026-11-26

- **Sprachprüfung vorübergehend abgeschaltet** (Anwenderwunsch): MSTools liest die HiCAD-Sprache nur noch beim Start. Wird die Sprache in HiCAD während der Sitzung umgestellt, folgt MSTools erst nach einem HiCAD-Neustart (oder über die Sprachwahl in den Einstellungen).

## v1.97 — 2026-11-26

- **Weniger Arbeit im Hintergrund:** Die Sprachprüfung (folgt HiCAD, wenn dort die Sprache umgestellt wird) lief alle 2 Sekunden, las dabei jedes Mal `AppLanguage.txt` von der Platte und durchsuchte alle geladenen Bibliotheken von HiCAD. Jetzt läuft sie alle 5 Sekunden nur, wenn HiCAD nichts zu tun hat, liest die Datei nur bei geändertem Änderungsdatum und sucht die Bibliothek nur einmal.

## v1.96 — 2026-11-20

- **Kundendatenbank ohne Kennwortabfrage:** Nach dem nächsten Öffnen mit Kennwort merkt MSTools den Schlüssel für dieses Windows-Konto (Windows-Datenschutz DPAPI, lokal unter `%LOCALAPPDATA%\MSTools`, nicht in der OneDrive-Sicherung). Danach öffnet sich die Kundenverwaltung ohne Kennwort.
  - Die Datenbank selbst bleibt unverändert verschlüsselt. Kennwort und Wiederherstellungsschlüssel bleiben gültig – als Notweg nach einer Windows-Neuinstallation oder auf einem anderen Rechner.
  - „Sperren“ entfernt den gemerkten Schlüssel; danach fragt MSTools wieder einmal nach dem Kennwort.
- **Portal-Angaben: Knopf „Heute“** neben dem Release-Datum trägt das heutige Datum ein.

## v1.95 — 2026-11-20

- **Export: Kunden aus der Kundenverwaltung übernehmen.** Neuer Knopf „Kunde aus Kundenverwaltung übernehmen …“ unter der Kundenliste. Er öffnet die Kundenverwaltung mit allen Kunden; dort den Kunden wählen und „Diesen Kunden in den Export übernehmen“ klicken. Der Kunde erscheint links in der Liste und ist gleich gewählt.
  - Übernommen werden Nummer, Name und die erste HiCAD-Lizenznummer der Akte (Gerätekennungen zählen nicht). Gehört die Lizenznummer im Register schon einem anderen Kunden, wird sie nicht doppelt vergeben.
  - Steht der Kunde schon in der Liste, wird er nur gewählt; eine fehlende Lizenznummer wird ergänzt.
  - Derselbe Knopf erscheint auch, wenn die Kundenverwaltung über „Kundenakte öffnen …“ geöffnet wird.

## v1.94 — 2026-11-19

- **Portal: Release-Datum und Änderungen gehen mit.** Quelle ist die Versionsgeschichte `hicad-consulting-versionen.json` neben der Projektdatei (wie im HicadConsultingManager und Skill `hicad-consulting-project-versions`). Ans Portal geht die neueste Version nach Nummer (1.15 ist neuer als 1.2): `releaseDatum` und `aenderungen`, bei mehreren Sprachen zusätzlich `aenderungenSprachen`.
  - Im Fenster „Portal-Angaben“ gibt es den Abschnitt „Version“ mit Version, Release-Datum (JJJJ-MM-TT) und Änderungen.
  - Gemerkt wird in der Versionsdatei, nicht in der Projektdatei: Eine höhere Nummer legt eine neue Version vorne an (Release-Datum Pflicht); geändert wird höchstens der neueste Eintrag, ältere nie. Andere Sprachen und unbekannte Felder bleiben, vor der ersten Änderung entsteht eine Sicherung daneben.

## v1.93 — 2026-11-19

- **Portal: neue Felder des Managers vom 19.11.** Im Fenster „Portal-Angaben“ gibt es drei weitere Felder:
  - **PDM-Versionen (HELiOS)** und **Unterstützte Sprachen** gehen ans Portal (`pdmVersionen`, `unterstuetzteSprachen`), so wie es der HicadConsultingManager jetzt tut.
  - **Server-Repository** wird angezeigt und in der Projektdatei gemerkt, aber nicht ans Portal übertragen – auch der Manager sendet es nicht. Erlaubt ist nur eine https-Adresse ohne Leerzeichen.

## v1.92 — 2026-11-18

- **Katalogdaten reisen mit – eingepflegt wird von Hand:** Braucht ein Werkzeug eigene Bereiche oder Einträge im HiCAD-Katalog, legt man die Katalogdaten (z. B. `.CTL`/`.TBL` aus dem Katalogeditor) in den Ordner `Katalog\<werkzeug-id>\` neben das Skript. Der Export nimmt den Ordner ins Paket.
  - Beim Kunden landen die Dateien im selben Ordner. MSTools schreibt **nie** in den HiCAD-Katalog.
  - Nach dem Import erscheint ein Hinweis mit den Ordnern und „Ordner jetzt öffnen?“. Im Ordner liegt die Anleitung `LIESMICH-Katalog.txt` (deutsch und englisch): erst den Katalog sichern, dann im Katalogeditor importieren, dann HiCAD neu starten.
  - Später findet man die Daten über Rechtsklick auf das Werkzeug → „Katalogdaten zum Einpflegen öffnen …“.
  - Liegt nur ein Werkzeug im Ordner, reicht auch `Katalog\` ohne Unterordner.

## v1.91 — 2026-11-18

- **Hilfe-Menü: „Werkzeug anfragen …“ und „Fehler oder Vorschlag zu MSTools melden …“** (in allen fünf Sprachen). Beides öffnet das bekannte Rückmelde-Fenster und schickt eine Mail mit Paket – die Anfrage als eigene Art „Werkzeug-Anfrage“, die Meldung zum Plugin ohne Bezug zu einem Werkzeug. Fehler zu einem einzelnen Werkzeug gehen weiter per Rechtsklick auf das Werkzeug.
- **Admin: Fenster „Meldungen“** (Hilfe-Menü → „Meldungen: Fehler, Vorschläge, Anfragen …“). Die ZIP-Pakete aus den Mails werden eingelesen und stehen als Liste da: offen oder erledigt, Fehler rot.
  - „Als GitHub-Eintrag anlegen“ legt die Meldung im privaten Projekt an (mit der Git-Anmeldung dieses Rechners über `gh`; im Plugin liegt kein Zugang). Klappt das nicht, öffnet sich das vorbelegte Formular im Browser.
  - Absender, Firma und Lizenznummer werden nicht in die Liste und nicht in den GitHub-Eintrag übernommen. Der Text lässt sich vor dem Anlegen bearbeiten.
- **Interne Freigabe – Funde der zweiten Prüfung:**
  - Während der Export im Hintergrund schreibt, gilt der Stand der Haken vom Start; ein Kundenwechsel ist so lange gesperrt. Vorher konnte ein Klick während des Schreibens die Freigabe eines anderen Kunden erwischen.
  - Die Vorschau „Ansicht als ISD intern“ zeigt jetzt auch auf dem Rechner mit dem Lizenzregister, was die Kollegen sehen.
  - „Noch nicht auf GitHub“ verschwindet nur, wenn wirklich der aktuelle Stand hochgeladen wurde; nach dem Hochladen geht die Liste nicht bei jedem weiteren Upload erneut mit.

## v1.90 — 2026-11-18

- **Werkzeuge und ganze Gruppen ausblenden:** Im Export-Dialog per Rechtsklick auf ein Werkzeug oder einen Gruppenkopf → „aus- oder einblenden“. Eine ausgeblendete Gruppe nimmt alles darunter mit.
  - Gilt auf diesem Rechner für die Export-Liste, die Seitenleiste, das Menü und den Werkzeugkasten.
  - Der Schalter „Ausgeblendete zeigen (n)“ oben rechts holt sie blass zurück; dort lassen sie sich wieder einblenden.
  - Freigaben, Haken und Pakete bleiben unverändert – bei Kunden und Kollegen ändert sich nichts.

## v1.89 — 2026-11-18

- **Portal-Angaben vor dem Export prüfen und ergänzen:** Nach der Werkzeugauswahl erscheint ein Fenster mit allen Werten, die ins Consulting-Portal gehen – je Werkzeug: Titel, Kurzbeschreibung, Stichwörter, HiCAD-Versionen, Lösungsart, Mindestrolle, Download-Link, Preis, Preishinweis, Preis ab Rolle, KI-Anteil, Anzahl Kunden, ISD-Info, Mail Sales und Mail Technik. Darunter steht, was außerdem mitgeht (Kennung, Sprachen, Bilder, Projektbeschreibung, Videos) und was noch fehlt.
  - Alle Werte lassen sich dort ändern; leere Felder werden nicht übertragen.
  - Änderungen werden auf Wunsch in der Projektdatei des Werkzeugs gemerkt (`hicad-consulting-projekt.json`; gibt es noch keine, entsteht sie unter `Portal\<werkzeug-id>\`). Die bisherige Datei wird einmal als `.mstools-sicherung` daneben gelegt.
  - Vorbelegt, wo nichts steht: Anzahl Kunden aus den Freigaben, KI-Anteil 100 %, Mindestrolle `isd`, Ansprechpartner aus dem Portal-Zugang.

## v1.88 — 2026-11-18

- **Interne Freigabe je Werkzeug – wie beim Kunden:** Unter „Intern“ sind die Haken jetzt die interne Freigabe. Sie werden gemerkt und beim Öffnen vorausgewählt. Solange noch nichts gespeichert ist, gilt als Ausgangsstand, was auf GitHub liegt.
  - Nicht intern freigegebene Werkzeuge sehen die Kollegen nicht mehr. Das wirkt, sobald sie diese Plugin-Fassung haben und die Freigabeliste veröffentlicht ist (mit dem nächsten Hochladen oder über „Freigaben veröffentlichen“).
  - Eigene Werkzeuge der Kollegen bleiben sichtbar: Veröffentlicht wird eine Sperrliste, keine Freigabeliste. Der Rechner mit dem Lizenzregister und der Entwicklermodus sehen immer alles.
  - Ein neues Werkzeug, das nur ein Kunde bekommt, wird im selben Upload für die Kollegen gesperrt.
  - Beim Wechsel von einem Kunden auf „Intern“ bleiben dessen Haken nicht mehr stehen.
  - Unter „Intern“ wird nur noch hochgeladen, was neu oder geändert ist. Eine Vorauswahl (Start-Meldung, Verwaltung) ist dort nur die Exportmenge und ändert keine Freigabe.
  - Vor dem Entziehen fragt der Export nach; ein gespeicherter, noch nicht veröffentlichter Stand wird angezeigt („noch nicht auf GitHub“).
- **Portal: Ansprechpartner Sales und Technik gehen mit** (ISD-interne Angaben, Wunsch der Portal-Betreuung). Vorgabe unter „Portal-Zugang …“; nennt die Projektdatei eigene Adressen (`mailSales`, `mailTechnik`, auch als Liste), gelten diese. Fehlt beides, zeigt die Auswahl einen Hinweis. ISD-Info, KI-Anteil, Anzahl Kunden, Preis, Preishinweis und Download-Link gehen wie bisher aus der Projektdatei mit.
- **Logo je HiCAD-Version:** Im Kopf der Seitenleiste und bei „Toolbox öffnen“ steht in HiCAD 2026 das alte HiCAD-Logo, ab HiCAD 2027 der Würfel.
- **Tasten mit den echten HiCAD-Symbolen:** Die Befehle im Tastenfenster zeigen das Symbol aus der laufenden HiCAD-Installation (`pmu\image\png`); fehlt es, bleibt das gezeichnete Symbol. Abschaltbar mit `tastenEigeneSymbole` in den Einstellungen.

## v1.87 — 2026-11-18

- **Portal-Auswahl zeigt farbig, was hochgeladen werden kann:** Jedes Werkzeug hat einen Punkt. Grün = „bereit zum Hochladen“, orange = „Unterlagen unvollständig“ (der Tooltip nennt, was fehlt), grau = „keine Unterlagen“.
- **Videos gehen mit:** Videos (mp4, webm) im Unterordner `Videos\` neben der Projektdatei werden nach dem Anlegen der Lösung einzeln hochgeladen (`POST hcs/v1/solutions/{id}/media`). Im Plan werden sie nur angekündigt. Ein Video über der Upload-Grenze des Portals wird übersprungen und gemeldet. Die Datei wird blockweise gesendet, nicht ganz in den Speicher geladen.
- **Upload-Fenster:** Fortschrittsbalken; „Schließen“ ist während der Übertragung gesperrt, dafür gibt es „Abbrechen“. Nach einem Import ohne Hinweise schließt das Fenster von selbst; stehen Hinweise im Verlauf, bleibt es offen.
- **Nach einem Plan:** Knopf „Jetzt ins Portal importieren“ – mit eigener Rückfrage, die das Veröffentlichen ausdrücklich nennt.
- **Unterlagen je Werkzeug:** Liegen mehrere Werkzeuge im selben Ordner, hat jedes seine Unterlagen unter `Portal\<werkzeug-id>\`. Die allgemeine Projektdatei des Ordners gilt dann nur noch, wenn ihr Feld `mstoolsWerkzeug` das Werkzeug nennt. Vorher hätten mehrere Werkzeuge dieselben Unterlagen und dieselbe Kennung bekommen.
- **Sicherungen aus der Prüfung:** Eine leere `projektId` in der Projektdatei überschreibt die Kennung nicht mehr. Dieselbe Kennung zweimal in einer Auswahl wird gemeldet und nicht übertragen. Kennung und Werkzeug-Id werden nie als Pfadanteil verwendet. Ein nicht lesbares Video bricht den Lauf nicht mehr ab.

## v1.86 — 2026-11-16

- **Portal-Upload: Inhalt je Aufruf ist die Lösung selbst** (in 1.85.0 fehlte die Änderung versehentlich im Code). Das Portal antwortete auf die Hülle `{"vertrag": 2, "loesungen": [ … ]}` mit „Titel fehlt“ (`hcs_title`). Jetzt geht je Lösung das Lösungsobjekt mit `vertrag: 2` darin an `hcs/v1/solutions`.

## v1.85 — 2026-11-16

- **Portal-Upload: Inhalt je Aufruf ist die Lösung selbst.** Das Portal antwortete auf die Hülle `{"vertrag": 2, "loesungen": [ … ]}` mit „Titel fehlt“ (`hcs_title`). Jetzt geht je Lösung das Lösungsobjekt mit `vertrag: 2` darin an `hcs/v1/solutions`. Die Exportdatei `loesungen.json` bleibt im Format des Katalog-Exports.

## v1.84 — 2026-11-16

- **Portal-Upload liest den Export nicht mehr aus der Datei zurück:** Die Lösungen gehen direkt aus dem Speicher ans Portal. Befund: Der aus HiCAD auf den Desktop geschriebene Exportordner war beim Hochladen schon nicht mehr da („Ein Teil des Pfades … konnte nicht gefunden werden“). Fehlt der Ordner, landet das Upload-Protokoll unter `%LOCALAPPDATA%\MSTools\logs`.
- **Export prüft, ob die Datei wirklich angelegt wurde,** und nennt sonst die Ursache. Vorgeschlagener Zielordner ist jetzt `Dokumente\MSTools-Portal-Export` statt des Desktops.

## v1.83 — 2026-11-16

- **Portal-Upload nach dem echten Vertrag des Portals:** Die Endpunkte und das Format stammen jetzt aus der Hilfe des HicadConsultingManager 1.31 („Vertrag 2“). Vorher waren sie nur vermutet, deshalb kam „Endpunkt nicht gefunden“.
  - **Anmeldung prüfen:** `GET hcs/v1/me` zeigt Name, Rollen, „darf importieren“, „darf veröffentlichen“ und die Upload-Grenze.
  - **Übertragen:** je Lösung ein Aufruf `POST hcs/v1/solutions` mit `{"vertrag": 2, "loesungen": [ … ]}`.
  - **„Plan im Portal“:** Trockenlauf mit `dry_run=1`. Das Portal prüft alles und legt nichts an; als Vorgabe eingeschaltet.
  - **Lösungen veröffentlichen:** auf Wunsch, nur mit Veröffentlichungsrecht, sonst bleiben sie Entwurf.
- **Exportformat wie der Manager:**
  - **Hauptfelder** in der Projektsprache, weitere Sprachen in `titelSprachen`, `kurzbeschreibungSprachen`, `stichwoerterSprachen` und `projektbeschreibungSprachen`, dazu `sprachen` und `fallbackSprache`.
  - **Bilder** als Base64 im Feld `medien`, das Kartenbild nennt deren `pfad`. Bilder, auf die die Projektbeschreibung verweist, gehen mit genau diesem Pfad mit.
  - **Projektbeschreibung** aus den Dateien neben der Projektdatei (`Projektbeschreibung.de.md`, `ProjectDescription.en.md` …), der Leistungsumfang wird angehängt.
  - **Anfragen:** `mailSales` und `mailTechnik` gehen als `anfrageSales` und `anfrageTechnik`.
  - **Prüfbericht:** warnt, wenn die Bilder einer Lösung zusammen über 20 MB liegen.

## v1.82 — 2026-11-16

- **Portal-Verbindung: klare Ursache statt Rohmeldung.** „Verbindung testen“ und der Upload sagen jetzt, woran es liegt: Benutzername unbekannt, Passwort falsch (Anwendungspasswort statt Anmeldekennwort), keine Berechtigung (Rolle), Endpunkt nicht gefunden, Anmeldung vom Server gefiltert oder keine Verbindung (mit der eigentlichen Ursache wie DNS, TLS oder Proxy). Dazu steht die geprüfte Adresse.
- **Adresse wird bereinigt:** `https://` wird ergänzt; eingefügte Adressen mit `/wp-admin`, `/wp-login.php` oder `/wp-json` werden auf die Seite gekürzt.
- **Vorbelegung aus dem HicadConsultingManager:** Adresse und Benutzer werden übernommen, wenn noch kein Zugang gespeichert ist (das Passwort nicht).
- **Netz:** Der Proxy des Systems wird mit den Windows-Anmeldedaten genutzt; die TLS-Vorgabe von Windows bleibt erhalten (vorher nur TLS 1.2).

## v1.81 — 2026-11-16

- **Direkt ins Consulting-Portal hochladen:** Im Portal-Export der Haken „Danach direkt ins Consulting-Portal hochladen“. Nach einer Rückfrage (welche Lösungen, welches Portal, welcher Benutzer) lädt MSTools im Hintergrund hoch: Verbindung und Anmeldung prüfen, Kartenbilder als WordPress-Medien hochladen und deren Adresse eintragen, dann die Lösungen an den Import des Portals schicken. Ein Fenster zeigt jeden Schritt und die vollständige Antwort des Portals; alles steht auch in `upload-protokoll.txt` im Exportordner, die gesendete Datei in `loesungen-upload.json`. Neue Lösungen entstehen als Entwurf.
- **Portal-Zugang** (Knopf „Portal-Zugang …“): Adresse (nur https), WordPress-Benutzer und Anwendungspasswort mit „Verbindung testen“. Das Passwort wird nie angezeigt und nur verschlüsselt für das eigene Windows-Konto gespeichert; „Zugang löschen“ entfernt es.

## v1.80 — 2026-11-16

- **Portal-Export für das HiCAD-Consulting-Portal** (Zahnrad ▾ → „Portal-Export (Consulting-Portal) …“, nur Admin): Werkzeuge einzeln wählen (Suche, Kunden- und Demo-Gruppen stehen nicht zur Wahl), Zielordner wählen. Es entsteht ein Ordner `mstools-portal-<Datum>` mit
  - `loesungen.json`: je Werkzeug feste Kennung, Titel und Kurzbeschreibung in allen Sprachen (`{"de":…,"en":…}`), Stichwörter, HiCAD-Versionen, Rolle, Version, `sprache`/`fallbackSprache`, `veroeffentlichung` und `kartenbild`,
  - `medien\<werkzeug>\`: Kartenbild und weitere Vorschaubilder (nur png/jpg/jpeg/webp/gif bis 5 MB),
  - `pruefbericht.txt`: was je Werkzeug fehlt (Übersetzung, Bild, Stichwörter, Versionen).
- **Consulting-Projektdatei hat Vorrang:** Liegt im Werkzeugordner (oder unter `Info\`) eine `hicad-consulting-projekt.json` nach dem Consulting-Standard, übernimmt der Export deren Portal-Felder (Titel, Beschreibung, Stichwörter, Kartenbild, Leistungsumfang, Sichtbarkeit, Rolle, Preis …). Leere Werte (`""`) gehen als „bewusst geleert“ mit.
- Das Format der Portal-Schnittstelle selbst ist noch nicht bestätigt; der Prüfbericht weist darauf hin.

## v1.79 — 2026-11-16

- **Zahnrad und Hilfe als ein Knopf wie die Sichtbarkeit:** Symbol und kleiner Pfeil sind ein Knopf, ein Klick öffnet das Menü. Der erste Eintrag ist der Hauptbefehl und fett: beim Zahnrad „Einstellungen“, bei der Hilfe die Anleitung. „Toolbox öffnen“ und „Neu laden“ folgen darunter.

## v1.78 — 2026-11-16

- **Tastenfenster bleibt offen, solange die Maus auf der Taste ist:** Es blitzte nur kurz auf, weil der Schatten des Fensters über der Taste lag und Windows die Maus dem Infofenster zuordnete. Das Infofenster lässt die Maus jetzt durch und schließt erst nach einer Viertelsekunde ohne Maus; kehrt die Maus beim Zugehen zurück, geht es ohne Neuaufbau wieder auf.
- **Ruhigeres Auf- und Zugehen:** weichere Kurve, aufgehen in rund 0,9 s (vorher 0,46 s), zugehen in 0,45 s.

## v1.77 — 2026-11-16

- **Tastenfenster wächst wie ein macOS-Fenster aus der Taste:** Das kleine Fenster mit den Tastenbefehlen skaliert von 20 % auf volle Größe, Ursprung ist die Taste rechts unten, dazu Einblenden und ein leichtes Hochschieben. Kurve wie `cubic-bezier(0.22, 1, 0.36, 1)`: schnell an, weich aus, nach rund 0,3 s steht es. Beim Verlassen schrumpft es kurz zurück in die Taste.

## v1.76 — 2026-11-16

- **Plugin übersteht ein HiCAD-Update:** Ein HiCAD-Update leert den Ordner `exe` samt `exe\Plugins`. MSTools legt darum bei jedem Start eine Kopie seiner Dateien außerhalb von HiCAD ab (`%LOCALAPPDATA%\MSTools\Ablage`, je HiCAD-Installation) und trägt ein kleines Programm in den Autostart des Benutzers ein (ohne Adminrechte). Fehlt das Plugin bei der nächsten Windows-Anmeldung, setzt es genau die Fassung zurück, die vorher installiert war. Vorhandenes wird nie überschrieben, ein deinstalliertes HiCAD bleibt deinstalliert. Abschaltbar mit `"wiederherstellungAus": true` in der tools.json.
- **Tasten überstehen ein HiCAD-Update:** Die gewählte Belegung wird gemerkt. Fehlen Tasten nach einem Update, setzt MSTools sie beim nächsten Start wieder ein – nur auf freie Tasten, nie über ein anderes Makro.
- **Tastenbefehle als gezeichnete Taste rechts unten:** Statt der Tastenreihe steht rechts in der Statuszeile eine Taste. Fährt die Maus darauf, klappt ein kleines Fenster mit allen Tastenbefehlen, Symbol und Beschreibung hoch; Maus weg, und es verschwindet. Ein Klick öffnet „Tasten einrichten“.
- **Tasten in der Toolbox verwalten:** Knopf „Tasten …“ neben „Neu laden“.
- **Taste O gestrichen** (Leerteil im ICN). Ein vorhandenes `O.MAC` bleibt unangetastet.
- **Behoben:** „Abbrechen“ in „Tasten einrichten“ schloss das Fenster nicht (auch Esc).

## v1.75 — 2026-11-16

- **Tasten für HiCAD kommen mit MSTools mit:** Zwölf Tastenmakros (B Neue Baugruppe, E Bearbeitungsebene, J Zukaufteil, K Normteilkatalog, N Strukturbaugruppe, O Leerteil im ICN, Q Aktives Teil umschalten, S Neue Skizze, T Beschriftung, W Weltkoordinatensystem, X/Y Schnittansichten aktualisieren) sind im Plugin enthalten und kommen mit jedem Update mit. Dazu erkennt MSTools die Tasten von Werkzeugen mit `werkzeug.json` unter `custom\KI` (z. B. Struktur umhängen: 4 und 5).
- **Tastenleiste unten links in der Seitenleiste:** je Taste ein Symbol und der Buchstabe. Bleibt die Maus etwa eine Sekunde darauf, fährt eine Karte mit Titel und Beschreibung ruhig von unten hoch – in der gewählten Sprache (Deutsch, Englisch, Französisch, Italienisch, Polnisch).
- **„Tasten einrichten“ fragt, bevor etwas geschrieben wird:** Beim ersten Start und wenn ein Update neue Tasten bringt, wählt der Anwender, welche Tasten er übernimmt, und kann je Funktion eine eigene Taste eintragen (A–Z, 0–9). Schon belegte Tasten sind nicht vorgewählt; wer sie trotzdem nimmt, findet sein bisheriges Makro in `sys\MSTools-Tastensicherung` – gelöscht wird nichts. Ein inhaltsgleiches eigenes Makro bleibt unverändert. Der Dialog ist jederzeit über „…“ in der Tastenleiste erreichbar; Änderungen gelten nach dem Neustart von HiCAD.

## v1.74 — 2026-11-16

- **Verwaltungsfenster startet im Vollbild und baut sofort auf:** Die HiCAD-Installationen werden einmal und im Hintergrund gelesen (bisher beim Öffnen viermal und im Fenster selbst), je Werkzeug nebeneinander. Das Fenster steht sofort, die Liste folgt nach wenigen Sekunden.
- **HiCAD-Versionen ausblenden** (Knopf „HiCAD-Versionen ▾“): Ausgeblendete Versionen zählen nicht als Abweichung und werden beim „In alle Versionen übernehmen“ nicht angefasst. Vorgabe: alles vor HiCAD 2026 SP2 ist ausgeblendet. Die Auswahl wird gemerkt.
- **Werkzeugliste als Ordnerbaum:** Statt der Spalte „Gruppe“ mit Pfaden zeigt die Liste Ordner und Unterordner zum Auf- und Zuklappen, je mit Zahl der Werkzeuge und Stand („3 mit Abweichung“). Beim Öffnen stehen nur die obersten Ordner da; „Alle Ordner auf“ / „Alle zu“; die Suche klappt alles auf. Eine markierte Ordnerzeile gilt für alle Werkzeuge darin (Hochladen, Speichern, Übernehmen).
- **Ansprechpartner aus Outlook** (Registerkarte „Kunden“ → „Outlook-Kontakte übernehmen …“): liest die Outlook-Kontakte und trägt sie bei den passenden Kunden ein – Zuordnung über Firmenname (Rechtsform und Schreibweise egal), bei mehreren Treffern über PLZ oder Ort, danach über die E-Mail-Domain. Füllt nur leere Felder, überschreibt nichts, legt keine Kunden an; fehlende Anschrift und Webseite des Kunden kommen aus seinen Kontakten. Das Ergebnis wird erst gezeigt (mit den Firmen ohne passenden Kunden) und dann auf Wunsch gespeichert. Die Daten kommen nur in die verschlüsselte Kundendatenbank.
- **Neue Felder:** je Ansprechpartner Anrede, Abteilung, Mobil, E-Mail 2, Fax, Kategorien, Notiz, Quelle; je Kunde Webseite und Bundesland. Die Suche findet auch diese Werte.
- **Vom Export in die Kundenakte:** Knopf „Kundenakte öffnen …“ unter der Kundenliste des Export-Dialogs öffnet die Kundenverwaltung beim gewählten Kunden. In der Werkzeugliste der Verwaltung führt „Kunde im Kundenreiter öffnen“ zur Registerkarte „Kunden“.

## v1.73.0 — 2026-11-16

- **Toolbox mit Ordnern und Unterordnern:** Statt einer langen Liste voller Pfade („Holzbau/Industriebau/Binder“) zeigt die Toolbox einen eingerückten Ordnerbaum. Beim Öffnen stehen nur die obersten Ordner da (Stahlbau, Fassade, Holzbau …), je mit der Zahl aller Werkzeuge darunter; Unterordner erscheinen beim Aufklappen. Die Suche klappt wie bisher alles Passende auf. Der Zustand der Zwischenordner gilt für die HiCAD-Sitzung, der der eigentlichen Gruppen wird wie bisher gespeichert.

## v1.72.0 — 2026-11-16

- **Kundenliste aus Excel importieren** (Registerkarte „Kunden“ → „Excel-Liste importieren …“): übernimmt Kundennummer, Name, PLZ, Ort, zuständigen Vertrieb, Wartung seit/bis, Anmerkung, Anzahl Lizenzen und Version in die verschlüsselte Kundendatenbank – nur dorthin. Preise und Wartungsbeträge werden nicht übernommen. Zeilen in roter Schrift gelten als „kein Wartungskunde“. Ein erneuter Import gleicht über die Kundennummer ab; eigene Namen, Ansprechpartner, Lizenznummern und Notizen bleiben.
- **Wartungskunde als Haken** je Kunde, dazu die Felder Vertrieb, Wartung seit und Anzahl Lizenzen. Die Suche findet jeden Wert, auch „keine Wartung“ und das Vertriebskürzel.
- **Wer hat Werkzeuge?** Die Kundenliste zeigt je Kunde die Zahl der im Lizenzregister freigegebenen Werkzeuge und „keine Wartung“. Filter: Kunden mit Werkzeugen (Vorgabe beim Öffnen), alle, ohne Werkzeuge, Wartungskunden, keine Wartung, keine Wartung aber Werkzeuge. Hat ein Kunde ohne Wartung noch Werkzeuge, steht das rot im Formular.
- Der Menüeintrag des Verwaltungsfensters heißt jetzt „Verwaltung: Werkzeuge und Kunden …“.

## v1.71.0 — 2026-11-16

- **Wiederherstellungsschlüssel für die Kundendatenbank:** Beim Anlegen zeigt MSTools einmal einen Schlüssel (8 Gruppen zu 4 Zeichen) zum Kopieren oder Speichern als Textdatei. Über „Kennwort vergessen?“ öffnet er die Datenbank und setzt ein neues Kennwort. Der Schlüssel wird nirgends gespeichert; über „Wiederherstellungsschlüssel …“ lässt sich jederzeit ein neuer erzeugen (der alte wird ungültig). Ein fest eingebautes Masterpasswort gibt es bewusst nicht – es stünde im Programm und würde die Datei für jeden öffnen.
- Kennwort ändern lässt Daten und Wiederherstellungsschlüssel gültig. Eine Datenbank aus 1.69.0/1.70.0 wird weiter geöffnet und beim nächsten Speichern umgestellt; MSTools weist darauf hin, solange ihr der Wiederherstellungsschlüssel fehlt.

## v1.70.0 — 2026-11-16

- **HiCAD-Versionen als Pflichtangabe:** Im Bearbeiten-Dialog gibt es je HiCAD-Jahr einen Haken (2026, 2027) und eine Auswahlliste „Mindestversion“ (31.0 / 31.1 / 31.2 für HiCAD 2026, 32.0 / 32.1 / 32.2 für HiCAD 2027). Ohne mindestens einen Haken lässt sich ein Werkzeug nicht speichern. HiCAD 2028 (33.x) ist vorbereitet und erscheint in der Auswahl, sobald MSTools in einem HiCAD 2028 läuft.
- **MSTools wertet das laufende HiCAD aus:** Ein Werkzeug, das im laufenden HiCAD keinen Haken hat oder dessen Mindestversion dort nicht erreicht ist, ist in Seitenleiste und Toolbox grau und startet nicht; Tooltip und Statuszeile nennen den Grund. Das gilt auch beim Start über das Menü. Ohne Angabe wird nichts gesperrt.
- Skriptkopf: `// MSTools-MinHiCAD: 31.1`. Die Export-Liste zeigt die Mindestversion in der Spalte „HiCAD“ („2026 · 2027 · ab 31.1“).

## v1.69.0 — 2026-11-16

- **Registerkarte „Kunden“** im Verwaltungsfenster: je Kunde Kundennummer, Name, Anschrift, beliebig viele Ansprechpartner, beliebig viele HiCAD-Lizenznummern und Gerätekennungen (je Arbeitsplatz, mit Datum der Anfrage und Bemerkung), HiCAD- und MSTools-Version beim Kunden, Wartung bis, Notiz. Suche über alle Angaben.
- **Verschlüsselte Kundendatenbank:** Die Angaben liegen in einer Datei `kunden.mstdb` im Konfigordner, verschlüsselt mit AES-256 und gegen Veränderung gesichert. Geöffnet wird sie mit einem eigenen Kennwort (einmal je HiCAD-Sitzung); das Kennwort wird nirgends gespeichert. Die Datei geht mit in die Datensicherung. Ohne Kennwort sind die Daten nicht wiederherstellbar.
- **Bestehendes bleibt unverändert:** Kundenliste des Exports und Lizenzregister werden nur gelesen. Beim Anlegen und über „Aus Bestand übernehmen“ kommen deren Kunden und Lizenznummern in die Datenbank.
- **Neuer Kunde / neue Lizenz:** Das Feld nimmt ausdrücklich auch die Gerätekennung „PC-…“ aus der Lizenzanfrage.

## v1.68.0 — 2026-11-16

- **HiCAD-Versionen je Werkzeug:** Zu jedem Werkzeug lässt sich eintragen, für welche HiCAD-Version es gebaut wurde und in welchen Versionen es funktioniert (Bearbeiten-Dialog, Skriptkopf `// MSTools-HiCAD: 2026` und `// MSTools-LäuftIn: 2026, 2027`). Die Export-Liste zeigt das in einer eigenen Spalte „HiCAD“. „Funktioniert in“ wird beim Öffnen des Exports mit den Versionen vorbelegt, in denen das Werkzeug installiert ist – eigene Angaben bleiben. Der Katalog-Export verwendet diese Angabe.
- **Gerätekennung als Ersatz der Lizenznummer:** Kann MSTools die HiCAD-Lizenznummer an einem Arbeitsplatz nicht lesen, gilt ersatzweise eine Kennung des Rechners („PC-“ und zehn Zeichen, aus der Windows-Gerätekennung abgeleitet, ohne Rückschluss auf den Rechner). Sie steht im Lizenzfenster und wird wie eine Lizenznummer gesendet und freigegeben.

## v1.67.0 — 2026-11-16

- **Katalog-Export für das Consulting-Portal** (Admin, Zahnrad-Menü): schreibt die Werkzeuge als Datei
  `{"loesungen": [...]}` wie der „Katalog-Export“ des HicadConsultingManager – je Werkzeug feste Kennung, Titel,
  Kurzbeschreibung, Lösungsart, HiCAD-Versionen, Stichwörter, Mindestrolle und Beschreibung. In den Katalog gehen nur
  Werkzeuge mit Status Beta oder Freigegeben, nichts aus „Kunden“ und „Demo“. Es wird nichts ins Netz gesendet.
  Das Format ist aus dem Consulting Manager abgeleitet und noch nicht gegen das Portal geprüft.
- **Export-Liste**: Jede Zeile zeigt das Symbol des Werkzeugs. Rechtsklick auf eine Zeile öffnet „Bearbeiten …“
  (Titel, Beschreibung, Stichwörter, Symbol), „Status ändern …“ und „Hinweis für Anwender …“.

## v1.66.0 — 2026-11-16

- **Kurzbeschreibung und Stichwörter je Werkzeug** (Anwenderwunsch): zwei neue Felder im Bearbeiten-Dialog der Toolbox
  (oder im Skriptkopf: `// MSTools-Kurz: …`, `// MSTools-Stichwörter: a, b, c`). Die Kurzbeschreibung steht im Tooltip
  direkt unter dem Titel, die Stichwörter darunter; die Suche findet ein Werkzeug auch über seine Stichwörter.
- **Bild des Dialogs** vorbereitet: Liegt neben dem Skript `vorschau\<Werkzeug-Id>\dialog.png`, zeigt der Tooltip es
  unter der Beschreibung. Es reist wie die Vorschaubilder im Paket mit.
- **Sprache folgt HiCAD**: Eine in MSTools gewählte Sprache gilt nur noch, solange HiCAD dieselbe Sprache hat wie bei
  der Wahl. Wird HiCAD umgestellt, folgt MSTools – im laufenden Betrieb und bei „Neu laden“. Fehlt ein Text in der
  Sprache, steht er auf Deutsch.

## v1.65.0 — 2026-11-16

- **Suche in allen Sprachen** (Anwenderwunsch): Das Suchfeld der Seitenleiste und der Toolbox sucht Titel und
  Beschreibung jetzt in Deutsch, Englisch, Französisch, Italienisch und Polnisch gleichzeitig – unabhängig von der
  eingestellten Sprache. „treppe“, „stairs“, „escalier“, „scala“ und „schody“ finden dasselbe Werkzeug.
- Akzente und Umlaute müssen nicht getippt werden („gelander“ und „gelaender“ finden „Geländer“, „pret“ findet
  „prêt“). Mehrere Wörter grenzen ein: jedes muss vorkommen, auch aus verschiedenen Sprachen.

- Behoben: Das Fenster „Werkzeuge je HiCAD-Version“ verschwand hinter HiCAD, sobald man in HiCAD klickte. Es bleibt
  jetzt vor dem HiCAD-Fenster.

## v1.64.1 — 2026-11-13

- **Suchfeld**: Der eingetippte Text war im schmalen Feld der Werkzeugleiste abgeschnitten. Beim Tippen weicht jetzt
  die Lupe, der Text beginnt ganz links und nutzt das Feld bis zum Löschkreuz.
- **Toolbox öffnen** steht jetzt auch im Zahnrad-Menü (zusammen mit „Neu laden“) – das Logo links in der Leiste
  öffnet sie weiterhin, wurde aber nicht als Knopf erkannt. Die Einträge des Zahnrad-Menüs haben Symbole.

## v1.64.0 — 2026-11-13

- **Symbole im HiCAD-Stil, Teil 3 – Holzbau** (Relaunch): alle 100 Holzbau-Symbole neu gezeichnet. Holz im Holzton,
  Stahl und Beton grau, die Verbindung bzw. Bearbeitung rot (Schlitzblech, Lasche, Knagge, Schnittlinie, Dübel).
  Damit sind alle 187 Werkzeugsymbole im neuen Stil.

## v1.63.0 — 2026-11-13

- **Symbole im HiCAD-Stil, Teil 2** (Relaunch): weitere 51 Werkzeugsymbole neu gezeichnet – Fassade (21), Kunden (10),
  Demo (11), Daten (4), Pfosten Riegel (4) und Optimierung. Bei den Fassaden-Anschlüssen durchgehend: Pfosten blau,
  Rohbau grau, Holz im Holzton, Glas hell, das Anschlussteil rot. Damit sind 86 der 187 Werkzeugsymbole umgestellt;
  es fehlt noch der Holzbau.
- „Rasteraufteilung“ hat ein eigenes Symbol statt eines allgemeinen aus der Bibliothek.

## v1.62.0 — 2026-11-13

- **Symbole im HiCAD-Stil, Teil 1** (Relaunch): 35 Werkzeugsymbole neu gezeichnet – Stahlbau, Punktwolke und
  Stückliste. Räumlich wie die Symbole der HiCAD-Seitenleisten: oben hell, links mittel, rechts dunkel, dünne dunkle
  Kontur, weicher Schatten. Blau = vorhandene Teile, Rot = was das Werkzeug erzeugt oder bearbeitet, Grau = Umgebung.
  Die neuen Symbole liegen im Plugin und haben Vorrang vor den Symbolen aus den Paketen – ein Werkzeug muss dafür
  nicht neu installiert werden. Schweißnaht, Gartentor-Konfigurator, Schiebetor, Überdachung und Stückliste haben
  jetzt ein eigenes Symbol statt eines allgemeinen aus der Bibliothek.
- Quelle: `icons-source/gen_icons_3d.py` (ein Symbol = eine kurze Funktion aus Quadern, Rohren und Punkten).

## v1.61.0 — 2026-11-13

- **Relaunch der Seitenleiste – näher an HiCAD** (Anwenderwunsch, Vorschlag B, Baumansicht): Gruppen wie in
  „Bauwesen-Funktionen“ nur fett auf Weiß statt blauer Balken, Zähler dezent rechts, Auswahl hellblau. Das Suchfeld
  sitzt in der Werkzeugleiste, das Logo links öffnet die Toolbox (der große Knopf unten entfällt). Der Größenregler
  steht auf dem pfirsichfarbenen Band und nennt die Größe („Große Symbole“). Die Symbole unten sind HiCAD-Kacheln:
  abgerundet, heller Blauverlauf mit Glanzkante, dunkler Rand, Überfahren im HiCAD-Orange – ab mittlerer Größe mit
  dem Namen des Werkzeugs darunter.
- Die Sprachwahl steht jetzt im Zahnrad-Menü („Sprache“), „Neu laden“ ebenfalls dort.

## v1.60.0 — 2026-11-10

- **Tooltip neu** (Anwenderwunsch): ganz oben der Status als farbige Marke (α Alpha rot, β Beta blau, ✓ Freigegeben
  grün), dann Titel und Kurztext, darunter **bis zu vier Vorschaubilder** mit Unterschrift – was kann das Werkzeug.
  Ablage neben dem Skript in `vorschau\<Werkzeug-Id>\1 - Text.png` … `4 - Text.png`; die Bilder reisen im Paket mit
  und zählen nicht zur Werkzeugversion. Aufnehmen per Rechtsklick → „Vorschaubilder“ → „Aktuelle HiCAD-Ansicht als
  Bild aufnehmen“ (nur die Szene, ohne Menüband).
- **Ein Klick startet auch oben im Baum** (Anwenderwunsch: Kunden klicken einmal und verstehen den Doppelklick nicht).
  Ein Doppelklick startet den Befehl nur einmal.
- **Nicht mehr aktuelle Werkzeuge**: die ganze Zeile ist hell rot hinterlegt, sobald auf GitHub eine neuere Fassung liegt.
- Ausrollen: das Release-Repo wird flach geklont (bei schwachem Netz brach der volle Klon ab).

## v1.59.0 — 2026-11-09

- **Status je Werkzeug: Alpha, Beta, Ausgeliefert** (Anwenderwunsch): ein kleines, unaufdringliches Zeichen vor der
  Version – rotes α = in Entwicklung, blaues β = im Test, ausgeliefert = kein Zeichen. Die Bedeutung steht im Tooltip
  (auch in der Toolbox). Festlegen und ändern: im Export per Klick auf das Zeichen (neue Spalte „Status · Version“),
  per Rechtsklick in der Seitenleiste („Status“), im Bearbeiten-Dialog oder im Skriptkopf mit
  `// MSTools-Status: beta` (hat Vorrang). Der Status steht in der Paketliste auf GitHub – Kunden sehen eine Änderung
  ohne Neuinstallation.
- **Hilfe-Menü**: Das Fragezeichen öffnet jetzt das Menü (Anleitung ist der erste Punkt), jeder Eintrag hat ein Symbol.
- **Auf-/Zuklappen-Symbole wie in HiCAD**: kleiner Baum mit Minus/Plus und schwarzem Pfeil.
- Behoben: „Bearbeiten …“ verlor den Anwenderhinweis und die Paketfamilie eines Werkzeugs.

## v1.58.2 — 2026-11-05

- **Behoben: Der Export setzte die Freigabe eines Kunden auf die hochzuladenden Pakete** (seit 1.57.0): Mit „Auf GitHub
  veröffentlichen“ und ohne „In diesem Ordner ablegen“ galten nur die Werkzeuge mit ✚/▲ als freigegeben. Lagen alle
  angehakten Werkzeuge schon aktuell auf GitHub, stand der Kunde danach bei „0 Werkzeuge“ und meldete „keine Werkzeuge
  freigegeben“; bei einer Mischung verlor er still die aktuellen. Die Freigabe entspricht jetzt immer den Häkchen.
  Eine zu Unrecht geleerte Freigabe wird beim erneuten Anhaken und Exportieren wieder richtig gesetzt.
- Neue Prüfung `tests/e2e/export-freigabe.ps1`: fährt den echten Export in einem leeren Testordner.

## v1.58.1 — 2026-11-05

- **Behoben: Beim Kunden blieb „Von GitHub übernehmen“ leer** (seit 1.57.0): Der Kopf meldete „10 Paket(e)“, die Liste war
  leer und „Ausgewählte übernehmen“ importierte nichts. Die Liste filterte beim Kunden noch nach seinem Kürzel, seit „ein
  Werkzeug, ein Paket“ heißen die Pakete aber „intern“. Der Kundenfilter gilt jetzt nur noch für den Admin; beim Kunden ist
  die Liste ohnehin auf seine Freigabe beschränkt.

## v1.58.0 — 2026-10-24

- **Favoriten** (Anwenderwunsch): Rechtsklick auf einen Befehl → „★ Zu Favoriten hinzufügen“ bzw. „☆ Aus Favoriten
  entfernen“. Die Gruppe „★ Favoriten“ erscheint automatisch ganz oben (Seitenleiste in allen Darstellungen, Symbolbereich
  und Toolbox) und verschwindet mit dem letzten Favoriten. Favoriten sind Verweise – der Befehl bleibt in seiner Gruppe,
  Bearbeiten und Updates wirken auf beide. Reihenfolge per Ziehen innerhalb der Favoriten; ein Befehl, der auf die
  Favoriten gezogen wird, kommt dazu. In der Toolbox nimmt „Löschen“ in den Favoriten nur den Favoriten weg.
  Gespeichert je Anwender in den Einstellungen (gilt in allen HiCAD-Versionen).

## v1.57.2 — 2026-10-23

- **Von GitHub übernehmen: ältere Fassungen gesperrt** (Anwenderwunsch): Ist die installierte Fassung neuer als die
  auf GitHub (Status „älter“, rote Zeile), lässt sich die Zeile nicht anhaken – auch nicht über „Alle“; der Tooltip am
  Haken sagt warum. Beim Übernehmen wird zusätzlich noch einmal geprüft. Gleiche Fassung neu einspielen bleibt möglich.

## v1.57.1 — 2026-10-22

- **Anwenderdateien bestimmen keine Version mehr** (Befund: „Gehrung Schweißverzug“ galt in HiCAD 2027 SP1 als
  2026.10.14 und damit neuer, nur weil dort einstellungen.json jünger war – die DLLs waren eine Woche älter):
  einstellungen.json/.xml, zuletzt.json, favoriten.json, dialog-layout.json, *_user.json und extract_dump_* zählen
  nicht zur Datumsversion, kommen in kein Paket mehr (sie überschrieben sonst die Einstellungen beim Kunden) und werden
  beim „In alle Versionen übernehmen“ nicht angetastet.
- **Werkzeuge je HiCAD-Version vergleicht alle Dateien eines Werkzeugs**, nicht nur das Skript (Prüfsumme über Pfade und
  Inhalte, Dateien über 8 MB nach Größe, zwischengespeichert). Abweichende DLLs bei gleichem Skript fallen jetzt auf.
  Ohne Version im Skriptkopf steht die Datumsversion statt „vorhanden“.
  - Je Rechner neu kompilierte Varianten-DLLs (`*.Variante.dll`, `*.Variante_<hash>.dll`) zählen nur nach Größe,
    FMV-Laufzeitdateien (`fmv\HiCAD_3102\…`) gar nicht.
  - Inhalt anders, Zeitstempel aber weniger als 2 Minuten auseinander: kein Raten mehr – „anders in … (gleiches Datum –
    prüfen)“, Zelle mit ≠; „In alle Versionen übernehmen“ überschreibt dort nichts.

## v1.57.0 — 2026-10-22

- **Ein Werkzeug, ein Paket** (Anwenderentscheid; Befund: „Gehrung Schweißverzug“ lag intern als 2026.10.02, beim Kunden
  als 2026.10.14 – 12 Werkzeuge lagen doppelt auf GitHub):
  - Der Export lädt immer das eine (interne) Paket hoch. Ist links ein Kunde gewählt, ändert er dessen Freigabe und lädt
    nur hoch, was intern fehlt oder älter ist (✚/▲); liegt alles aktuell, wird nur die Freigabeliste veröffentlicht.
  - Jeder Kunde bekommt weiterhin nur, was für seine Lizenznummer freigegeben ist (seit 1.38.0 über die Lizenzliste, inkl.
    Testzeitraum) – ohne eigenes Paket.
  - „Stand“ vergleicht immer mit dem einen Paket; „GitHub neuer“ gilt gegen die neueste Fassung in allen Kanälen.
  - Verwaltung: **„Kunden-Pakete zusammenführen …“** – entfernt Kunden-Pakete, deren Werkzeug intern gleich oder neuer
    liegt (ohne Vermerk „zurückgezogen“), und öffnet für neuere erst den Export (intern).
  - Ein Werkzeug, das intern weiter auf GitHub liegt, gilt beim Kunden nicht als „nicht mehr auf GitHub“.
- **Von GitHub übernehmen:** ganze Zeile schwach grün (auf GitHub neu/neuer – übernehmen) bzw. schwach rot (auf GitHub
  älter als installiert). Die Spalte „Kunde“ sieht nur noch der Admin; vorausgewählt wird auch aus dem internen Paket.

## v1.56.0 — 2026-10-21

- **Je Werkzeug einstellen und bei Kunden ändern** (Anwenderwunsch) – in der MSTools-Verwaltung (HiCAD: Hilfe ▾ →
  „Werkzeuge je HiCAD-Version …“, Tools Manager: Reiter „MSTools“), Rechtsklick auf ein Werkzeug:
  - **Freigaben dieses Werkzeugs …** (auch Doppelklick): alle Kunden mit Haken, Lizenznummer und Testzeitraum
    (dauerhaft, 14 Tage, 1 Monat, 3 Monate, verlängern). Abhaken entzieht – auch bei „alle Werkzeuge“ (dann alle
    übrigen). Gesperrte Lizenzen bleiben gesperrt, Kunden ohne Lizenznummer sind grau. Vor dem Entziehen eine Rückfrage.
    „Speichern und veröffentlichen“ lädt nur die Freigabeliste hoch. Hinweis, wenn das Werkzeug noch nicht als
    Intern-Paket auf GitHub liegt (dann finden Kunden es nicht).
  - **Bearbeiten …** (Titel, Beschreibung, Gruppe, Symbol, Dateien – derselbe Dialog wie in der Toolbox) und
    **Hinweis für Anwender …**.
  - **Als Datei speichern …** / Knopf „Markierte als Datei speichern …“: Paketdateien (.mstools) in einen Ordner, ohne
    GitHub, je Werkzeug aus der neuesten Fassung – für Kollegen ohne Git (Importieren ▾ → Aus Datei …).
- Neue Spalte **Kunden** („3 Kunden“, Namen im Tooltip).

## v1.55.0 — 2026-10-21

- **MSTools-Verwaltung als Modul – auch für den Tools Manager** (Anwenderwunsch: dieselbe Verwaltung im Admin-Tool, jede
  Erweiterung sofort in beiden): Namensraum `MSTools.Verwaltung` mit fester Schnittstelle (Version 1):
  `VerwaltungsModul.Erzeugen(kontext)` liefert die komplette Verwaltung als WPF-Element, dazu `KonfigOrdner`,
  `KundeWaehlen` und `StandFuer` (Freigaben/Tests/veröffentlicht je Kunde für den Kundenreiter des Gastgebers).
  Der Gastgeber gibt HiCAD-Installationen, Kunden (`IKundenQuelle`), Thema hell/dunkel, Sprache und Protokoll mit.
  Läuft MSTools aus einer Schattenkopie, richten sich Konfigordner, HiCAD-Stamm und Symbole nach der Hauptinstallation
  (höchste MSTools-Version). Ohne den in MSTools eingeschalteten Admin-Modus zeigt das Modul nur einen Hinweis.
- **Werkzeuge je HiCAD-Version** (auch in HiCAD: Hilfe ▾ → „Werkzeuge je HiCAD-Version …“, nur Admin): Tabelle mit
  jeder HiCAD-Installation, GitHub intern und GitHub für den gewählten Kunden; neueste Fassung ★, ältere ↓, fehlende rot,
  GitHub neuer ↑. Suche, „Nur Abweichungen“.
  - „Markierte hochladen ▾“: aus der jeweils neuesten Fassung oder aus einer bestimmten HiCAD-Version, immer als
    Intern-Paket (bei einem Kunden wäre die Auswahl seine Freigabe).
  - „In alle Versionen übernehmen“: neueste Fassung in ältere/fehlende Installationen kopieren, ersetzte Dateien bleiben
    als `.bak`; gesperrte Dateien (laufendes HiCAD) werden gemeldet und übersprungen.
  - „Export und Freigaben …“: der gewohnte Export-Dialog.
- **Datensicherung umfasst jetzt die Symbole** (Konfigordner `icons`, eigene und Paket-Symbole) – auf einem neu
  installierten Rechner holt „Wiederherstellen“ sie mit zurück.
- Werkzeuge ohne Version im Skriptkopf: gleicher Inhalt gilt als gleich; bei anderem Inhalt entscheidet das Datum und
  der Stand sagt das („älter (nach Datum) in …“).
- Kunden des Gastgebers werden in die MSTools-Kundenliste gespiegelt (anlegen, Name und erste Lizenznummer
  nachziehen, nie löschen) – der Export in HiCAD zeigt dieselben Kunden.

## v1.54.0 — 2026-10-21

- **Export: Intern-Pakete sichtbar** (Anwenderwunsch – viele Werkzeuge gehen an intern UND an mehrere Kunden): Die Spalte
  heißt jetzt „Intern · Kunden“. Liegt ein Werkzeug als Intern-Paket auf GitHub, steht dort „🏢 Intern 0.2.168“ (Tooltip:
  Version und Zeitpunkt des Hochladens) – unabhängig davon, welcher Kunde links gewählt ist. Daneben wie bisher die
  Kunden mit Freigabe; ihr Tooltip zeigt je Kunde, welche Version für ihn auf GitHub liegt bzw. „noch nicht auf GitHub“.

## v1.53.1 — 2026-10-21

- **Kunden kommen jetzt an ihre Werkzeuge** (Befund bei einer Neuinstallation beim Kunden: leere Seitenleiste und leere
  Toolbox, kein Weg zu GitHub):
  - Leerer Zustand in Seitenleiste und Toolbox: Knopf „Werkzeuge von GitHub holen …“ mit passendem Text (statt „Paket
    importieren“, das Kunden nicht haben).
  - Der Knopf (und „Importieren ▾ → Von GitHub …“ beim Kunden) prüft vorher die Lizenz neu – eine eben veröffentlichte
    Freigabe gilt sofort, ohne HiCAD-Neustart.
  - Beim Start lief der Werkzeug-Abgleich bei einer frischen Installation, bevor die Lizenzliste da war, und fand deshalb
    nichts. Ändert die Lizenzprüfung die Freigabe, wird der Abgleich jetzt sofort nachgeholt – die Meldung „neue Werkzeuge
    verfügbar“ kommt gleich beim ersten Start.

## v1.53.0 — 2026-10-21

- **Export in Spalten** (Anwenderwunsch, wie in Excel): Werkzeug · Version · Stand · Test · Kunden · Freigabe · Hinweis mit
  Spaltenköpfen; die Spalten stehen auf allen Ebenen bündig. **Stand als Symbol**: ✔ aktuell, ▲ geändert (hochladen),
  ✚ noch nie hochgeladen, ⚠ auf GitHub neuer. **Ganze Zeile eingefärbt**, wenn nicht aktuell (gelb geändert, rot GitHub
  neuer, blau noch nie hochgeladen). Die Versionsspalte nennt bei Abweichung auch die Version auf GitHub.
- **Testversionen im Blick**: MSTools merkt sich, wann ein Test angelegt wurde. Die Zeile zeigt „bis 19.11.2026 · noch
  29 Tage“, abgelaufene Tests rot „abgelaufen 18.10.2026“; der Tooltip nennt Beginn, Ende, Dauer. Die Kundenliste zeigt
  „2 im Test (1 abgelaufen)“, die Kundendetails alle Tests mit Zeitraum.

## v1.52.0 — 2026-10-21

- **Werkzeuge reparieren** (Befund: in HiCAD 2027 SP1 fehlten 9 Werkzeugen die Dateien – alle HiCAD-Versionen teilen
  eine Werkzeugliste, aber jede hat ihren eigenen `custom`-Ordner): Beim Start meldet MSTools Werkzeuge ohne Dateien in
  dieser HiCAD-Version. „Reparieren“ kopiert sie aus einer anderen HiCAD-Installation auf dem Rechner (neueste Fassung
  nach Skriptkopf-Version), sonst über das Paket auf GitHub (mit Vorschau). Vorhandene Dateien, Protokoll-Ordner und
  Sicherungen (*.bak) bleiben unberührt.
- **Neue Standard-Darstellung: Baum mit Symbolbereich** (Anwenderwunsch) – für neue Installationen; bestehende
  Installationen werden einmalig von der alten Vorgabe „Liste“ umgestellt (Kompakt und Nur Icons bleiben). Wer danach
  wieder „Liste“ wählt, behält sie.

## v1.51.0 — 2026-10-20

- **Fehler melden / Verbesserung vorschlagen per Rechtsklick** (Anwenderwunsch): In der Seitenleiste (alle Darstellungen)
  und im Werkzeugkasten öffnet ein Rechtsklick auf ein Werkzeug ein kleines Menü. Der Dialog hat zwei Schaltflächen für
  die Art, ein Textfeld, Name und Firma (werden gemerkt), „Bildschirmfoto von HiCAD mitsenden“ (vor dem Dialog
  aufgenommen) und „Bilder anhängen …“ für eigene Screenshots.
- „Senden“ baut ein Paket (Bericht mit Werkzeug, Version, Gruppe, Skript, MSTools-/HiCAD-Version, Sprache, Stufe, Lizenz;
  Werkzeugdaten; Protokoll der letzten zwei Tage ohne Windows-Benutzernamen; Bilder) und öffnet eine fertige Mail an
  msabitzer@isdgroup.at (Outlook/Thunderbird über Simple MAPI; sonst mailto + Paket im Explorer markiert).
  Pakete liegen im Konfigordner unter `rueckmeldungen` („Paket ansehen“). Übernommen aus 947/61.
- Hilfe ergänzt.

## v1.50.0 — 2026-10-20

- **Export warnt vor älteren Fassungen** (Anwenderwunsch): Liegt auf GitHub schon eine neuere Version als in dieser
  HiCAD-Installation, zeigt die Werkzeugzeile rot „⚠ GitHub neuer (0.1.95)“ statt „geändert“; der Tooltip nennt beide
  Versionen. „Nur geänderte“ hakt solche Werkzeuge nicht an. Sind sie beim Hochladen angehakt, fragt MSTools:
  trotzdem hochladen / diese abwählen und weitermachen / abbrechen.
- **Werkzeuge suchen im Export**: Suchfeld über dem Baum (Titel oder Gruppe, mehrere Wörter); Gruppen mit Treffern
  klappen während der Suche auf, ohne den gemerkten Zustand zu ändern.
- **Symbole statt „Auf“/„Zu“**: dieselben Symbole wie in der Seitenleiste.

## v1.49.0 — 2026-10-16

Rückmeldung eines Kollegen mit HiCAD auf Italienisch: viele Werkzeug- und Gruppennamen blieben deutsch, keine Sprachumschaltung.

- **Übersetzungen werden mitgeliefert**: Titel aller 160 Werkzeuge und alle Gruppennamen in Englisch, Französisch,
  Italienisch und Polnisch stecken jetzt im Plugin (`uebersetzungen.json`) – sie wirken bei jedem Anwender, ohne dass
  Pakete neu hochgeladen werden. Übersetzungen aus der eigenen Konfiguration bzw. dem Skriptkopf haben Vorrang.
  Die ausführlichen Beschreibungen (Tooltip) sind vorerst nur bei 39 Werkzeugen übersetzt.
- **Fahne für alle**: Die Sprachumschaltung in der Werkzeugleiste ist in jeder Stufe sichtbar, die gewählte Sprache wird
  gemerkt. Neu: „Automatisch – wie HiCAD“.
- **Neuere Version direkt am Werkzeug**: Liegt auf GitHub eine neuere Fassung, steht neben dem Werkzeug „⬆ Version“
  (zusätzlich zur Meldung beim HiCAD-Start und stündlich).
- Hilfe ergänzt (Fahne, Update-Marke).

## v1.48.3 — 2026-10-16

Rückmeldung eines Kollegen nach Neuinstallation: graue Kreuze statt Symbolen, Toolbox verschwindet hinter HiCAD.

- **Symbole überstehen eine Neuinstallation**: Symbole aus Werkzeug-Paketen und eigene Symbole liegen jetzt im
  Konfigordner (`icons`), nicht mehr nur im Plugin-Ordner, den eine Neuinstallation ersetzt. Beim Start sichert MSTools
  vorhandene eigene Symbole einmal dorthin.
- **Fehlende Symbole repariert MSTools selbst**: Fehlt einem installierten Werkzeug sein Symbol, holt MSTools es beim
  Start aus dem Werkzeug-Paket auf GitHub (nur die Symbol-Dateien) und baut die Leiste neu auf.
- **Fenster bleiben vor HiCAD**: MSTools-Fenster ohne eigenen Besitzer (z. B. die Toolbox) gehören jetzt dem
  HiCAD-Hauptfenster. Bisher hing das am WPF-Hauptfenster, das in manchen HiCAD-Sitzungen fehlt oder schon geschlossen
  ist – dann rutschte die Toolbox hinter HiCAD.

## v1.48.2 — 2026-10-14

- **Export: beim Öffnen ist kein Werkzeug angehakt** (Anwenderwunsch). Ein gewählter Kunde zeigt weiter seine Freigaben, die Startmeldung „geändert seit dem letzten Hochladen“ hakt weiter genau die geänderten an.

## v1.48.1 — 2026-10-14

- **Export startet im Vollbild** (Anwenderwunsch); „Wiederherstellen“ verkleinert auf die bisherige Fenstergröße.

## v1.48.0 — 2026-10-14

- **Hilfe direkt in MSTools** (Anwenderwunsch: keine HTML-Seite für Kunden, getrennt nach Kunde / ISD intern / Admin):
  Der Hilfe-Knopf öffnet ein eigenes Fenster – Suche oben, Abschnitte links, Inhalt rechts, Knöpfe mit ihrem Symbol.
  - **Kunde** (auch ohne Lizenz): nur Standardknöpfe – Starten, Suchen, Werkzeugleiste, Updates, Testversionen, Lizenz,
    Einstellungen, Probleme.
  - **ISD intern**: zusätzlich Werkzeuge hinzufügen/bearbeiten, eigenes Icon, Importieren, MSTools-Block, Ordner.
  - **Admin**: alles, dazu Export, Lizenzen verwalten, Ansicht als, Datensicherung; Umschalter „Hilfe ansehen als“ und
    „Ausführliche Anleitung (Browser)“.
  - Mit „Ansicht als …“ zeigt auch die Hilfe die gewählte Stufe.

## v1.47.0 — 2026-10-14

- **Eigenes Icon** (Anwenderwunsch): In „Tool hinzufügen / Bearbeiten“ neben der Icon-Suche „+ Eigenes Icon …“ – ein
  beliebiges Bild (PNG, JPG, BMP, GIF, ICO) wird quadratisch eingepasst (transparenter Rand), in 16, 32 und 256 px als
  `eigen-<name>-*.png` im Icon-Ordner abgelegt und gleich ausgewählt. Es geht mit dem Werkzeug ins Paket und bleibt bei
  MSTools-Updates erhalten. Die Kategorie „Eigene Icons“ steht in der Auswahl ganz oben.

## v1.46.0 — 2026-10-14

- **Testzeitraum je Werkzeug und Kunde** (Anwenderwunsch, z. B. 1 Monat): im Export je Werkzeugzeile „⏱ Test“ →
  14 Tage / 1 Monat / 3 Monate, verlängern um 1 Monat oder dauerhaft freigeben. Mit „Neu angehakte nur zum Test“
  bekommt jedes neu angehakte Werkzeug den Zeitraum (Standard 1 Monat). Gespeichert im Lizenzregister, veröffentlicht
  in der Freigabeliste (Abschnitt `test`, ohne Klartext-Nummern).
- Beim Kunden: Tooltip „⏱ Testversion bis …“, 7 Tage vor Ende und nach Ablauf eine Meldung beim Start; nach dem letzten
  Testtag ist das Werkzeug nicht mehr sichtbar. Schutz gegen zurückgestellte Uhr: gilt das späteste aus Systemdatum,
  Ausstellungsdatum der Liste und zuletzt gesehenem Datum.
- **Testzeitraum nachträglich ändern** – auch für Werkzeuge, die schon auf GitHub liegen oder schon geladen wurden: er
  steckt in der Freigabeliste, nicht im Paket. Neu im Export: **„⬆ Freigaben jetzt veröffentlichen“** lädt nur die
  Freigabeliste hoch; wirksam beim nächsten HiCAD-Start des Kunden.
- **Neue Werkzeuge und Updates melden**: zusätzlich zum Start prüft MSTools stündlich, solange HiCAD läuft. Die Meldung
  trennt „Neu“ und „Update“, zeigt Testversionen mit Enddatum und meldet jedes Paket je Sitzung nur einmal.
- Export: Knöpfe „▾ Auf“ / „▸ Zu“ kürzer, damit der Kundenname im Titel Platz hat.

## v1.45.1 — 2026-10-13

- **Export: Gruppen ein-/ausklappen wird gemerkt** (Anwenderwunsch): jede Gruppe und Untergruppe klappt über ihr
  Dreieck, dazu „▾ Aufklappen“ / „▸ Zuklappen“ für alle. Der letzte Zustand bleibt beim nächsten Export erhalten
  (`settings.exportZu`). Seitenleiste und Toolbox merken ihn wie bisher.

## v1.45.0 — 2026-10-13

- **Hinweis für Anwender je Werkzeug** (Anwenderwunsch, z. B. „braucht sehr viel Arbeitsspeicher“): im Export je
  Werkzeug über „ℹ Hinweis“ eintragen (gelb „⚠ Hinweis“, wenn gesetzt) oder im Skriptkopf
  `// MSTools-Hinweis: …` (hat Vorrang). Der Hinweis reist im Paket mit und steht beim Anwender
  - im Update-Angebot und in „Von GitHub übernehmen“,
  - im Tooltip der Kachel,
  - vor dem Start in einem kleinen Fenster („Starten“ / „Abbrechen“, „nicht mehr anzeigen“ – erscheint wieder,
    wenn sich der Text ändert).
- Anders als „Was hat sich geändert?“ (gilt für einen Upload) bleibt der Hinweis beim Werkzeug, bis er entfernt wird.

## v1.44.2 — 2026-10-13

- **Export: „wer hat schon was“** (Anwenderwunsch: versehentlich zu viel angehakt?): Vor dem Export für einen Kunden
  mit Lizenz zeigt MSTools, was sich an seiner Freigabe ändert – **Neu dazu**, **Wird entzogen**, **Hat er schon** –
  und fragt nach. Mit „Nein“ zurück zur Auswahl.
- **„↺ Änderungen verwerfen“** unter der Kundenliste setzt die Häkchen des Kunden auf den Stand beim Öffnen des
  Exports zurück und speichert ihn.
- **Alte tools.json-Sicherungen aufräumen** (Anwenderwunsch): Beim Start bleiben die 10 neuesten
  `tools.json.bak-<Zeit>` liegen, ältere wandern in `tools.json-sicherungen-archiv-JJJJ-MM.zip` im Konfigordner (erst
  nach geprüfter Aufnahme entfernt). Benannte Sicherungen bleiben. Sie entstehen durch Ausroll-Skripte anderer Werkzeuge.
- GitHub-Hinweis im Export: Kunde ohne Kürzel zeigt „bekommt beim ersten Hochladen ein Kürzel“ statt eines Platzhalters.

## v1.44.1 — 2026-10-13

- **Export: welche Kunden bekommen das Werkzeug?** (Anwenderwunsch) Jede Werkzeugzeile zeigt eine Marke
  „👥 Kundenname“ bzw. „👥 3 Kunden“; der Tooltip listet alle Kunden mit Freigabe (Lizenzregister, ohne ISD intern;
  Kunden mit „alle Werkzeuge“ stehen bei jedem Werkzeug). Ändert sich eine Auswahl, wird die Marke sofort neu berechnet.
- **„In diesem Ordner ablegen“ ist standardmäßig aus** (Anwenderwunsch): Pakete gehen nur auf GitHub, außer der Haken
  wird bewusst gesetzt.

## v1.44.0 — 2026-10-13

**Datensparsamkeit** (Anwenderwunsch: so wenig Kundendaten wie möglich veröffentlichen, DSGVO ohne Graubereich):

- **Pakete ohne Kundendaten**: Eine Paketdatei enthält nur noch das Paket-Kürzel des Kunden – keinen Namen, keine
  HiCAD-Lizenznummer, keine Werkzeugliste (bisher stand der Kunde vollständig im Paket).
- **Kürzel statt Kundennummer auf GitHub**: Jeder Kunde bekommt im Lizenzregister ein zufälliges Kürzel (z. B.
  `k3f9a1c07e`). Release-Name, Dateinamen und `pakete.json` nennen nur das Kürzel. Welches Kürzel zu welchem Kunden
  gehört, steht nur im Register am Rechner (und in der OneDrive-Sicherung). Der Kunde findet sein Kürzel über seine
  Lizenznummer in der Freigabeliste.
- **Freigabeliste Format 3**: Lizenznummern stehen nur als langsamer Schlüssel (PBKDF2-SHA256, 100 000 Runden, Salz)
  drin – die kurzen Nummern lassen sich nicht mehr in Sekunden durchprobieren. Beim Anwender kostet das einmal ca. 0,3 s,
  das Ergebnis wird am Rechner gemerkt. Ältere MSTools-Versionen erkennen Format 3 nicht und sehen keine Werkzeuge
  mehr – Update auf 1.44.0 nötig.
- **Warnung beim Hochladen**: Steht ein Kundenname oder eine Kundennummer im Änderungstext oder in einem Werkzeugtitel,
  fragt der Export nach, bevor es öffentlich auf GitHub geht.
- **Lizenzanfrage**: nur die HiCAD-Lizenznummer ist nötig; Kundennummer und Firma sind freiwillig, Rechnername und
  Ansprechpartner entfallen.

## v1.43.0 — 2026-10-13

- **Ohne Freigabe keine Werkzeuge – streng** (Anwenderwunsch: „das ist das Wichtigste“): Eine HiCAD-Lizenz, die nicht
  im Lizenzregister freigegeben ist, sieht und lädt keine Werkzeuge mehr – auch dann, wenn noch keine Freigabeliste
  veröffentlicht oder geladen ist (bisher: dann alles). Ausnahmen: 5212 (ISD intern) und der Admin.
- **Lizenznummer am Rechner gemerkt**: Bei Netzlizenzen kann die Abfrage dauern. MSTools baut beim Start mit der zuletzt
  gelesenen Nummer auf (`hicad-seriennummer.txt` im Konfigordner) und prüft danach die echte; weicht sie ab, wird sofort
  nachgezogen. Die Dauer der Abfrage steht im Protokoll.
- **Export: Auswahl wird je Kunde gespeichert** (Anwenderwunsch: Häkchen war nach Kundenwechsel weg): beim Anhaken
  (nach kurzer Pause), beim Kundenwechsel und beim Schließen – in der Kundenliste und, mit Lizenznummer, im
  Lizenzregister. Grüne Zeile „✓ Auswahl gespeichert“.
- Besser zu sehen: angehakte Werkzeuge fett, je Gruppe „(2 von 18)“, Marken **freigegeben** / **+ dazu** /
  **– wird entzogen** gegenüber dem Stand beim Öffnen, Schalter „Nur angehakte zeigen“.
- Lizenznummer eines Kunden ändern: „Bearbeiten …“ (seit 1.42.1); eine neu eingetragene Nummer übernimmt die gemerkte Auswahl.
- Die Lizenzliste geht beim Hochladen mit, sobald sich eine Freigabe seit dem Öffnen des Exports geändert hat.

## v1.42.2 — 2026-10-13

- **Alle Fenster in der Taskleiste** (Anwenderwunsch: Dialoge verschwinden hinter HiCAD und sind dann nicht mehr zu
  finden): jedes MSTools-Fenster (Export, Import, Einstellungen, Neuer Kunde, Download, …) hat einen eigenen
  Taskleisten-Eintrag mit „MSTools — …“ im Titel.
- Auch Dialoge der **gestarteten Werkzeuge** (Skripte und ihre DLLs unter `{HiCAD}\custom` oder außerhalb von HiCAD),
  die sich selbst aus der Taskleiste nehmen, holt MSTools beim Öffnen wieder hinein. Fenster von HiCAD selbst bleiben
  unberührt.

## v1.42.1 — 2026-10-13

- **Kunde nur mit Nummer und Name anlegen** (Anwenderwunsch): „+ Neuer Kunde …“ im Export verlangt Kundennummer und
  Kundenname; die HiCAD-Lizenznummer ist optional und kann später ergänzt werden. Der Kunde wird sofort in
  `customers.json` gespeichert (und mit der OneDrive-Datensicherung gesichert). Doppelte Kundennummern werden abgewiesen.
- **Kunde bearbeiten**: „Bearbeiten …“ oder Doppelklick ändert Name und Lizenznummer (die Kundennummer bleibt).
  Eine erstmals eingetragene Lizenznummer kommt ins Lizenzregister; die Werkzeuge setzt der nächste Export.
- „Lizenzanfrage einfügen“ für einen vorhandenen Kunden ohne Lizenz trägt ihm die Nummer ein, statt einen zweiten anzulegen.
- Fehler beim Speichern erscheinen als Meldung.

## v1.42.0 — 2026-10-13

- **Export neu geordnet** (Anwenderwunsch: Kunden und Lizenzen im Export verwalten): links die Kundenliste mit Suche,
  „Intern (ohne Kunde)“ oben, je Kunde Nummer, Lizenz und Stand der Freigabe; darunter „+ Neuer Kunde …“,
  „Lizenzanfrage einfügen“ und die Angaben zum gewählten Kunden. Rechts der Werkzeugbaum über die volle Höhe,
  Ziel und GitHub kompakt darunter.
- **Auswahl = Freigabe**: Beim Wählen eines Kunden sind seine freigegebenen Werkzeuge angehakt und markiert
  („freigegeben“). Der Export setzt die Freigabe genau auf die angehakten Werkzeuge; was abgehakt wurde, wird nach
  Rückfrage (mit Liste) entzogen. ISD-intern-Lizenzen bleiben unberührt, gesperrte werden wieder freigegeben.
- Neue Kunden aus dem Export landen in Kundenliste und Lizenzregister (Kundennummer Pflicht) und damit auch in der
  OneDrive-Datensicherung.

## v1.41.0 — 2026-10-13

- **Datensicherung der Admin-Daten** (Anwenderwunsch: alles muss eine Neuinstallation des Rechners überstehen):
  Werkzeugliste, Lizenzregister, Kundenliste und Testszenen-Listen gehen automatisch in den Firmen-OneDrive
  (`OneDrive\MSTools-Sicherung`: `aktuell\` plus ein Stand je Tag, 60 Tage, die letzten 10 bleiben immer) – beim
  HiCAD-Start als Admin, nach „Lizenzen verwalten“, nach dem Export und nach den Einstellungen; nur bei Änderung.
- Einstellungen → Admin → **Datensicherung**: Ordner wählen, „Jetzt sichern“, „Wiederherstellen …“ (Stand wählen, die
  jetzigen Dateien bleiben als „…vor-wiederherstellung-…“ daneben), „Ordner öffnen“.
- **Neuinstallation erkannt**: wird auf einem Rechner ohne Lizenzregister das Admin-Passwort eingegeben und liegt in der
  Sicherung eines, bietet MSTools an, alles zurückzuholen.
- Der private Signierschlüssel wird bewusst nicht mitgesichert; liegt er auf C:, warnt die Admin-Karte.

## v1.40.1 — 2026-10-13

- **„Ansicht als → Testnummer eingeben …“** (Admin): beliebige HiCAD-Lizenz- oder Kundennummer vorführen. Steht sie im
  Lizenzregister, zeigt MSTools genau die Freigabe dieses Kunden (auch unveröffentlicht); eine unbekannte Nummer zeigt, was ein
  noch nicht freigegebener Kunde sieht; 5212 = ISD intern. Die letzte Nummer bleibt bis zum Neustart vorbelegt.
- In der Vorschau trägt der Hinweis „keine Werkzeuge“ jetzt „[Vorschau]“ – er betrifft nicht die eigene Lizenz.

## v1.40.0 — 2026-10-13

- **„Lizenzen verwalten“ aufgeräumt** (Anwenderwunsch: übersichtlich und einfach zu erweitern):
  - **+ Neuer Kunde …**: kleines Formular (Lizenznummer Pflicht, Name, Kundennummer, Art), prüft doppelte Nummern,
    „Nummer dieses Rechners“ per Knopf, danach gleich die Werkzeugauswahl.
  - **Lizenzanfrage einfügen**: den Anfragetext aus der Kunden-Mail kopieren – Lizenznummer, Kundennummer und Firma werden
    übernommen (auch aus zitierten Antworten mit „> “). Steht die Nummer schon drin, springt die Liste dorthin.
  - Eine Spalte **Art** (Kunde / ISD intern / gesperrt) statt der Haken „Freigegeben“ und „ISD intern“.
  - **Status farbig**: veröffentlicht (grün), noch nicht veröffentlicht (gelb), Fehler (rot: Lizenznummer fehlt oder
    doppelt, Kunde ohne Werkzeuge); Übersichtszeile mit Zählern; Tooltip der Werkzeuge zeigt ihre Namen.
  - **Suche und Filter** (Kunden, ISD intern, gesperrt, nicht veröffentlicht, mit Fehlern); Liste nach Namen sortiert.
  - Werkzeugauswahl: **„Werkzeuge übernehmen von …“** einem anderen Kunden und danach anpassen.
  - Signierschlüssel eingeklappt; beim Schließen Rückfrage, wenn etwas nicht gespeichert ist.
- **Kunden nur noch an einer Stelle pflegen**: der Export bietet auch alle Kunden aus dem Lizenzregister an, samt
  HiCAD-Lizenznummer.

## v1.39.0 — 2026-10-13

- **Stufen statt Entwicklermodus-Schalter** (Anwenderentscheid): ein MSTools für alle Kunden, die HiCAD-Lizenz bzw. das
  Admin-Passwort bestimmt, was sichtbar ist.
  - **Admin** (Passwort): alles – Export, Lizenzen und Werkzeugfreigaben, Versionen/GitHub-Stand, Sprachfahne.
  - **ISD intern** (5212 oder im Register angehakt): alle Werkzeuge, dazu eigene Werkzeuge pflegen (Werkzeugkasten
    Hinzufügen/Bearbeiten/Löschen, Verschieben per Ziehen, Import aus Datei, Konfig-/Protokollordner, Pfade).
  - **Kunde**: nur seine freigegebenen Werkzeuge; starten, suchen, Testszenen, Updates, „Von GitHub übernehmen“, Lizenz.
  - **Ohne Lizenz** (nicht lesbar oder nichts freigegeben): keine Werkzeuge, Hinweis in der Seitenleiste, Lizenzmeldung
    mit „Per E-Mail senden“ bei **jedem** HiCAD-Start, bis die Freigabe da ist.
- **„Ansicht als …“** (Auge ▾ in der Werkzeugleiste, nur Admin): ISD intern, ohne Lizenz oder ein Kunde aus dem
  Lizenzregister vorführen – auch noch nicht veröffentlichte Freigaben. Blaues Band „Vorschau: …“ mit „Zurück zu
  Admin“; gilt bis zum Neustart.
- **Einstellungen als Registerkarten** (Darstellung, Update, HiCAD-Lizenz, Pfade, Admin) statt einer langen Liste; je Stufe
  nur die passenden Karten. „Entwicklermodus“ heißt jetzt „Admin-Bereich (Passwort)“.
- Neu: eine nicht lesbare HiCAD-Lizenz gibt keine Werkzeuge mehr frei (bisher: alle).

## v1.38.0 — 2026-10-13

- **Werkzeuge je Kunde freigeben** (Anwenderwunsch): ein Kunde sieht nur die Werkzeuge bzw. Holzbau-Anschlüsse, die
  für seine HiCAD-Lizenz freigegeben sind – nicht freigegebene sind ausgeblendet (Seitenleiste, Werkzeugkasten,
  HiCAD-Menü, „Von GitHub übernehmen“, Update-Meldung). ISD intern (5212 und im Register angehakte Lizenzen) sieht alles,
  der Entwicklermodus ebenfalls. Die Lizenznummer liest MSTools selbst aus HiCAD.
- **So entsteht die Freigabe**: der Kunde schickt seine Lizenznummer (Einstellungen → HiCAD-Lizenz → Per E-Mail senden),
  sie wird im Export beim Kunden als „HiCAD-Lizenznummer“ eingetragen. Der Export gibt die exportierten Werkzeuge für
  diese Lizenz frei und veröffentlicht die Freigabeliste im selben Commit wie die Pakete. Kunden mit Freigabe bekommen
  zusätzlich die internen Pakete (z. B. Holzbau) angeboten – gefiltert auf ihre Anschlüsse.
- **Lizenzen verwalten**: neue Spalten „ISD intern“ und „Werkzeuge“ (Auswahl nach Gruppen mit Suche, „alle, auch
  künftige“); Status „Werkzeuge noch nicht veröffentlicht“.
- `lizenzen.json` Format 2 (`intern`, `werkzeuge` je Fingerabdruck) – ältere MSTools lesen sie weiter wie Format 1.
  Ohne Abschnitt `werkzeuge` sieht jeder alles wie bisher. Keine Namen, keine Klartext-Nummern.
- Kunde ohne freigegebene Werkzeuge: Hinweis mit seiner Lizenznummer und dem Weg „Per E-Mail senden“ (5 Sprachen).
- Wichtig: Sichtbarkeit, kein Kopierschutz – die Skripte liegen lesbar im custom-Ordner, die Pakete sind öffentlich.

## v1.37.1 — 2026-10-13

- **Sprechblase „Neu: Testszene laden“ entfernt** (Anwenderwunsch: störte mehr, als sie half). Der Knopf „Testszene laden“
  und sein Tooltip bleiben unverändert.

## v1.37.0 — 2026-10-13

- **Befehle nur mit offener Konstruktion samt Hauptbaugruppe** (Anwenderwunsch): ist keine Konstruktion geöffnet
  oder hat sie keine Hauptbaugruppe, sind alle Befehle grau und starten nicht – in der Seitenleiste (alle Ansichten),
  im Werkzeugkasten und im HiCAD-Menü. Ein Band unter dem Suchfeld und der Tooltip nennen den Grund („Keine
  Konstruktion geöffnet“ bzw. „Die Konstruktion hat keine Hauptbaugruppe“, 5 Sprachen). Der Knopf „Testszene laden“
  bleibt bedienbar, er öffnet ja gerade eine Konstruktion.
- MSTools prüft jede Sekunde (`ActiveScene`, `Scene.MainAssembly`) und vor jedem Start noch einmal. Ist der
  HiCAD-Zustand nicht lesbar, bleibt alles bedienbar. Jeder Wechsel steht im MSTools-Protokoll („HiCAD-Zustand: …“).

## v1.36.1 — 2026-10-13

- **Tooltips erscheinen später** (Anwenderwunsch: beim Suchen verdeckten sie die Befehle): erst nach 1 Sekunde
  Stillstand statt 0,2–0,35 s, und beim Weiterfahren über die nächsten Befehle nicht mehr sofort (WPF zeigte nach dem
  ersten Tooltip alle weiteren ohne Wartezeit). Seitenleiste in allen Ansichten und Werkzeugkasten.
- **Suchfeld**: „Suchen …“ verschwindet, sobald man hineinklickt – vorher stand der Cursor mitten im Platzhalter.
- **HiCAD 2027 SP1** (`C:\HiCAD\HiCAD_3201`) ist drittes Ausrollziel; nutzt dieselbe Werkzeugliste wie 2026 und 2027.

## v1.36.0 — 2026-10-12

- **Pakete von GitHub zurückziehen** (Entwicklermodus, Anwenderwunsch): in „Von GitHub übernehmen“ die Pakete anhaken
  und „Von GitHub entfernen …“ – nach Rückfrage werden sie aus `pakete.json` genommen und die Dateien auf GitHub
  gelöscht. Niemand kann sie danach neu herunterladen; erneut hochladen geht jederzeit über Export.
- **Anwender behalten das Werkzeug**: im Tooltip steht bei der Version „Nicht mehr auf GitHub (entfernt am …) – bleibt
  installiert“ (5 Sprachen). Im Entwicklermodus zeigt die GitHub-Spalte „GitHub zurückgezogen“ mit Datum, Kunde und
  Version. `pakete.json` führt dazu die Liste `zurueckgezogen`; wird das Werkzeug wieder hochgeladen, entfällt der
  Vermerk von selbst.

## v1.35.0 — 2026-10-10

- **Testszenen nicht mehr im Paket, sondern beim Klick nachgeladen**: Befund – 70 % der Holzbau-Pakete waren
  Testszenen (598 von 855 MB), die kaum jemand öffnet. Der Export nimmt jetzt jede Szene, die eine mitgepackte
  `testszenen.json` nennt, aus dem Paket und lädt sie getrennt ins Release `testszenen-<werkzeug>` (nur neue oder
  geänderte, Vergleich über Größe und SHA-256). Beim Anwender erscheint der Knopf trotzdem; der erste Klick holt die
  Szene **mit eigenem Fenster und Fortschrittsbalken** („10,0 MB von 61,8 MB · 16 %“, Abbrechen jederzeit), danach
  liegt sie im Zwischenspeicher `%LOCALAPPDATA%\MSTools\Testszenen\<werkzeug>\<version>` und öffnet sofort.
- **Paketfamilien**: Werkzeuge mit `// MSTools-Paket: Holzbau` im Skriptkopf werden beim Export EIN Paket (gemeinsame
  DLL einmal, Version = höchste der Familie). In der Paketliste steht es als „Holzbau (91 Werkzeuge)“ und ersetzt die
  bisherigen Einzelpakete; Abgleich, Update-Prüfung und „Von GitHub übernehmen“ erkennen jedes enthaltene Werkzeug.
  Der Holzbau ist damit gepackt ≈ 32 MB statt 91 Pakete mit zusammen 855 MB.
- Größenschätzung vor dem Export rechnet Familien ohne doppelte Dateien und ohne Testszenen.

## v1.34.4 — 2026-10-10

- **Upload: Werkzeuge mit gleichem Titel verdrängen sich nicht mehr** – Befund beim ersten Holzbau-Upload als
  Release-Anhänge: 91 Anhänge, aber 90 Einträge in `pakete.json`, weil zweimal „Schwalbenschwanz“ (ZM20, HF08) unter
  demselben Dateinamen eingetragen wurde. Jetzt bekommt der zweite die Werkzeug-Id angehängt, wie schon beim Anhang.

## v1.34.3 — 2026-10-10

- **Export-Abschluss ohne Wegklicken** (Anwenderwunsch): bei Erfolg erscheint unten im Dialog eine kurze grüne Meldung
  („✓ Export erfolgreich: 90 Pakete abgelegt und auf GitHub veröffentlicht“) mit „Schließt in 5 s …“; danach schließt
  der Dialog samt Meldung von selbst („Schließen“ geht sofort).
- **Bei einem Fehler bleibt der Dialog offen** und eine Meldung nennt den Grund – Paket nicht schreibbar (z. B.
  fehlende Datei), Kopie im Zielordner unvollständig oder Upload fehlgeschlagen. Danach kann erneut „Exportieren“
  gedrückt werden. Bisher schloss der Dialog auch nach einem fehlgeschlagenen Upload.

## v1.34.2 — 2026-10-10

- **Export mit Fortschrittsbalken, Fenster bleibt bedienbar**: Befund – beim Export von 90 Holzbau-Werkzeugen stand der
  Dialog lange ohne Rückmeldung, Scrollen ging nicht. Die Pakete werden jetzt im Hintergrund geschrieben; Balken und
  Zeile zeigen „Paket 12/90 · Pfette über Binder“, danach „In den Zielordner kopieren“ und nahtlos das Hochladen.
  Schließen während des Schreibens wird mit einem Hinweis verhindert.
- **Größenprüfung VOR dem Schreiben**: MSTools schätzt die Paketgrößen nach denselben Regeln wie beim Packen (wenige
  Sekunden) und fragt bei Paketen über 100 MB oder zusammen über 500 MB nach – Standard ist „Nein“. Anlass: jedes
  Holzbau-Paket war 610 MB groß (ganzer gemeinsamer Ordner samt Testszenen), zusammen ≈ 70 GB, die nach einer halben
  Stunde Schreiben auch noch in den OneDrive-Zielordner kopiert worden wären. Die Rückfrage vor dem Upload entfällt.

## v1.34.1 — 2026-10-10

- **Knopf „Testszene laden“ wieder nur als Symbol** (Anwenderwunsch: die Beschriftung neben jedem Werkzeug war zu
  viel). Tooltip, Auswahlmenü mit „Mehr …“ und der einmalige Hinweis nach dem Update bleiben unverändert.

## v1.34.0 — 2026-10-09

- **Werkzeug-Pakete als Release-Anhänge statt Dateien im Repository**: Befund – jede hochgeladene Fassung blieb für
  immer in der Git-Geschichte (Arbeitsstand schon 1,8 GB), jeder Export holte vorher das ganze Repository, und GitHub
  lehnt Dateien über 100 MB ab; mit den Testszenen des Holzbaus (≈ 520 MB) wären Uploads gescheitert. Jetzt liegt je
  Kunde ein Vorab-Release `pakete-<kunde>` (nie „Latest“, das bleibt das Plugin-Release); jedes Paket wird dort mit
  eindeutigem Namen angehängt (bis 2 GB je Paket), `pakete.json` zeigt darauf. Ersetzte Fassungen löscht der nächste
  Upload nach einer Stunde Schonfrist. Kein Klon mehr: ein Probe-Upload dauerte 5–7 s.
- `pakete.json` und die Lizenzliste werden über die GitHub-Schnittstelle als **ein** Commit geschrieben; lädt
  gleichzeitig jemand anderes hoch, führt MSTools die Liste neu zusammen statt sie zu überschreiben.
- Anmeldung unverändert: die Git-Anmeldung dieses Rechners (Git Credential Manager); im Plugin steht kein Zugang.
- Fortschrittsbalken nach gesendeten Bytes („Hochladen 2/5 · 12,0 MB von 40,0 MB“).
- Export-Rückfrage bei großen Paketen jetzt ab 100 MB je Paket bzw. 500 MB zusammen (Downloadgröße für Anwender).
- Vorhandene Einträge (Links auf einen Commit, bis 1.33) bleiben gültig; Anwender brauchen kein Update dafür.

## v1.33.3 — 2026-10-09

- **Testszenen kommen mit dem Werkzeug** (Auftrag 947/58): liefert ein Werkzeug im eigenen Ordner eine `testszenen.json`
  mit (`aktiv: true`, Pfade relativ zur Datei), zeigt die Seitenleiste den Knopf für **alle** Anwender, nicht nur im
  Entwicklermodus. `aktiv: false` oder eine Werkzeugversion über `gueltig_bis` blendet ihn wieder aus. Die lokalen
  Testszenen-Listen aus 1.33.0 gelten weiter, aber nur im Entwicklermodus.
- **Knopf mit Text „Testszene“** statt nur Symbol, Tooltip erklärt in einem Satz, was er tut (bei mehreren Szenen:
  Auswahl beim Klick). Liefert das Werkzeug einen Hilfe-Link (`hilfe`), steht im Menü zusätzlich „Mehr …“.
- **Szenen öffnen schreibgeschützt** (`Context.Load(pfad, true)`): Testdateien werden nicht versehentlich überschrieben.
- **Einmaliger Hinweis „Neu“**: nach einem Update, das Testszenen bringt, zeigt eine kleine Sprechblase am ersten Knopf,
  was neu ist – mit „Mehr …“ und „Verstanden“. Gemerkt je Plugin- und Werkzeugversion in
  `%LOCALAPPDATA%\MSTools\hinweise-gesehen.txt`; allgemein gebaut, für spätere Neuerungen wiederverwendbar.
- Alle neuen Texte in Deutsch, Englisch, Französisch, Italienisch und Polnisch.
- **Export: Rückfrage bei sehr großen Paketen** (größtes > 50 MB oder zusammen > 300 MB) vor dem GitHub-Upload, mit
  Größe und Name des größten Pakets. Hintergrund: mit allen Testszenen wäre jedes Holzbau-Paket ≈ 0,5 GB groß.

## v1.33.2 — 2026-10-09

- **Upload bricht nicht mehr ab, wenn im Zielordner Dateien fehlen**: Befund – beim Export in den OneDrive-Ordner fehlten
  nach dem Ersetzen gleichnamiger Pakete 21 von 83 Dateien, der Upload brach mit „Datei nicht gefunden“ ab und kein
  einziges Paket kam auf GitHub. Jetzt schreibt MSTools die Pakete immer zuerst in einen eigenen Zwischenordner
  (%TEMP%\MSTools-Export) und lädt von dort hoch; in den Zielordner wird nur kopiert. Fehlt dort danach eine Kopie,
  meldet die Statuszeile das, der Upload ist nicht betroffen. Alte Zwischenordner (> 6 h) werden weggeräumt.
- **Dateimuster in den zugehörigen Dateien**: `{HiCAD}\custom\MSHolzverbindung\fmv\HV_DA01_*` nimmt nur die passenden
  Dateien dieses Ordners mit – im MSTools-Block, beim Packen, bei der Versionsermittlung und im Eintrag-Dialog. Damit
  kann ein Werkzeug aus einem gemeinsamen Ordner nur seine eigenen Dateien ausliefern (Holzbau bisher ≈ 21 MB je Paket,
  weil jedes alle 837 Variantendateien enthielt). Auftrag an 947/58: `99 Übergabe\prompts\947-58-mstools-dateien-schlank.md`.

## v1.33.1 — 2026-10-09

- **Export: Häkchen „In diesem Ordner ablegen“** unter „3. Ziel“. Abgewählt werden die Pakete nur für den GitHub-Upload
  in einen temporären Ordner geschrieben; der Zielordner bleibt unberührt, Ordnerfeld ausgegraut. Weder Ordner noch
  GitHub gewählt → Hinweis statt Export. Die Wahl wird gemerkt (settings.exportFolderOff).

## v1.33.0 — 2026-10-09

- **Knopf „Testszene laden“ im Entwicklermodus** (Auftrag 947/58): je Werkzeug-Zeile ein kleiner Knopf rechts neben der
  Version (Liste, Kompakt, Baum), wenn es auf diesem Rechner eine Testszene gibt. Ein Klick öffnet sie in HiCAD
  (`Context.Load`, vorhandene Zeichnungen bleiben offen, nichts wird gespeichert); mehrere Szenen → Auswahl („Alle
  Varianten“, „Praxisbeispiel“ …). Ist die Szene schon offen, fragt MSTools: wechseln oder noch einmal laden.
- Quelle: JSON-Listen der Werkzeug-Familien (`kacheln[].id/szenen[].titel/pfad`), eingetragen unter Einstellungen →
  Entwickler → **Testszenen-Listen**; gespeichert nur lokal in `%LOCALAPPDATA%\MSTools\testszenen-listen.txt`, nie in
  tools.json und nie im Export. Fehlt eine Liste, eine Szene oder das Laufwerk: kein Knopf, keine Meldung. Gelesen im
  Hintergrund, damit ein nicht erreichbarer Netzpfad nichts aufhält.
- Das Ladeskript wird nur aus ASCII erzeugt (Umlaute als \u…) – HiCAD liest Skripte nicht als UTF-8.

## v1.32.6 — 2026-10-09

- **Fortschrittsbalken beim Hochladen auf GitHub**: In der Fußzeile des Export-Dialogs Balken mit Prozent, Phase,
  Datenmenge und Geschwindigkeit (aus dem Fortschritt von git: Holen 0–25 %, Eintragen 25–40 %, Hochladen 40–100 %).
- **Dialog hing nach dem Upload und ließ sich nicht schließen**: git startet beim Push den Credential Manager, der im
  Hintergrund weiterlief und die Ausgabekanäle offen hielt – MSTools wartete darauf ewig. Jetzt höchstens 5 s.
- **Nach dem Upload**: Meldung „Upload erfolgreich“, danach schließt der Dialog von selbst. Schließen während des Uploads
  geht nach Rückfrage; der Upload läuft dann im Hintergrund zu Ende und meldet sein Ergebnis.

## v1.32.5 — 2026-10-04

- **Export-Dialog gegliedert wie die Seitenleiste**: Werkzeuge als Gruppenbaum (Hauptgruppen als blaues Band,
  Untergruppen eingerückt, auf-/zuklappbar, Namen übersetzt). Das Häkchen einer Gruppenüberschrift wählt alle Werkzeuge
  der Gruppe samt Untergruppen; teilweise gewählte Gruppen zeigen es halb.

## v1.32.4 — 2026-10-04

- **Fahne nur noch im Entwicklermodus**: MSTools folgt immer der HiCAD-Sprache (live seit 1.30). Die Fahne ▾ in der
  Werkzeugleiste erscheint nur noch im Entwicklermodus, als Prüfhilfe für Übersetzungen. Ohne Entwicklermodus wird eine
  früher gewählte Fahnen-Sprache nicht mehr verwendet; beim Ausschalten des Entwicklermodus gilt sofort wieder die
  HiCAD-Sprache. Die Fahnen im Eintrag-Dialog (Übersetzungen) bleiben.

## v1.32.3 — 2026-10-04

- **Gruppen einzeln auf- und zuklappen**: Jede Gruppe mit Untergruppen hat in ihrer Überschrift zwei kleine Knöpfe –
  mit allen Untergruppen aufklappen bzw. zuklappen (Baum, Liste, Kompakt, Nur Icons). Der Zustand wird einmal gespeichert.
- Einstellungen: Beschriftung „Konfigurationsordner (Werkzeugliste)“ – die Protokolle liegen seit 1.26 je Benutzer.
- **Anleitung aktualisiert**: Untergruppen und Klappknöpfe, Baumansicht mit Farben, Sprache folgt HiCAD und übersetzte
  Werkzeuge, Version im Tooltip, Hilfe-Menü, Entwicklermodus mit GitHub-Stand statt Start-Dialog, stündliche
  Update-Prüfung, Zusammenarbeit mehrerer Programme an der Werkzeugliste; neue Bilder.

## v1.32.2 — 2026-10-04

- **Baumansicht farbig**: Hauptgruppen mit blauem Farbband (Verlauf, dunkelblauer Streifen links, blaue fette Schrift),
  Untergruppen zart blau hinterlegt. Die Auswahl – deren Symbole unten stehen – im HiCAD-Orange, ebenso beim Überfahren.

## v1.32.1 — 2026-10-04

- **Baumansicht**: Hauptgruppen (Stahlbau, Fassade, Holzbau, Daten, Kunden) sind immer als Band hinterlegt wie die
  Kopfzeilen der Liste. Die Auswahl – deren Symbole unten stehen – ist davon abgesetzt: kräftigeres Blau mit blauer Linie.

## v1.32.0 — 2026-10-04

- **Werkzeuge in allen Sprachen**: Titel und Beschreibung je Werkzeug auf Englisch, Französisch, Italienisch und
  Polnisch (tools.json: `texts` je Eintrag, Deutsch bleibt in title/description). MSTools zeigt sie in der aktuellen
  Sprache – Seitenleiste, Baum, Symbolbereich, Toolbox, Tooltip und Menü – und schaltet live mit HiCAD um; fehlt eine
  Übersetzung, gilt der deutsche Text.
- **Gruppennamen übersetzt** (tools.json: `groupTexts` je Pfadteil, z. B. „Stahlbau“ → „Steel construction“).
- **Eintrag-Dialog**: neuer Abschnitt „Übersetzungen“ mit Fahne, Titel und Beschreibung je Sprache; fehlt ein Titel,
  fragt MSTools beim Speichern nach.
- **MSTools-Block**: `// MSTools-Titel-en:`, `// MSTools-Beschreibung-fr:` usw. – füllt leere Übersetzungen.
- **Tooltip mit Version** – auch für Anwender ohne Entwicklermodus („Version 0.1.6“), ebenso im Menü.
- Alle 36 vorhandenen Werkzeuge und 11 Gruppen wurden übersetzt.
- Zusammenführen der tools.json übernimmt auch Gruppenübersetzungen anderer Schreiber.

## v1.31.1 — 2026-10-04

- **Baumansicht**: Version und GitHub-Stand (Entwicklermodus) stehen ganz rechts in der Zeile, wie in der Liste. Die
  Baumzeilen gehen dafür über die ganze Breite; die Auswahl markiert die ganze Zeile, Mausberührung hellblau.

## v1.31.0 — 2026-10-04

- **Versionshinweise in der Hilfe**: Hilfe ▾ → „Versionshinweise …“ zeigt die Neuerungen aller Versionen lesbar an.
  Die installierte Version ist grün markiert, neuere (noch nicht installierte) orange. Quelle ist die CHANGELOG im
  öffentlichen Release-Repo; ohne Internet die in MSTools eingebaute Fassung. Übersetzt in fünf Sprachen.
- **Update-Meldung**: neuer Link „Was ist neu?“ zeigt genau die Versionen zwischen der installierten und der neuen.
- Release-Text auf GitHub = Abschnitt der jeweiligen Version aus der CHANGELOG.

## v1.30.0 — 2026-10-04

- **Sprache folgt HiCAD live**: Stellt man in HiCAD die Sprache um, schaltet MSTools sofort mit um (Seitenleiste,
  Menüs, Fahne, übersetzte Dialoge). Ein Sprachwächter liest alle 2 s die drei Quellen exe\AppLanguage.txt, die
  Oberflächenkultur des HiCAD-Threads und ISD.Localization.AppLanguage.Current (geprüft in HiCAD 2027: alle drei lesbar).
  Eine frühere Wahl über die Fahne wird beim HiCAD-Wechsel aufgehoben; danach gilt wieder die HiCAD-Sprache, auch beim
  nächsten Start.

## v1.29.1 — 2026-10-04

- **Baumansicht wie „Bauwesen-Funktionen“ bedienen**: Oben im Baum startet ein **Doppelklick** das Werkzeug, ein einfacher
  Klick wählt es nur aus (unten erscheinen die Symbole seiner Gruppe). Unten im Symbolbereich startet weiter ein
  einfacher Klick.

## v1.29.0 — 2026-10-04

- **Untergruppen**: Der Gruppenname ist ein Pfad mit „/“ – „Fassade/Fußpunkt“, „Fassade/Kopf und Attika“,
  „Holzbau/Zapfen“, beliebig tief. Gleicher Pfadanfang = gemeinsamer Knoten (Reihenfolge des ersten Auftretens),
  gleich lautende Gruppen werden zusammengelegt. Das Dateiformat bleibt; ältere MSTools zeigen den Pfad als flache Gruppe.
- **Baum mit Symbolbereich** (neue Darstellung, Einstellungen → Darstellung): wie die HiCAD-Leiste
  „Bauwesen-Funktionen“ – oben Gruppenbaum mit Befehlen (16-px-Symbol, Klick startet), unten die Symbole der gewählten
  Gruppe samt Untergruppen mit Größenregler (16–64 px, gemerkt), Trennlinie verschiebbar. Im Entwicklermodus Version und
  GitHub-Stand im Baum.
- **Liste, Kompakt, Nur Icons** zeigen Untergruppen eingerückt mit eigener Kopfzeile; Zähler „(n)“ zählt alles darunter.
- Zugeklappte Zwischenknoten werden gemerkt (`settings.collapsedPaths`); Alles auf-/zuklappen und die Suche wirken auf
  alle Ebenen.
- **HiCAD-Menü**: Untermenüs je Pfadebene.
- Verschieben per Ziehen auf eine Gruppenkopfzeile legt in deren vollen Pfad ab (Liste/Kompakt/Nur Icons).

## v1.28.1 — 2026-10-04

- **Update-Meldung kam nicht**: HiCAD 2027 startete 80 s nach dem Release 1.28.0 und meldete „aktuell (1.27.0)“ –
  raw.githubusercontent.com lieferte trotz nocache-Parameter noch die alte version.json (GitHub hält auch die
  Zuordnung main → Commit bis 5 Minuten). Die Update-Prüfung liest jetzt zuerst über die GitHub-API (wie seit 1.17 die
  Paketliste), raw nur als Rückfall.
- **Prüfung auch während HiCAD läuft**: stündlich still; eine neue Version erscheint in der Statuszeile („? ▾ → Auf
  Update prüfen“), ohne Fenster mitten in der Arbeit. Übersprungene und bereits bereitgestellte Versionen nicht.

## v1.28.0 — 2026-10-04

Gleichzeitige Schreiber der tools.json (mehrere Claude-Chats tragen per Skript Kacheln ein, zwei HiCAD-Instanzen
teilen eine Datei). Befund: MSTools schrieb seinen alten Speicherstand zurück – Einträge verschwanden (Stützenstoß
02.10.), Versionen fielen zurück (Treppe 0.1.77 → 0.1.72, Gittermast 0.1.140 → 0.1.110 am 04.10.).

- **Zusammenführen statt Überschreiben**: Vor jedem Speichern liest MSTools die Datei frisch und arbeitet Änderungen
  von außen ein (neue, geänderte, verschobene, gelöschte Einträge, Einstellungen); hat MSTools dieselbe Stelle selbst
  geändert, gewinnt die eigene Änderung. Danach Nachkontrolle: geht eine fremde Id verloren, wird der vorige Stand
  zurückgeschrieben und das Speichern abgebrochen.
- **Sperre `tools.json.lock`** wie `99 Übergabe\werkzeuge\gemeinsam.py`: exklusiv anlegen, bis 30 s warten, nach
  120 s verwaist.
- **Automatisch neu laden**: Ein Dateiwächter bemerkt Änderungen anderer Programme (auch über `\\localhost\C$`) und
  baut die Seitenleiste neu auf – „Neu laden“ ist dafür nicht mehr nötig.
- **Unbekannte Felder bleiben erhalten** (z. B. künftige Felder neuerer Versionen oder von Skripten).
- UTF-8 ohne BOM wie bisher.

## v1.27.0 — 2026-10-04

- **Export ohne Protokolle und Sicherungen**: Beim Auflösen eines Werkzeugordners kommen die Ordner `logs`, `log`,
  `temp`, `tmp`, `obj`, `.git`, `.vs` sowie `*.log`, `*.bak` (auch die Sicherungen des Imports), `*.tmp`, `*.lock`,
  `desktop.ini` und `Thumbs.db` nicht mehr ins Paket. Bisher gingen z. B. Protokolle der Werkzeuge mit lokalen Pfaden
  an die Kunden. Einzeln eingetragene Dateien sind nicht betroffen. Probe: Fassadenkonsole und Bandgerüst ohne die 299
  Protokoll-/Sicherungsdateien gepackt.

## v1.26.0 — 2026-10-04

Rückmeldung M. Kast (Mail „MCP - Plugin-Tools“), Punkte für MSTools:

- **Zustimmung je Benutzer**: `MSTools_accepted.txt` liegt jetzt unter `%LOCALAPPDATA%\MSTools` statt neben der DLL
  in `exe\Plugins` (Serverinstallationen, mehrere Benutzer). Eine bestehende Zustimmung am alten Ort gilt weiter und
  wird beim ersten Start übernommen.
- **Protokolle nach `%LOCALAPPDATA%\MSTools\logs`** statt in den Konfigurationsordner unter custom – custom ist bei
  Kunden auf dem Server oft schreibgeschützt. Der Menüpunkt „Protokollordner“ öffnet den neuen Ort.
- **Windows-Textgröße** (Bedienungshilfen → „Text vergrößern“, z. B. 130 %): Seitenleiste und alle MSTools-Fenster
  skalieren mit; feste Fenstergrößen wachsen mit und bleiben auf dem Bildschirm. Prüfhilfe ohne Windows-Umstellung:
  Umgebungsvariable `MSTOOLS_TEXTGROESSE=130`.

## v1.25.0 — 2026-10-04

- **Kein Hochlade-Dialog mehr beim HiCAD-Start**: Im Entwicklermodus öffnet sich beim Start kein Fenster „Werkzeuge seit
  dem letzten Hochladen geändert“ mehr. Hochgeladen wird manuell über Export (dort „Nur geänderte“). Die Statuszeile
  meldet nur noch, wie viele Werkzeuge lokal neuer sind. Anwender ohne Entwicklermodus bekommen die Update-Meldung
  für ihre Werkzeuge wie bisher.
- **Version auf GitHub neben der lokalen Version** (nur Entwicklermodus): „GitHub 0.1.6“ rechts in jeder Zeile –
  grün gleich, orange lokal neuer (hochladen), blau GitHub neuer, grau noch nicht auf GitHub. Tooltip mit Kunde und
  Upload-Zeitpunkt. Geladen beim Start, mit dem Neu-laden-Knopf und nach dem Hochladen; offline bleibt die Anzeige leer.

## v1.24.0 — 2026-10-04

- **Lizenzmeldung: Adresse und Mailtext zum Kopieren**: Startet „Per E-Mail senden“ das falsche Mailprogramm, lassen
  sich die Empfängeradresse (**Adresse kopieren**) und der vollständige Anfragetext mit Seriennummer, HiCAD- und
  MSTools-Version, Kundennummer und Rechnername (**Text kopieren**) direkt aus dem Dialog übernehmen. Der Text steht
  sichtbar im Dialog und liegt nach „Per E-Mail senden“ zusätzlich in der Zwischenablage. Feste Dialoggröße, alle
  fünf Sprachen.

## v1.23.0 — 2026-10-04

- **Werkzeugversion in der Seitenleiste (nur Entwicklermodus)**: In den Darstellungen Liste und Kompakt steht rechts in
  jeder Zeile die Version des Werkzeugs (MSTools-Block bzw. Änderungsdatum). Werkzeuge ohne Versionsangabe bleiben leer.
  Beim Ausschalten des Entwicklermodus verschwindet die Anzeige sofort.

## v1.22.0 — 2026-10-03

- **Lizenzen verwalten im Plugin (Variante A, Entwicklermodus)**: Hilfe ▾ → „Lizenzen verwalten …“ bzw. Einstellungen →
  Entwickler. Lokales Register (`lizenz-register.json`, nur auf dem Entwicklerrechner) mit Kundennummer, Kundenname,
  HiCAD-Seriennummer, Häkchen „Freigegeben“ und Notiz; Spalte „Auf GitHub“ zeigt veröffentlicht / noch nicht
  veröffentlicht / wird entzogen. „Diese HiCAD-Seriennummer übernehmen“, Kundenname aus der Kundenliste des Exports.
- **„Speichern und Freigabeliste veröffentlichen“**: erzeugt `lizenzen.json` (nur Fingerabdrücke, ohne 5212), signiert
  mit dem geladenen Schlüssel und lädt per Git hoch (ein Commit, wie die Werkzeug-Pakete). Ohne Schlüssel nach Rückfrage
  unsigniert – im Testbetrieb in Ordnung.
- **Signierschlüssel** erzeugen oder laden (RSA-XML, gleiches Format wie der Tools Manager – es darf nur einen geben),
  Fingerabdruck anzeigen, öffentlichen Schlüssel kopieren. Der private Schlüssel bleibt in seiner Datei; im Register
  steht nur der Pfad.
- Lizenzmeldung zeigt auf dem Entwicklerrechner zusätzlich, für welchen Kunden die Seriennummer eingetragen ist.
- Weiterhin Testbetrieb: nichts wird gesperrt.

## v1.21.0 — 2026-10-03

- **Lizenz (Vorbereitung, Testbetrieb – sperrt nicht)**:
  - Beim ersten Start je HiCAD-Seriennummer erscheint „Lizenzdaten dieses Arbeitsplatzes“ mit Seriennummer, Status,
    **„Per E-Mail senden“** (fertige Anfrage an msabitzer@isdgroup.at) und „Kopieren“; jederzeit über Hilfe ▾ → Lizenz …
    In allen fünf Sprachen, feste Dialoggröße.
  - Prüfung gegen die Freigabeliste `lizenzen.json` (+ `.sig`) aus dem öffentlichen Repo, offline aus dem
    Zwischenspeicher. Format 1 eingefroren: nur SHA-256 der Seriennummern, keine Namen (siehe
    `docs/lizenz/Konzept-Lizenzfreigabe.md`). RSA-SHA256-Signatur, Prüfung aktiv, sobald der öffentliche Schlüssel
    aus dem Tools Manager eingetragen ist.
  - `settings.lizenzModus`: `test` (Standard), `aus`, `scharf`. Nur „scharf“ + sicher fremde Seriennummer sperrt den
    Skriptstart; 5212 (ISD intern) ist immer frei; nicht lesbare Seriennummer, fehlende oder ungültige Liste sperren nie.
- Konzept für Freigaben ohne Neu-Export, auch vom Handy (GitHub Actions bzw. Cloudflare Worker), mit Kosten und Datenschutz.

## v1.20.0 — 2026-10-02

- **Mehrsprachig (Schritt 1)**: Deutsch, Englisch, Französisch, Italienisch, Polnisch - die Sprachen des
  HiCAD-Sprachdialogs. Startsprache aus `<HiCAD>\exe\AppLanguage.txt` (1031/1033/1036/1040/1045), oben in der
  Seitenleiste ein **Fahnen-Knopf ▾** zum Umschalten; die Wahl wird gemerkt (`settings.sprache`). Fahnen als kleine
  Grafik, weil Windows Flaggen-Emoji in WPF nur als Buchstaben zeigt.
- Übersetzt: Seitenleiste (Werkzeugleiste, Suche, Menüs Zahnrad/Hilfe/Import, Gruppen, Leerzustand), Toolbox.
  Die Dialoge (Einstellungen, Export, Import, Werkzeug anlegen …) folgen im nächsten Schritt.
- Technik: `Loc` (Texte je Sprache) und Markup-Erweiterung `{l:T Schlüssel}`; ein Sprachwechsel schaltet sofort um.

## v1.19.1 — 2026-10-02

- Export-Dialog (auch aus der Startmeldung „Jetzt hochladen …“) deutlich größer: fast volle Bildschirmhöhe, bis
  1000 px breit, in der Größe veränderbar; die Werkzeugliste nutzt den freien Platz statt fester 320 px. Bisher musste
  man bei 28 Werkzeugen in der Liste und im Fenster scrollen.

## v1.19.0 — 2026-10-02

- **Änderungshinweis je Werkzeug**: „Von GitHub übernehmen“ hat die Spalte „Was ist neu“ (ganzer Text als
  Tooltip), die Startmeldung „Werkzeug-Updates verfügbar“ zeigt den Hinweis hinter dem Namen.
- Herkunft: Zeile `// MSTools-Änderung: …` im Skriptkopf (MSTools-Block, mehrere Zeilen werden verbunden; auch
  `MSTools-Aenderung`/`-Kommentar`) oder das neue Feld „Was hat sich geändert?“ im GitHub-Bereich des Export-Dialogs
  (gilt für alle gewählten Werkzeuge; die Skriptzeile hat Vorrang). Gespeichert als `kommentar` in `pakete.json`.

## v1.18.0 — 2026-10-02

- **Neue Werkzeug-Varianten werden automatisch erkannt** (Grundlage: die seit 1.17.0 selbst hochzählende Version).
  - **Entwicklermodus, beim HiCAD-Start:** Meldung „N Werkzeuge seit dem letzten Hochladen geändert“ mit
    „GitHub-Version → lokale Version“ je Werkzeug und Kunde; „Jetzt hochladen …“ öffnet den Export mit genau diesen
    Werkzeugen, dem passenden Kunden und angehaktem GitHub-Häkchen.
  - **Export-Dialog:** je Werkzeug „neu“ (noch nie hochgeladen), „geändert“ oder „aktuell“ gegenüber GitHub für den
    gewählten Kunden, Zusammenfassung darunter, Knopf „Nur geänderte“.
  - **Anwender, beim HiCAD-Start:** Meldung „N Werkzeug-Updates verfügbar“ (neu oder neuer für die eigene
    Kundennummer); „Übernehmen …“ öffnet „Von GitHub übernehmen“ mit Vorauswahl.
- Die Werkzeug-Prüfung läuft nach der MSTools-Update-Prüfung (nicht, solange ein MSTools-Update ansteht) und folgt
  derselben Einstellung „Beim Start von HiCAD auf neue Versionen prüfen“.
- `pakete.json` wird über die GitHub-API gelesen (kein 5-Minuten-Zwischenspeicher), sonst über die raw-Adresse.
- **Absicherung Werkzeugliste**: Läuft MSTools in einem Prozess mit virtualisiertem %APPDATA% (z. B. aus der
  Claude-App gestartet) und gibt es noch keine virtuelle Kopie der `tools.json`, griff die Erkennung aus 1.6.0 nicht.
  Seit 1.17.0 speichert das Laden still mit; das Ersetzen traf dann die echte Datei, die neue landete in der virtuellen
  Kopie, die gemeinsame Liste war weg (2026-10-02 14:08, aus der Sicherung wiederhergestellt). Jetzt prüft MSTools den
  Prozess selbst mit einer Probedatei und arbeitet dann immer über `\\localhost\C$\…`.

## v1.17.0 — 2026-10-02

- **MSTools-Block im Startskript**: Das Werkzeug sagt selbst, was dazugehört. Kommentarblock im Skriptkopf
  (vor `using`), alle Zeilen optional, Groß/Klein egal:
  `// MSTools-Version: …`, `// MSTools-Dateien: {HiCAD}\custom\…` (mehrfach, auch relativ zum Skriptordner),
  `// MSTools-Titel: …`, `// MSTools-Beschreibung: …`, `// MSTools-Icon: …`, `// MSTools-Gruppe: …`.
  Vorlage in README und Anleitung.
- **Automatisch, ohne Knopf**: Beim Wählen des Skripts belegt der Dialog Titel, Beschreibung, Icon, Gruppe,
  Version und Dateien aus dem Block vor. Beim Laden der Werkzeugliste (Seitenleiste, Toolbox; nur der Kopf,
  zwischengespeichert über die Änderungszeit), beim Öffnen von „Eintrag bearbeiten“ und vor jedem Export bzw.
  GitHub-Paket übernimmt MSTools **Version und Dateien** und speichert sie still in `tools.json`. Titel,
  Beschreibung und Icon bestehender Einträge bleiben, wie der Anwender sie gesetzt hat (nur leere werden gefüllt).
- Dialog: Steht der Block im Skript, ist die Dateiliste „aus dem Skript“ und nicht editierbar, „Neu erkennen“,
  „Datei…“ und „Ordner…“ sind ausgeblendet. Ohne Block läuft die bisherige Erkennung automatisch beim Öffnen
  und bei der Skriptwahl; neue Funde eines gespeicherten Eintrags kommen ohne Häkchen dazu.
- **Version zählt automatisch hoch**: Reihenfolge `MSTools-Version` aus dem Block, sonst das jüngste
  Änderungsdatum von Skript und allen zugehörigen Dateien/Ordnern als `JJJJ.MM.TT.HHMM` (nur Verzeichnisdaten,
  OneDrive-Platzhalter werden nicht geladen; `*.log`, `*.tmp`, `logs\` u. Ä. zählen nicht; über 5000 Dateien
  oder 2 s: nur Skript und DLLs). Erst wenn das nicht geht: `// Version:`-Kopfzeile, dann DLL-Version.
  Das Versionsfeld im Dialog ist nur noch Anzeige.
- **Versionsvergleich beim Import** (Datei und GitHub) über Zahlenteile (`1.0` = `1.0.0`, `1.2.3-beta` < `1.2.3`);
  ein Wechsel zwischen Versionsnummer und Änderungsdatum gilt als „aktualisiert“ bzw. „neuer“.

## v1.16.0 — 2026-10-02

- **Veröffentlichen auf GitHub nur noch mit Git**, ohne GitHub CLI und ohne Anmeldeknopf: Git nutzt die Anmeldung im
  Windows-Anmeldeinformationsspeicher (Git Credential Manager), die für jedes Programm gilt. Fehlt sie, öffnet Git
  beim Hochladen selbst sein Anmeldefenster.
- Pakete liegen jetzt im Repository unter `pakete/<kunde>/MSTools_<Kunde>_<Werkzeug>.mstools`; Dateien und
  `pakete.json` gehen in einem Push. Die Links in `pakete.json` zeigen auf genau den Commit
  (`raw.githubusercontent.com/<repo>/<commit>/…`), dadurch nie ein veralteter Stand aus dem GitHub-Zwischenspeicher.
  Wurde `main` inzwischen geändert, setzt MSTools einmal neu auf (`pull --rebase`) und versucht es erneut.
- Export-Dialog: Statuszeile „Bereit: lädt über Git … hoch“; Einstellungen: „GitHub-Zugang prüfen“ (Klon und
  `git push --dry-run`, ändert nichts).

## v1.15.1 — 2026-10-02

- **Version wird automatisch erkannt** (Dialog „Eintrag bearbeiten“ / „Neuen Eintrag hinzufügen“): beim Öffnen eines
  Eintrags, bei „Neu erkennen“ und bei der Wahl des Skripts. Quelle ist eine Kommentarzeile im Skriptkopf vor der ersten
  `using`-Zeile, z. B. `// Version: 1.2.0` (auch `//  Version 1.2`, `// Version 1.2.3-beta`, `* Version: 1.0` im
  Blockkommentar). Fehlt sie, gilt die Produkt- bzw. Dateiversion der Werkzeug-DLL (gleicher Namensstamm wie das Skript,
  z. B. `MSGehrung_Start.cs` → `MSGehrung.dll`, sonst die erste DLL der zugehörigen Dateien; `0.2.8+a266…` → `0.2.8`).
  Der Hinweis unter dem Feld nennt die Quelle; das Feld bleibt editierbar. Nicht erkannt: Hinweis, die Kopfzeile zu
  ergänzen, die Version bleibt von Hand gepflegt.
- **Export und GitHub-Veröffentlichung** erkennen die Version je Werkzeug vorher frisch und schreiben sie in Paket,
  `pakete.json` und `tools.json`, damit der Versionsvergleich beim Import stimmt.

## v1.15.0 — 2026-10-02

- **Importieren → „Von GitHub …“**: zeigt die veröffentlichten Werkzeug-Pakete mit Version auf GitHub, installierter
  Version, Status (neu / neuer / gleich / unbekannt), Kunde und Datum; neue und neuere des eigenen Kunden sind
  vorausgewählt. Entwicklermodus: alle Kunden mit Filter, sonst nur die eigene Kundennummer. Der Import-Knopf hat
  dafür ein Menü „Aus Datei …“ / „Von GitHub …“.
- **Export-Dialog**: GitHub-Bereich zeigt die Anmeldung (grün mit Kontoname bzw. rot mit Knopf „Bei GitHub anmelden“);
  nach der Anmeldung wird der Status neu geprüft. Den Knopf gibt es nur im Entwicklermodus (Export-Dialog und
  Entwicklerbereich der Einstellungen).

## v1.14.1 — 2026-10-02

- **GitHub-Anmeldung direkt aus MSTools**: Ist der Rechner bei GitHub nicht angemeldet, fragt der Export-Dialog
  „Jetzt anmelden?“ und öffnet die offizielle Anmeldung (`gh auth login --web`, Einmal-Code gleich in der
  Zwischenablage, danach `gh auth setup-git`). Nach dem Schließen des Fensters veröffentlicht MSTools die schon
  exportierten Pakete automatisch. Zusätzlich Knopf „Bei GitHub anmelden“ im Entwicklerbereich der Einstellungen.
  Fehlt GitHub CLI, bietet MSTools die Download-Seite an.
- Anlass: Eine Anmeldung, die in einer Konsole der Claude-App gemacht wurde, liegt in deren virtualisierter
  AppData-Kopie und gilt für ein normal gestartetes HiCAD nicht.

## v1.14.0 — 2026-10-02

- **Hilfe-Symbol** rechts oben in der Seitenleiste neben dem Zahnrad, angeordnet wie in HiCAD: Zahnrad ▾ und
  blaues Fragezeichen ▾. Das Symbol öffnet die Bedienungsanleitung (`exe\Plugins\MSTools\MSTools-Anleitung.html`,
  wird mit ausgerollt und liegt im Release-ZIP), der Pfeil ein Menü mit „Auf Update prüfen“ und „Über MSTools“.
- Zahnrad ▾: Einstellungen, Konfigurationsordner öffnen, Protokollordner öffnen, Neu laden.

## v1.13.0 — 2026-10-02

- **Werkzeug-Pakete direkt aus dem Plugin auf GitHub veröffentlichen** (nur Entwicklermodus): im Export-Dialog
  „Zusätzlich auf GitHub veröffentlichen (Paket-Update)“, standardmäßig an, die Wahl wird gemerkt. Je Kunde ein
  Release `pakete-<kunde>`, je Werkzeug eine Datei `MSTools_<Kunde>_<Werkzeug>.mstools`. Die Namen sind ASCII-sicher
  (ä→ae, ß→ss, Leerzeichen→_), weil GitHub Umlaute in Release-Dateien sonst eigenmächtig ersetzt und der Link nicht
  mehr passt; ohne Datum, damit ein erneutes Hochladen die alte Fassung ersetzt. Danach `pakete.json` mit einem Eintrag
  je Kunde und Werkzeug (neue Felder `werkzeug`, `titel`, `version`). Nutzt GitHub CLI und Git des Rechners, das
  Plugin speichert keine Zugangsdaten.
- **Paket-Update prüfen** findet alle neueren Werkzeug-Pakete der Kundennummer und spielt sie mit einer gemeinsamen
  Vorschau ein (bisher nur das neueste eine Paket).

## v1.12.0 — 2026-10-01

- **153 neue Icons** für Stahl-, Metall- und Fassadenbau im MSTools-Stil (Bestand blau, Aktion rot, 16/32/256 px):
  Profile, Stahlbau, Verbindungen, Blech, Geländer, Treppen, Tore & Türen, Fassade, Bearbeitung,
  Bemaßung & Zeichnung, Analyse & Prüfung, Daten & Export, Allgemein. Erzeugt mit `icons-source\gen_icons_c.py`.
- **Icon-Katalog** `icons-katalog.json` (neben den Icons): Titel, Kategorie und Suchbegriffe für alle 226 Bibliotheks-Icons,
  auch die bisherigen.
- **Icon-Auswahl** beim Anlegen/Bearbeiten: nach Kategorien gruppiert, Suchfeld (Titel, Name, Stichworte; mehrere Wörter,
  „gelaender“ findet „Geländer“), Kategorie-Auswahl und Trefferzahl. Icons aus importierten Paketen erscheinen unter
  „Eigene Icons“, Werkzeugleisten-Symbole nicht mehr.

## v1.11.1 — 2026-10-01

- Einstellungen > Darstellung: Fährt die Maus über „Liste“, „Kompakt“ oder „Nur Icons“, zeigt ein Tooltip eine kleine
  Vorschau mit Gruppenkopf und drei echten Einträgen aus der Werkzeugliste in dieser Darstellung.

## v1.11.0 — 2026-10-01

- **Konfiguration im HiCAD-Stamm**: ohne `config-dir.txt` liegen Werkzeugliste, Logs und Exporte jetzt in
  `{HiCAD}\custom\MSTools` (wird angelegt). Eine vorhandene `%APPDATA%\MSTools\tools.json` (mit customers.json und
  Sicherung) wird beim ersten Start einmalig dorthin kopiert, der alte Ordner bleibt liegen. Ist der custom-Ordner
  nicht beschreibbar, bleibt es bei `%APPDATA%\MSTools`. Installationen mit `config-dir.txt` ändern sich nicht.
- **Einstellungen aufgeräumt**: Abschnitte als Karten; neuer Abschnitt **Pfade** mit Konfigurations- und Exportordner
  (Ordner wählen, „Standard“, „Öffnen“). Ein geänderter Konfigordner gilt ab dem nächsten HiCAD-Start; MSTools kopiert die
  Werkzeugliste dorthin und schreibt `config-dir.txt` (bzw. entfernt sie beim Standard). Standard-Exportordner:
  `{HiCAD}\custom\MSTools\Export`.
- Bereich „Werkzeuge“ (Ordner durchsuchen) entfernt.
- Empfänger für Lizenzanfragen ist vorbelegt.
- **Entwicklermodus nur mit Passwort**; Update-Adresse, „tools.json öffnen“ und „Entwickler-Standard laden“ stehen jetzt
  im Entwicklerbereich und erscheinen nur bei eingeschaltetem Modus.
- Das Einstellungsfenster hat einen eigenen Eintrag in der Taskleiste.
- `deploy\publish.ps1 -OhneLiveAusrollen` (bzw. `MSTOOLS_KEIN_LIVE=1` beim Bauen) lässt die lokalen HiCAD-Installationen
  unverändert, um das Update über die MSTools-Meldung zu testen.

## v1.10.0 — 2026-10-01

- **Update-Prüfung beim HiCAD-Start**: MSTools fragt im Hintergrund die `version.json` auf GitHub ab und meldet sich
  nur, wenn es eine neuere Version gibt (offline oder ohne Antwort: nur ein Eintrag im Protokoll).
- **Herunterladen und übernehmen** direkt aus der Meldung (und aus Einstellungen > Auf Update prüfen): das Release-ZIP
  wird nach `%TEMP%\MSTools-Update\<Version>` geladen, geprüft (MSTools.dll mit passender Version) und übernommen,
  sobald HiCAD beendet wird — die DLL ist gesperrt, solange HiCAD läuft. Ziel ist der Plugins-Ordner der laufenden
  HiCAD-Installation, die alte DLL wird unter `…\vorher` gesichert, Protokoll `update.log`. Ohne Schreibrecht auf
  den Plugins-Ordner fragt Windows nach Administratorrechten. Werkzeugliste und Einstellungen bleiben unberührt.
- Weitere Knöpfe: „Später“, „Version überspringen“ (gemerkt in `update-uebersprungen.txt` im Konfigordner) und
  „Beim Start von HiCAD auf neue Versionen prüfen“ (auch in den Einstellungen; `settings.updateCheckOff`).
- `version.json` nennt jetzt zusätzlich die ZIP-Adresse (`"zip"`); `deploy\publish.ps1` legt erst das Release an
  und schreibt danach die `version.json`.

## v1.9.1 — 2026-10-01

- Seitenleiste: Name und Homepage-Link aus der Statuszeile entfernt, dort stehen nur noch HiCAD- und MSTools-Version.

## v1.9.0 — 2026-10-01

- **Export: je Werkzeug eine eigene Paketdatei** mit dem Werkzeugnamen im Dateinamen:
  `MSTools_<Werkzeug>_<Kunde|intern>_<JJJJMMTT>.mstools` (Leerzeichen und ungültige Zeichen werden zu `_`, Umlaute
  bleiben, höchstens 60 Zeichen; gleiche Titel bekommen die Id angehängt). Der Dialog nennt Anzahl und Beispielnamen.
- **Import: Mehrfachauswahl** (Strg/Umschalt). Eine Vorschau über alle gewählten Pakete, danach wird eines nach dem
  anderen eingespielt; nicht lesbare Pakete werden übersprungen und genannt.
- **Standard-Exportordner** (`settings.exportFolder`): Startordner für Export und Import, wird nach jedem Export auf den
  zuletzt verwendeten Ordner gesetzt.

## v1.8.2 — 2026-10-01

- Einstellungen: „Per E-Mail senden“ wurde rechts abgeschnitten (Kundenbefund). Die Seriennummer-Knöpfe brechen jetzt
  um, das Fenster ist breiter (540 px) und in der Größe veränderbar, Abbrechen/Übernehmen stehen fest in einer
  Fußleiste außerhalb des Bildlaufs; das Fenster ist höchstens so hoch wie der Bildschirm.

## v1.8.1 — 2026-09-30

- **Werkzeuge verschwinden nicht mehr, wenn die tools.json fehlt**: MSTools holt sie aus der Sicherung
  `tools.json.letzter-stand` (bei jedem Speichern mit Einträgen erneuert) oder der neuesten `tools.json.*`-Sicherung
  mit Einträgen zurück. Eine leere Datei wird nur noch bei einer frischen Installation angelegt; ein leeres
  Speichern bei fehlender Datei holt vorher die Sicherung. Anlass: ein fremdes Werkzeug hatte die tools.json
  von HiCAD 2027 umbenannt, MSTools legte eine leere an, alle 26 Werkzeuge waren weg.

## v1.8.0 — 2026-09-30

- **Toolbox und alle Dialoge im HiCAD-Stil** (Einstellungen, Export, Import, Neuer Eintrag, Ordner durchsuchen,
  Nutzungsbedingungen): Kopf- und Fußleiste mit Ribbon-Verlauf statt weißer Blöcke, Titel kleiner (HiCAD zeigt
  ihn im Fensterkopf), Abschnitte mit schmalem Marinebalken, Listen und Eingabefelder eckig mit feinem
  graublauem Rahmen.
- Knöpfe wie in HiCAD-Dialogen: Verlauf, Standardknopf mit blauem Rahmen und fetter Schrift, Hover im
  HiCAD-Orange. Werkzeugknöpfe eckig, erst beim Überfahren sichtbar.
- Toolbox: Gruppenköpfe wie in der Seitenleiste, Kacheln wie große Ribbon-Knöpfe, unten Statuszeile mit
  Farbmarke statt farbigem Block, 16-px-Symbole in der Werkzeugleiste.
- Rauchtest `deploy\ui_smoke_fenster.ps1` für Toolbox, Einstellungen und Nutzungsbedingungen (speichert nichts).

## v1.7.0 — 2026-09-30

- **Seitenleiste im HiCAD-Layout**, nachgebaut nach den Panes 3D-Teilestruktur und Feature von HiCAD 2027:
  Werkzeugleiste mit hellem Verlauf und 16-px-Symbolen, Trenner zwischen den Knopfgruppen, Zahnrad rechts
  außen; Hover im HiCAD-Orange des aktiven Ribbon-Reiters. Der doppelte Titel „MSTools“ im Inhalt entfällt
  (HiCAD zeigt ihn im Pane-Kopf, er wurde dort abgeschnitten).
- Gruppenköpfe wie HiCAD-Spaltenköpfe (Verlauf, Rahmen, fette Schrift, Anzahl in Klammern), Befehle als
  flache Listenzeilen mit Trennlinie und hellblauem Hover wie im Modellbaum statt einzelner Karten.
- „Toolbox öffnen“ als Ribbon-artiger Knopf, darunter eine Statuszeile wie unten im HiCAD-Fenster
  (Farbmarke + Text) statt des großen blauen Blocks.
- Werkzeugsymbole neu, pixelgenau auf dem 16-px-Raster (`icons-source\make_toolbar_icons.py`):
  Modellbaum-Zeilen mit rotem Pfeil (auf-/zuklappen), Ablage mit Pfeil (Import/Export), Neu laden,
  graues Zahnrad und Lupe wie in HiCAD.

## v1.6.0 — 2026-09-23

- **Kein „verschwundenes“ Skript mehr durch virtualisiertes %APPDATA%**: wird HiCAD aus einer App wie der
  Claude-Desktop-App gestartet, sieht es %APPDATA% als MSIX-Überlagerung und las eine veraltete Kopie der
  tools.json (Befund: Tankstellenüberdachung fehlte in HiCAD 2027, die echte Datei hatte sie). MSTools prüft
  jetzt über den echten Pfad hinter dem Dateihandle, ob die Datei aus `…\Packages\…\LocalCache` kommt, und
  liest und schreibt dann die echte Datei über `\\localhost\C$\…`. Das Log nennt Konfigordner und Umweg.
- **Befehle per Ziehen verschieben**, auch in eine andere Gruppe: Kachel ziehen, eine blaue Linie zeigt die
  Einfügestelle; auf einem Gruppenkopf abgelegt landet sie am Ende der Gruppe. Wird sofort gespeichert.
- **Gruppenköpfe klarer**: Band in Hellblaugrau mit Marinebalken links, fette Schrift, Anzahl als Kästchen.
- **HiCAD-nähere Optik**: eckige Kanten (2 px statt 6–16 px), hellgrauer Grund, Hover hellblau wie in HiCAD,
  Icon-Kasten weiß mit Rahmen.
- **App-Icons im HiCAD-Stil**: kräftigere Farben (Bestand blau, Aktion rot), eckige Linienverbindungen,
  bei 32 und 16 px dickere, deckende Linien. Die SVG-Quellen bleiben unverändert, der Build gleicht an
  (`MSTOOLS_ICON_ROH=1` baut die alte Optik zum Vergleich).
- Rauchtest `deploy\ui_smoke_pane.ps1`: baut die Seitenleiste ohne HiCAD auf und fotografiert sie.

## v1.5.4 — 2026-09-13

- Laden der tools.json mit Diagnose und Auffangnetz: liefert der Serializer 0 Gruppen, obwohl die Datei
  Einträge nennt, schreibt MSTools eine WARN-Zeile mit Dateigröße, Prüfsumme, Assembly-Ort, CLR und
  Kultur ins Log und liest die Datei ein zweites Mal über einen Text-Reader. Anlass: HiCAD 2027 zeigte
  „0 Gruppen“ aus einer Datei mit 22 Einträgen, die außerhalb von HiCAD einwandfrei gelesen wird.

## v1.5.3 — 2026-09-10

- Schutz gegen fremde Schreiber der tools.json: Fehlt die Datei beim Start (wird gerade von einem anderen
  Werkzeug neu geschrieben), wartet MSTools bis 1,5 s, bevor es eine leere Konfiguration anlegt. Und eine
  leere Konfiguration im Speicher überschreibt nie eine Datei, die Einträge hat; es werden dann nur die
  Einstellungen übernommen. Anlass: HiCAD 2027 zeigte 0 Gruppen, während eine zweite Sitzung die Datei
  im Sekundentakt neu schrieb.

## v1.5.2 — 2026-09-10

- Einstellungen → Konfiguration: zeigt den vollen Pfad der tools.json (Gruppen, Einträge, Skriptpfade,
  zugehörige Dateien), dazu „Ordner öffnen“, „Datei öffnen“, „Pfad kopieren“ sowie Icon- und Log-Ordner.
  Bei Umlenkung über config-dir.txt steht die umlenkende Datei dabei.

## v1.5.1 — 2026-09-08

- Einstellungen → HiCAD-Lizenz: „Kopieren“ und „Per E-Mail senden“ neben der Seriennummer. Die Mail enthält
  Seriennummer, HiCAD- und MSTools-Version, Kundennummer und Rechnername; Empfänger einstellbar
  (`settings.licenseEmail`). Gegenstück im Tools Manager 2.29.1: Feld „HiCAD-Seriennummer“ je Kunde,
  wandert beim Kundenpaket ins Manifest.

## v1.5.0 — 2026-09-08

### Update-Prüfung über GitHub und HiCAD-Lizenznummer
Muster aus „Teileattribute Masken“ (Gehirn: `30-wissen/hicad/plugin-update-und-seriennummer.md`).

- **Einstellungen → Update → „Auf Update prüfen“**: liest `version.json` aus dem öffentlichen Repo
  `sabitzerm-isd/mstools-releases` (Cache-Umgehung), vergleicht mit der laufenden Version, zeigt
  „Neue Version x verfügbar“ mit „Download öffnen“. Nur auf Knopfdruck, kein Automatik-Check.
- **„Paket-Update prüfen“**: liest `pakete.json` aus demselben Repo und sucht das neueste Paket für
  die Kundennummer des zuletzt importierten Pakets (ohne Kunde: „intern“). „Paket herunterladen und
  importieren“ lädt es in den Temp-Ordner und startet den normalen Import mit Vorschau.
- **Update-Adresse** in den Einstellungen überschreibbar (`settings.updateUrl`), leer = Standard.
- **Seriennummer anzeigen**: liest die Seriennummer der HiCAD-Lizenz über
  `ISD.Licensing.FeatureLicense.GetLicSerial` (Reflection, keine Referenz). Das ist die Nummer, die
  später die Lizenz an die Installation bindet; Abschnitt 4.8 der Spezifikation ist damit hinfällig.
- Nach jedem Import merkt sich MSTools Kundennummer und Erstellzeitpunkt des Pakets
  (`settings.customerNumber`, `settings.lastPackageCreated`).
- Export ohne Kunden möglich („intern“).
- `deploy\publish.ps1`: Release-ZIP (exe\Plugins\MSTools.dll + Icons), `version.json`, GitHub-Release
  `vX.Y.Z` in `mstools-releases`, Code-Push nach `sabitzerm-isd/mstools` (privat).

### Tests
80 Fälle (neu: Versionsvergleich, Paket-Feed, Export ohne Kunde).

### Build
- AssemblyVersion 1.5.0.0

## v1.4.0 — 2026-09-08

### Tool-Pakete: Export je Kunde, Import mit Sicherung (ohne Lizenz)
Spezifikation `docs/superpowers/specs/2026-09-08-mstools-pakete-und-lizenz-design.md`, Paket 1.
Die Lizenz (Paket 2) ist entworfen, aber bewusst noch nicht gebaut; Paketformat und
Konfiguration lassen den Platz dafür frei (`license.json` wird beim Lesen ignoriert).

- **Export** (Knopf in der Seitenleiste, nur im Entwicklermodus): Kunde wählen oder neu anlegen
  (`%APPDATA%\MSTools\customers.json`), Tools ankreuzen, Zielordner. Ergebnis
  `MSTools_<Kundennummer>_<Datum>.mstools` (ZIP): `manifest.json`, `files\…` relativ zu
  `{HiCAD}`, `icons\…`. Fehlt eine Datei, bricht der Export **vor** dem Schreiben mit Liste ab.
  Von mehreren Tools genannte Dateien liegen einmal im Paket (`shared`).
- **Import** (Knopf immer sichtbar): Vorschau je Tool mit „neu / aktualisiert / unverändert“
  (Vergleich über `version`) und Zahl der zu ersetzenden Dateien. Bestehende Dateien werden
  vorher als `<name>.<yyyyMMdd-HHmmss>.bak` daneben gesichert; fremde Dateien im Zielordner
  bleiben. Gemeinsame Dateien werden nur ersetzt, wenn die Paketdatei neuer ist. Bricht ein
  Kopiervorgang ab, bleibt die tools.json unberührt und die Meldung nennt das bereits Ersetzte.
- **Zugehörige Dateien je Eintrag** (`files` in tools.json): im Anlege-/Bearbeiten-Dialog
  automatisch erkannt (Ordner aus `Path.Combine(…,"custom","KI","<Ordner>")` und Pfad-Literalen,
  DLL-Namen aus Textliteralen samt ihren Referenzen aus den DLL-Metadaten, blanke Ordnernamen),
  von Hand ergänz- und streichbar. Sammelordner mit fremden Skripten (`custom\KI`, `Kunden`)
  werden nie als Ganzes vorgeschlagen. HiCAD-API-DLLs werden daran erkannt, dass sie in
  `exe` oder `exe\API` liegen.
- **Einmalige Migration** beim ersten Laden einer tools.json mit `schemaVersion` 1: leere
  Dateilisten werden über die Erkennung gefüllt (Log nennt die Einträge). Bitte im
  Bearbeiten-Dialog prüfen.
- **Ordner durchsuchen** (Einstellungen): listet alle `.cs` unter `custom\KI`, die in keinem
  Eintrag stehen; gewählte laufen nacheinander durch den Anlege-Dialog. `logs`, `assets`,
  `konfig`, `Test`, `.alt`, `.bak` sind ausgeblendet, zuschaltbar.
- **Version je Tool** (`version`): freies Feld im Dialog, steuert den Import-Vergleich.
- **Entwicklermodus** (`settings.developerMode`, Häkchen in den Einstellungen): zeigt Export und
  „Entwickler-Standard laden“. Beim Kunden aus.
- **Leerer Start**: fehlt die tools.json, startet MSTools ohne Einträge und zeigt einen Hinweis
  mit Import-Knopf. Die Entwickler-Einträge kommen nur noch über den Knopf in den Einstellungen.
- **Konfigordner umlenken**: `exe\Plugins\MSTools\config-dir.txt` (erste Zeile = Ordner,
  Umgebungsvariablen erlaubt). Vorlage `deploy\config-dir.txt.beispiel`. Damit lässt sich
  HiCAD 2027 als „leerer Kundenrechner“ betreiben, während 2026 die Entwicklerkonfiguration behält.

### Testfeld (Abnahme, Spezifikation 4.12)
1. In `C:\HiCAD\HiCAD_3200\exe\Plugins\MSTools\` die Datei `config-dir.txt` mit Inhalt
   `%APPDATA%\MSTools-Test` anlegen. 3200 starten: leere Seitenleiste, Import-Knopf.
2. In 3102 (Entwicklermodus ist gesetzt): Export, Testkunde 9999, ein Tool; zweites Paket mit fünf Tools.
3. In 3200 beide Pakete importieren, Tools starten. Zweiter Import: „unverändert“, `.bak` daneben.
4. Aufräumen: `config-dir.txt` löschen, `%APPDATA%\MSTools-Test` löschen.

### Tests
`tests\MSTools.Tests`: 76 Fälle (neu: Paket-Rundlauf, Installer mit Sicherung, Dateierkennung mit
echter DLL-Abhängigkeit, Ordnersuche, Kundenliste, ConfigEditor, Schema-Migration).
`deploy\ui_smoke_dialogs.ps1` baut Export-, Import-, Anlege- und Ordnersuche-Dialog ohne HiCAD auf.

### Bekannt / offen
- Das HiCAD-Menü wird erst beim nächsten HiCAD-Start neu aufgebaut; Seitenleiste und Toolbox
  sofort.
- Voest-Türkonfigurator hat kein Icon (`voesttuer`), war schon vor v1.2.0 so.
- Lizenz (Paket 2): `licensed`, `signing.key`, `licenses.json`, Signatur, Zustände, HiCAD-Lizenznummer.

### Build
- AssemblyVersion 1.4.0.0

## v1.3.0 — 2026-09-08

### Umbenennung: „HiCAD-HELP“ verschwindet aus allen Datei- und Ordnernamen

| Bis v1.2.0 | Ab v1.3.0 |
|---|---|
| `HiCAD-HELP.com.Tools.dll` / `.pdb` | `MSTools.dll` / `.pdb` |
| `HiCAD-HELP.com.Tools.sln`, `src\HiCAD-HELP.com.Tools.csproj` | `MSTools.sln`, `src\MSTools.csproj` |
| Namespace `HiCadHelp.Tools` | `MSTools` |
| `%APPDATA%\HiCAD-HELP-Tools\` | `%APPDATA%\MSTools\` |
| `exe\Plugins\HiCAD-HELP-Tools\icons` | `exe\Plugins\MSTools\icons` |
| `HiCAD-HELP.com.Tools_accepted.txt` | `MSTools_accepted.txt` |
| `tests\HiCadHelp.Tools.Tests` | `tests\MSTools.Tests` |

Die Fußzeile der Seitenleiste zeigt weiterhin die Website hicad-help.com.

**Migration beim ersten Start:** Fehlt `%APPDATA%\MSTools\tools.json` und existiert
`%APPDATA%\HiCAD-HELP-Tools\tools.json`, werden `tools.json` und `logs\` kopiert und
`settings.iconRoot` auf `{HiCAD}\exe\Plugins\MSTools\icons` umgeschrieben. Der alte Ordner
bleibt liegen. Die Nutzungsbedingungen erscheinen einmal neu, weil die Marker-Datei neben
der DLL neu heißt.

**Post-Build** entfernt in 3102, 3200 und im Toolbar-Ordner die alten Dateien
(`HiCAD-HELP.com.Tools.*`, Ordner `HiCAD-HELP-Tools`), sonst lädt HiCAD zwei Plugins.
Läuft HiCAD während des Builds, wird diese Installation übersprungen und beim nächsten
Build nachgeholt.

### Logo
Neues Plugin-Logo „Kachelraster C2“: drei Kacheln in blauer Kontur mit hellblauer Füllung,
eine rote Vollkachel mit Start-Dreieck. Gleicher Stil wie die Werkzeug-Icons (Stil B).
Quelle `icons-source\plugin-icon.svg`, Build wie bisher über `build_icons.py`.

### Tests
43 Fälle (neu: Migration des Konfigordners, `iconRoot`-Umschreibung, Pfadkonstanten).

### Build
- AssemblyVersion 1.3.0.0

## v1.2.0 — 2026-09-03

### Ein Plugin für HiCAD 2026 und HiCAD 2027
Dieselbe DLL und dieselbe `tools.json` laufen jetzt in `C:\HiCAD\HiCAD_3102` (31.2) und
`C:\HiCAD\HiCAD_3200` (32.0). Die API beider Versionen ist .NET Framework 4.8, eine
Neukompilierung war nicht nötig.

- **Platzhalter `{HiCAD}`** in `tools.json` steht für den Stammordner des HiCAD, in dem das
  Plugin gerade läuft. `scriptPath` und `settings.iconRoot` werden beim ersten Laden automatisch
  von `C:\HiCAD\HiCAD_3102\…` auf `{HiCAD}\…` umgeschrieben und sofort zurückgespeichert.
  Pfade außerhalb des HiCAD-Ordners bleiben absolut. Neue Einträge aus dem Hinzufügen-Dialog
  werden beim Speichern automatisch tokenisiert; der Dialog zeigt darunter, welche Datei im
  laufenden HiCAD startet.
- **HiCAD-Stamm** wird aus dem DLL-Ordner (`<Stamm>\exe\Plugins`) ermittelt, Rückfall ist der
  Pfad der laufenden hicad.exe. Die Registry (`HKLM\…\HiCAD\3\HomeDir`) wird **nicht** mehr
  verwendet, weil sie bei zwei Installationen nur eine kennt (`Common\HicadHome`, `Common\PathTokens`).
- Alle Pfadverbraucher (Skriptstart, Icons, Menü, Kacheln, „Im Explorer zeigen", Pfad kopieren)
  gehen über `PathTokens.Resolve`. Im Code steht `HiCAD_3102` nur noch als letzter Rückfall.
- **Fußzeile** in Seitenleiste und Toolbox zeigt „HiCAD 2027 (32.0) · MSTools 1.2.0".
- **Deploy** (`deploy\post_build_copy.ps1`) spiegelt DLL und Icons nach 3102, 3200 und in den
  Toolbar-Ordner und entsperrt die Dateien (`Unblock-File`). Ein nicht vorhandener Stamm wird
  übersprungen. Das Plugin lädt über die automatische Erkennung aus `exe\Plugins`; ein Eintrag
  in `Plugins.config` ist **nicht** nötig (in 3102 gibt es auch keinen).

### Skripte versionsneutral, Kopie nach 3200
`deploy\sync_custom_to_3200.ps1` spiegelt `custom\KI`, `custom\Attributübertragung` und
`Custom\MSGlasgelaender` von 3102 nach 3200 (ohne `logs`, entsperrt DLLs). Vorher wurden fünf
Skripte in 3102 so geändert, dass dieselbe Datei in beiden Versionen läuft
(Sicherungskopien `*.vor-v1.2.0.bak` liegen daneben):

| Skript | Änderung |
|---|---|
| `Wandhandlauf.cs` | `VariantenFeature.HiCadStamm()` liest zuerst den Prozesspfad, Registry nur noch als Rückfall; `Ablage` wird aus dem Stamm gebildet |
| `Gittertuere Konfigurator.cs` | wie Wandhandlauf |
| `Kunden\Schweissnaht3D.cs` | `VariantenFeature.HiCadStamm()` wie oben |
| `Passteil.cs` | neue Stamm-Funktion, `Ablage` aus dem Stamm |
| `Schiebetor Konfigurator.cs` | stamm-basierter Kandidat vor jedem festen 3102-Pfad (Assets, Konfig, Seite, Skriptdatei) |

`HicVersion="3102.2-440"` im Varianten-XML (Schweißnaht, Gittertüre, Schiebetor, Wandhandlauf)
ist **unverändert** und wird in HiCAD 2027 getestet (siehe Abnahme).

Neue Prüfwerkzeuge in `deploy\`:
- `compile_check.ps1` übersetzt jedes Skript mit csc.exe (C# 5) gegen die API einer HiCAD-Version.
  Ergebnis 2026-09-03: 20/20 gegen 3102, die fünf geänderten auch gegen 3200.
- `check_tools.ps1` prüft jeden `tools.json`-Eintrag gegen 3102 und 3200 (Skript, DLL-Kopfzeilen,
  Icon, offene Literale, Dubletten). Ergebnis: 21 Einträge, 0 Probleme. „Offene Literale" ist eine
  Heuristik: Zeilen mit `return`, `Add(`, `kandidaten` und `HicVersion` gelten als Rückfall.
- `ui_smoke.ps1` lädt die DLL außerhalb von HiCAD, baut Seitenleiste und Toolbox auf, prüft
  Filter und Pfade und rendert Bildschirmfotos.

### Icons Stil B und Vektorsymbole
- Alle 77 generierten Icons schlanker: Kontur 3,0 statt 4,5 px, Innenkanten 1,6 statt 2,4 px,
  hellere Flächentöne, kräftige Handstriche (Pfeile, Naht, Lupe) um 25 % reduziert. Nur
  Konstanten in `icons-source\stila.py`, Motive unverändert.
- Neu: `toolbar-reload`, `toolbar-settings`, `toolbar-add`, `toolbar-search` ersetzen die
  Textzeichen ↻ ⚙ ＋ in den Kopfzeilen. Neu gezeichnet: `glasgelaender` (lag bisher nur als
  PNG im 3102-Ordner, ohne Quelle). Ergebnis: 78 SVG, 234 PNG.
- ▼/▶ der Gruppenköpfe und ⚠ der Kacheln sind jetzt Vektorpfade (`GroupChevron`, `WarnMark` in
  `ModernStyles.xaml`), unabhängig von der Schriftart.
- Gruppenköpfe mit dünnem Farbstrich statt Farbblock, helle Zähler-Pille, Kachelrundung 6 px.

### Suchfeld
Oben in Seitenleiste und Toolbox. Filtert live über Titel und Beschreibung (Teilwort, Groß/Klein
egal). Gruppen ohne Treffer werden ausgeblendet, Gruppen mit Treffern angezeigt, ohne den
gespeicherten Klappzustand zu verändern. Esc oder das X leeren das Feld. Der Filter wird nicht
gespeichert.

### Tests
Neues Projekt `tests\HiCadHelp.Tools.Tests` (xunit, net48): 35 Fälle für `HicadHome`,
`PathTokens`, `ConfigLoader.MigratePaths` und `TileFilter`. Aufruf: `dotnet test tests\HiCadHelp.Tools.Tests`.

### Bekannt / offen
- Feldmann-Katalog des Glasgeländers ist in 3200 nicht eingebunden; der Eintrag startet dort und
  meldet den fehlenden Katalog (Katalogpflege in HiCAD).
- `HicVersion 3102.2-440` in vier Skripten ungetestet unter 3200.
- Dubletten in `tools.json` (`gartentor-konfigurator-2`, `wandhandlauf-2`, TEST/`gittertuer`) zeigen
  auf dieselben Dateien wie andere Einträge; Anwenderdaten, nicht entfernt.
- Die sieben Hilfs-DLLs neben den Skripten sind gegen die 3102-API gebaut und nur kopiert.

### Abnahme HiCAD 2027 (offen, 2026-09-04)

Vorab prüfen: Plugin erscheint in 3200 **ohne** Eintrag in `Plugins.config` (Auto-Erkennung wie in
3102). Erscheint es nicht, den Block aus `deploy\Plugins.config-snippet.xml` eintragen und neu starten.
Schiebetor: `custom\KI\Schiebetor\konfig` existiert in keiner Installation, deshalb arbeitet das
Skript in 3102 **und** 3200 mit dem Konfig-Ordner des Entwicklungsprojekts (bewusst nicht geändert).

| Eintrag | Ergebnis in 3200 |
|---|---|
| Formrohrende schließen | |
| Schweißnaht | |
| Gittertüre bauen | |
| Gartentor bauen | |
| Schiebetor | |
| Anschnitte gerade | |
| Wandhandlauf | |
| Passteil | |
| Glasgeländer | erwartet: Hinweis fehlender Feldmann-Katalog |
| Bohrungsanalyse | |
| Glas als DXF | |
| Stückliste | |
| Attributübertragung | |
| Wilplinger Schlaufengeländer | |
| Wilplinger Schlaufengeländer — Bemaßung | |
| WILP-Geländer Bogen | |
| Wiplinger Kombi | |
| WILP-Blechgröße ermitteln | |

### Build
- AssemblyVersion 1.2.0.0

## v1.1.0 — 2026-08-04

### Plugin heißt jetzt MSTools
„ISD" taucht nirgends mehr auf — weder in der Oberfläche noch in den DLL-Eigenschaften.
Umbenannt wurde nur die sichtbare Ebene; DLL-Name, Config-Ordner (`%APPDATA%\HiCAD-HELP-Tools`)
und Icon-Ordner bleiben unverändert, damit bestehende `tools.json` weiterlaufen.

- `Plugin.Name` / `Description`, Pane-Header, HiCAD-Menü, Toolbox-, Einstellungs- und
  Nutzungsbedingungen-Dialog → „MSTools"
- `AssemblyTitle` / `AssemblyDescription` / `AssemblyProduct` → „MSTools",
  `AssemblyCompany` → „Michael Sabitzer"
- Der historische Abschnitt weiter unten zur damaligen Umbenennung bleibt als Historie stehen

### App-Logo: fertig, aber gesperrt bis Mitte November 2026
Das neue Zeichen ist gebaut, wird aber **nicht ausgeliefert**. Es beruht auf dem neuen
HiCAD-Würfel, und der wird erst Mitte November 2026 öffentlich. Aktiv bleibt bis dahin das
bisherige blaue „H" mit Schraubenschlüssel.

Die Quelle liegt geparkt in `icons-source/_ab-november/plugin-icon.svg`. Dieser Unterordner
wird von `build_icons.py` nicht erfasst — das Skript sammelt `*.svg` nur direkt in
`icons-source/`, nicht rekursiv. Zum Umstellen genügt es, die Datei eine Ebene höher zu
kopieren und neu zu bauen; Anleitung in `icons-source/_ab-november/LIESMICH.md`.

Ableitung des neuen HiCAD-Würfels mit Rot-Weiß-Rot in der unteren linken Kachel:

- Rein geometrisches SVG, keine Rasteranteile — skaliert verlustfrei in jede Größe
- Maße am Original gemessen: Außenradius 125 auf 256er Fläche, Loch 0,512 × R, keine Konturen
- Der Ring besteht aus sechs Parallelogrammen; die Teilung je Würfelfläche verläuft
  **nicht radial**, sondern parallel zur Flächenkante — sonst ist der senkrechte Balken zu
  kurz und die Flagge läuft in ihn hinein
- Verläufe je Teilfläche über ein lineares Modell aus allen Pixeln des Originals gefittet;
  mittlere Abweichung zum Original 20,6 statt 32,9 bei einer Näherung aus Stichproben
- Quelle zusätzlich im 2. Gehirn abgelegt (`30-wissen/allgemein/mstools-logo.*`) zur
  Wiederverwendung in weiteren Werkzeugen

### Alle 72 Icons auf einen Stil gebracht
Der bisherige Satz war handgezeichnet und deshalb uneinheitlich: überall gleich dicke
Outlines, Einzelton-Füllungen ohne Tiefe, gemischte Perspektiven. Jedes Icon ist neu.

- **Erzeugt statt gezeichnet:** `icons-source/stila.py` enthält die Grundformen (Iso-Körper,
  Blech, Bohrung, Pfeil, Lupe, Maßlinie), `gen_icons_a.py` und `gen_icons_b.py` setzen die
  Icons daraus zusammen. Achsenlage, Flächentöne und Strichstärken sind dadurch bei allen
  identisch — genau das war von Hand nicht zu halten. Der Lauf ist reproduzierbar.
- **Drei Flächentöne je Körper** statt einer Füllung, Silhouette 4,5 px gegen Innenkanten
  2,4 px bei Deckkraft 0,45, Hintergrund transparent statt hellgrauer Kasten
- Projektweit dieselbe Isometrie: Breite (58, 33), Höhe (0, −96), Tiefe (74, −42)
- **Fünf fehlende Icons neu gezeichnet:** `gittertuere` (hatte vorher gar keines),
  `gartentor`, `wandhandlauf`, `passteil`, `attributuebertragung`
- **Zwei zusätzliche:** `schiebetor` und `stueckliste`. Diese beiden Einträge trugen bisher
  Behelfs-Icons (`generic-arrow-right` und `cad-pattern`) und lassen sich im Bearbeiten-Dialog
  umstellen — die `tools.json` wurde bewusst **nicht** angetastet.

### Vier verwaiste Icons ins Repo geholt
`attributuebertragung`, `gartentor`, `passteil` und `wandhandlauf` lagen ausschließlich im
HiCAD-Ordner und fehlten in Repo und Verteilordner — eine Neuinstallation hätte diese vier
Werkzeuge ohne Icon zurückgelassen. Die PNGs liegen jetzt in `deploy/icons/`, die Vorlagen
für den späteren Neuzeichnung in `icons-source/_vorlagen-fehlende/`.

**Offen:** `gittertuere` hat nach wie vor **kein** Icon — weder als SVG noch als PNG,
nirgends. Der Eintrag „Gittertüre bauen" läuft derzeit ohne Symbol.

## v1.0.18 — 2026-07-03

### Bugfix: Einträge mit fehlender Script-Datei waren nicht mehr bearbeitbar
Toolbox-Tiles waren bei fehlender Script-Datei per `IsEnabled` komplett deaktiviert — auf einem deaktivierten WPF-Button öffnet sich aber **kein Kontextmenü**, dadurch waren „Bearbeiten…"/„Löschen…" unerreichbar (Eintrag saß fest, z.B. „Wilplinger Schlaufeng. Bogen — Phase 1 Zylinder").

- Tiles (Pane + Toolbox) bleiben jetzt immer klickbar; fehlende Scripts werden **gedimmt** dargestellt (Opacity) plus ⚠-Badge
- Der Start wird im ViewModel abgefangen: Klick auf fehlendes Script → rote Status-Meldung statt Compiler-Fehler
- Kontextmenü: „Script-Datei öffnen"/„Im Explorer zeigen" sind bei fehlender Datei deaktiviert, Bearbeiten/Löschen/Pfad-kopieren immer verfügbar
- Der festsitzende Phase-1-Eintrag wurde aus `tools.json` und aus den Defaults (`DefaultConfigBuilder`) entfernt

### Tooltips: Name + Beschreibung
Neuer gemeinsamer Tooltip (`TileToolTip` in `ModernStyles.xaml`) für Pane- und Toolbox-Tiles:
- **Name** (fett, blau) + Beschreibung (grau) + roter Hinweis „⚠ Script-Datei nicht gefunden: …" bei fehlender Datei
- Menü-Tooltips zeigen ebenfalls Titel + Beschreibung (+ Fehlt-Hinweis, auch auf deaktivierten Items)

### Darstellungsmodi für die Seitenleiste (Einstellungen)
Neuer ⚙-Button im Pane-Header öffnet den Einstellungs-Dialog (`Ui/Settings/SettingsDialog`). Drei Modi, persistiert als `settings.paneDisplayMode` in `tools.json`:
- **Liste** (Standard) — Icon-Box + Name, wie bisher
- **Kompakt** — schmale Zeilen mit 18-px-Icons
- **Nur Icons** — Icon-Raster ohne Text; Name + Beschreibung erscheinen im Tooltip

### Neue Icons im HiCAD-Stil (blau=Bestand / rot=Aktion)
Vier neue SVGs ersetzen generische Platzhalter:
- `glas-als-dxf` (Glasscheibe → DXF-Dokument) statt `cad-chamfer`
- `wilp-gelaender-bogen` (Schlaufen auf Bogen-Blech) statt `ki-aktiv`
- `wilplinger-kombi` (Schlaufen auf gerade+Bogen-Blech) statt `cad-extrude`
- `wilp-blechgroesse` (Blech + Maßpfeile + Lupe) statt `cad-dimension`
- „Schweißnaht" nutzt jetzt das vorhandene `cad-weld` statt `generic-wrench`

### Icon-Auswahl im Hinzufügen/Bearbeiten-Dialog erweitert
21 zusätzliche Icons im HiCAD-Stil (blau=Bestand / rot=Aktion), damit die Symbol-Auswahl
für eigene Einträge deutlich größer ist. Der Picker liest automatisch alle `*-256.png` aus dem
icons-Ordner — kein Code, keine Registrierung; neue Icons erscheinen beim nächsten Öffnen des Dialogs.

- Verbindungen: `cad-bolt`, `cad-nut`, `cad-thread`, `cad-countersink`
- Stahlbau/Blech: `cad-notch` (Ausklinkung), `cad-miter` (Gehrung), `cad-unfold` (Abwicklung), `cad-bend` (Kantung)
- Zeichnung/Bemaßung: `cad-bom` (Stückliste), `cad-posnr` (Positionsnummer), `cad-angle-dim` (Winkel), `cad-measure` (Abstand)
- Analyse: `cad-collision` (Kollision), `cad-pointcloud` (Punktwolke)
- Export: `export-step`, `export-pdf`
- Allgemein: `cad-copy`, `cad-delete`, `generic-filter`, `generic-sync`
- Hinweis: `<text>` wird vom Skia-Renderer verschluckt (Font nicht garantiert) — Beschriftungen daher
  rein grafisch gelöst (z.B. Würfel = STEP vs. Zeilen = PDF, stilisierte „1" im Positions-Ballon).

### Plugin-Logo zentral (Marketing-Icon vorbereitet)
Das Plugin-Logo wird jetzt an allen Stellen aus `<iconRoot>\plugin-icon-{16,32,256}.png` geladen: Pane-Header, „Toolbox öffnen"-Button, Toolbox-Header + Toolbox-Fenster-Icon. Sobald das finale Marketing-Icon kommt: nur `icons-source/plugin-icon.svg` ersetzen + `build_icons.py` laufen lassen (oder die drei PNGs direkt tauschen) — kein Code-Änderung nötig, ↻ Reload genügt.

### Build
- AssemblyVersion 1.0.18.0

## v1.0.17 — 2026-05-14

### Strong-Name-Signing
Das Plugin wird ab dieser Version **strong-name-signiert** (.snk-Schlüssel im Repo) — wichtig damit Plugin-Verwaltungs-Tools die Identität + Version zuverlässig auslesen können (`PublicKeyToken=b2648ba517bf81ec`).

- Neue Datei: `src/HiCADHelpTools.snk` (Strong-Name-Key-Paar, via `sn.exe -k` generiert)
- `csproj`: `<SignAssembly>true</SignAssembly>` + `<AssemblyOriginatorKeyFile>HiCADHelpTools.snk</AssemblyOriginatorKeyFile>`
- AssemblyName, AssemblyVersion, FileVersion, ProductName, CompanyName lesen sich aus der DLL auch ohne HiCAD-Laufzeit (über `System.Reflection.AssemblyName.GetAssemblyName` bzw. `System.Diagnostics.FileVersionInfo`)

### Dual-Deploy: HiCAD-Live + Toolbar-Mirror
Bei jedem Build wird die DLL parallel an **zwei Ziele** kopiert:

1. `C:\HiCAD\HiCAD_3102\exe\Plugins\` — Live-Plugin für sofortiges Testen
2. `D:\01 Toolbar\99 Plugins\06 Plugin für Scripte\exe\Plugins\` — Distributions-Mirror für das Plugin-Verwaltungs-Tool

Struktur folgt dem `05 StepExport`-Muster:
```
06 Plugin für Scripte\
└── exe\
    └── Plugins\
        ├── HiCAD-HELP.com.Tools.dll
        ├── HiCAD-HELP.com.Tools.pdb
        └── HiCAD-HELP-Tools\
            └── icons\
                └── *.png  (126 Stück)
```

### Post-Build-Skript: PowerShell statt batch
Der Mirror-Schritt ist jetzt `deploy/post_build_copy.ps1` (PowerShell statt `.cmd`):
- Sauberer Umgang mit Umlauten in Pfaden (Ordner heißt "Plugin **für** Scripte")
- Pfadbestandteil mit Umlaut wird über `[char]0x00FC` codiert (Encoding-unabhängig)
- BOM-prefixed UTF-8 für zuverlässiges PowerShell-Parsing
- Failed-but-not-fatal-Logik bleibt: wenn HiCAD die DLL lockt, wird das Live-Deploy übersprungen, der Toolbar-Mirror trotzdem durchgeführt
- `SolutionDir` wird via `$PSScriptRoot/..` abgeleitet → robust gegen `$(SolutionDir)`-trailing-backslash-Quote-Probleme im MSBuild-Aufruf

### Build
- AssemblyVersion 1.0.17.0
- DLL beider Zielorte tragen jetzt `PublicKeyToken=b2648ba517bf81ec`

## v1.0.16 — 2026-05-11

### Alle Gruppen mit einem Klick auf/zuklappen
Zwei neue Icon-Buttons im Header (Pane + Toolbox) klappen mit einem Klick **alle Gruppen** auf oder zu. Praktisch für Video-Aufnahmen oder schnelles Aufräumen.

**Neue Icons im HiCAD-Stil:**
- **`toolbar-expand-all`** — drei zugeklappte Gruppen-Header (blau) mit Doppel-Chevron nach unten (rot) = „alle aufklappen"
- **`toolbar-collapse-all`** — aufgeklappte Gruppe mit Items (blau) und Doppel-Chevron nach oben (rot) = „alle zuklappen"

**Positionen:**
- **Pane:** neben dem `↻`-Reload-Button oben rechts, in 20×20-Größe
- **Toolbox:** im Header-Bar links neben „+ Hinzufügen", in 22×22

Klick speichert den Zustand sofort in `tools.json` (`isExpanded` pro Gruppe).

### Neue Commands
- `PluginPaneViewModel.ExpandAllCommand` / `.CollapseAllCommand`
- `ToolboxViewModel.ExpandAllCommand` / `.CollapseAllCommand`
- `ExpandAllIcon` / `CollapseAllIcon` Properties (via `IconResolver`) — Icon-Source ist datengebunden, dadurch wird der Cache nach Reload korrekt geleert

### Build
- AssemblyVersion 1.0.16.0

## v1.0.15 — 2026-05-11

### Gruppen auf-/zuklappbar (Video-Modus)
Gruppen-Header sind jetzt **klickbar** — Klick togglt zwischen aufgeklappt (▼) und zugeklappt (▶). So lassen sich für Video-Aufnahmen oder Demos einzelne Gruppen ausblenden, ohne dass sie ganz verschwinden.

- **Pane:** Klick auf Header-Pill → Tiles erscheinen/verschwinden, Pfeil-Glyph wechselt
- **Toolbox:** gleiches Pattern mit größerem Header
- **Zustand wird persistiert** in `tools.json` pro Gruppe (`isExpanded`-Feld)
- **Default neue Gruppen: aufgeklappt** (Rückwärtskompatibel — Gruppen ohne das Feld sind expanded)

### Schema-Erweiterung
`GroupConfig` hat ein neues Feld `isExpanded` (bool, default true). Bestehende `tools.json`-Dateien funktionieren weiter; bei nächstem Save wird das Feld pro Gruppe hinzugefügt.

### Build
- AssemblyVersion 1.0.15.0

## v1.0.14 — 2026-05-11

### Bearbeitungs-Dialoge auf v1.0.13-Niveau gehoben
AddItem-Dialog (Hinzufügen/Bearbeiten) und Nutzungsbedingungen-Dialog bekommen das gleiche moderne UI-Pattern wie Toolbox + Pane.

**AddItemDialog (Hinzufügen / Bearbeiten):**
- **Header-Bar** mit linkem blauen Marker + Titel („Neuen Eintrag hinzufügen" oder „Eintrag bearbeiten") + Untertitel-Hinweis „Pflichtfelder: Titel · Script-Datei · Gruppe · Icon"
- **Vier benannte Sektionen** mit eigenem blauen Marker links: „Allgemein", „Skript", „Gruppe", „Icon"
- **Field-Hints** unter jedem Feld erklären, was es bewirkt (z.B. „Erscheint als Tooltip auf dem Tile")
- **Browse-Button** mit 📁-Folder-Icon
- **Footer-Bar** mit Helper-Text links („Änderungen werden sofort in tools.json gespeichert…") + Buttons rechts
- Icon-Picker mit erhöhter Vorschaugröße (54 px) + dezenter Hover-Border

**TermsDialog (Erst-Start):**
- Selbe Header-Bar mit Marker + Untertitel
- Größere Schrift (12.5 pt, line-height 20) + Sub-Headings in Accent-Blau
- Akzeptanz-Checkbox in eigenem Bereich mit oberer Border-Trennlinie
- Footer mit Primary + Secondary Buttons (statt schwebenden Inline-Buttons)

### Neue Helper-Styles in `ModernStyles.xaml`
- `FieldLabel` — kleinerer Title-Style für Eingabe-Feld-Labels (12 pt SemiBold, Accent-Farbe)
- `FieldHint` — 11 pt Hilfetext in TextSecondary, wrappable
- `SectionDivider` — dünne 1 px-Trennlinie für Section-Übergänge

### Build
- AssemblyVersion 1.0.14.0

## v1.0.13 — 2026-05-11

### Gruppen-Header prominent hervorgehoben
Vorher waren die Gruppen-Namen nur kleine graue Captions (11pt). Jetzt deutlich präsent:

**Im Pane:**
- Heller blau-grauer Hintergrund (`#F1F5F9`) mit 6 px CornerRadius
- **4 px breiter blauer Marker links** als visueller Anker
- Gruppen-Name in 13pt Bold, AccentBrush-Farbe
- **Anzahl-Pill rechts** (blauer abgerundeter Badge mit weißer Item-Count-Zahl)

**Im Toolbox-Window:**
- **5 px breiter blauer Marker links** (größer, prominenter)
- Gruppen-Name 17pt Bold + Untertitel "N Eintrag/Einträge" in TextSecondary
- **Großer Anzahl-Pill rechts** (12 px CornerRadius, 13pt Bold weiße Zahl)

Visuell ist sofort klar, wo eine Gruppe anfängt und wie viele Items sie enthält.

### Build
- AssemblyVersion 1.0.13.0

## v1.0.12 — 2026-05-11

### Modernes UI-Design
Zentrales **`ModernStyles.xaml`** ResourceDictionary unter `src/Ui/Common/` mit konsistenter Design-Sprache, in Pane + Toolbox + Add-Dialog eingebunden.

**Farb-Palette:**
- Hintergrund `#FAFBFC` (sehr helles Blaugrau statt Standard-Grau)
- Surface (Cards) `#FFFFFF` mit dünnen `#E1E4E8`-Borders
- Primary `#0078D4` (Klick-Hover: `#106EBE`, Pressed: `#005A9E`)
- Text primär `#1F2937` / sekundär `#6B7280`

**Wiederverwendbare Styles:**
- `PrimaryButton` — abgerundeter blauer Button mit Hover/Pressed-States, kein Border, Cursor=Hand
- `SecondaryButton` — heller, mit feinem Border, Hover-Background
- `IconButton` — kreisförmig, Hover-Effekt, für `↻` o.ä.
- `PaneTileButton` — Card-Style mit `BorderHover` → blau-Highlight, sehr cleaner Look
- `ToolboxTileButton` — größere Cards mit 10 px CornerRadius
- `ModernTextBox` — 5 px CornerRadius, Focus-Highlight (Border wird primary-blau)
- `ModernComboBox` — größerer Padding, 32 px MinHeight
- `SectionHeader` — kleinere SemiBold-Caption für Gruppen-Titel
- `PaneTitle` + `ToolboxGroupHeader` — größere Bold-Titles

### UI-Änderungen im Detail

**Pane:**
- Header mit größerem Title + Icon-Button-Style für Reload
- Tiles als Cards: 40×40-Icon-Container mit Hintergrund-Box, Title rechts mit Ellipsis
- Gruppen-Header als dezente Caption (statt Expander)
- Footer mit abgerundetem Border (`CornerRadius=8`) — keine scharfen Ecken mehr
- Toolbox-Button am Boden mit 📦-Icon, größerer Padding

**Toolbox-Window:**
- Header-Bar oben mit großem Titel + Untertitel-Hinweis
- „+ Hinzufügen" als prominenter Primary-Button im Header
- „↻ Reload" als Secondary-Button
- Tiles als Card-Style mit Hover-Lift (blaues Border)
- Footer-Bar mit white-pill für TileSize-Anzeige

**AddItemDialog:**
- Header-Bar oben + Footer-Bar mit Buttons rechts unten (Material-Design-Pattern)
- Modern TextBoxen mit Focus-Border
- Icon-Picker mit größeren Vorschauen (52 px) und blauem Selected-State
- Buttons rechts unten: Abbrechen (Secondary) + OK (Primary)

### Build
- AssemblyVersion 1.0.12.0

## v1.0.11 — 2026-05-11

### Plugin umbenannt: ISD Austria Tools
Alle vom User sichtbaren Strings auf den neuen Namen umgestellt:
- `Plugin.Name` → "ISD Austria Tools"
- `AssemblyTitle`, `AssemblyProduct` → "ISD Austria Tools"
- `AssemblyCompany` → "ISD Austria"
- Pane-Header (TextBlock) → "ISD Austria Tools"
- Toolbox-Window-Title → "ISD Austria Tools — Toolbox"
- HiCAD-Menü Top-Level → "ISD Austria Tools"
- TermsDialog-Title + Überschrift → "ISD Austria Tools"

DLL-Dateiname (`HiCAD-HELP.com.Tools.dll`), AppData-Folder (`HiCAD-HELP-Tools`) und Acceptance-Datei bleiben aus Kompatibilitäts-Gründen unverändert — würde sonst alle bestehenden Konfigurationen und den `Plugins.config`-Eintrag invalidieren.

### Pane-Layout: Toolbox-Button fix am unteren Rand
Vorher: Toolbox-Button im Header oben — wenn der Status-Footer mehrzeilig wuchs (lange Fehlermeldung), wanderte alles weiter nach oben.

Jetzt: Pane hat **4 Rows** (Header, ScrollViewer*, Footer, **Action-Button**). Der `Toolbox öffnen…`-Button ist die letzte Zeile und bleibt **immer am unteren Pane-Rand fixiert** — egal wie der Status-Footer wächst. Header oben enthält jetzt nur noch den Title + den kleinen `↻`-Reload-Button rechts oben.

### Build
- AssemblyVersion 1.0.11.0

## v1.0.10 — 2026-05-11

### Use-Case-Icons mit deutlich mehr Rot-Anteil
Die spezifischen Skript-Icons hatten Rot nur in kleinen Markierungen — jetzt ist die Aktion-Komponente prominent sichtbar.

- **`ki-aktiv`** — Flüssigkeit + alle Blasen sind jetzt rot, größere LED mit Glanz-Strahlen.
- **`bohrungsanalyse`** — zwei große rote markierte Bohrungen mit Durchmesser-Maßpfeilen, deutlich größere rote Lupe (40 px Radius statt 22) mit eingezoomter roter Bohrung.
- **`gelaender-anschnitt`** — die abgeschnittenen Profil-Enden (am Stoß) sind jetzt komplett rot gefüllt; Schnittlinie als kräftiger 8 px roter Strich; Aktion-Pfeile größer.
- **`wilplinger-schlaufen`** — Schlaufen jetzt 9 px dick (vorher 6), kräftiger roter Handlauf 8 px mit Knoten-Punkten, **plus rotes hinteres Blech** als zweites Segment.
- **`wilplinger-schlaufen-bogen`** — komplett gefüllter roter Bogen-Bereich am Zylindermantel statt nur einer dünnen Kurve; größere Lupe (34 px) mit „R?"-Text; Achsen-Pfeil mit Z-Label.
- **`wilplinger-schlaufen-bemassung`** — fünf Maßlinien statt zwei (horizontal + vertikal pro Ansicht + Diagonal-Maß), dickere rote Pfeile, alle mit Maßzahlen.
- **`formrohr-end-cap`** — Endkappe deckend rot gefüllt (opacity 0.85 statt 0.55), zusätzlicher roter Aktion-Pfeil von oben „die Kappe wird aufgesetzt".
- **`plugin-icon`** — H-Logo mit prominentem rotem Schraubenschlüssel-Symbol diagonal + roter „Power"-LED.

### Status
- 120 PNGs deployt nach `…\Plugins\HiCAD-HELP-Tools\icons\`
- AssemblyVersion 1.0.10.0 (DLL funktional unverändert)

## v1.0.9 — 2026-05-11

### Icon-Bibliothek auf 40 Symbole erweitert
Konsistent im HiCAD-Pattern (Bestand blau, Aktion rot).

**Drei generic-Icons als Aktion umgefärbt:**
- `generic-wrench` — komplett rot (Werkzeug-Aktion)
- `generic-hammer` — komplett rot
- `generic-magnifier` — komplett rot (Suchen / Analysieren)

**16 neue CAD-spezifische Icons:**
- `cad-sketch` — Bleistift (rot) zeichnet Skizzen-Linien (blau gestrichelt)
- `cad-dimension` — Werkstück (blau) mit Maßlinie + Pfeilen + Maßzahl (rot)
- `cad-mirror` — Original-Profil (blau), Spiegelachse + Spiegelbild (rot)
- `cad-rotate` — Quader (blau), 270°-Rotationspfeil mit Spitze (rot)
- `cad-move` — Original gestrichelt (blau), neue Position (blau), Verschiebepfeil (rot)
- `cad-trim` — zwei sich kreuzende Linien (blau), Schnittpunkt mit X-Marker (rot)
- `cad-fillet` — L-Form (blau), Verrundungs-Bogen + R-Symbol (rot)
- `cad-chamfer` — abgekantetes Polygon (blau), Fasenkante mit Hilfslinien (rot)
- `cad-boolean-union` — Quader (blau) + überlappender Kreis (rot) + Plus-Symbol
- `cad-boolean-cut` — Quader (blau) mit gestricheltem Loch + Minus-Symbol (rot)
- `cad-beam` — Iso-I-Träger (rein blau, Standard-CAD-Element)
- `cad-sheet` — Iso-Blechteil mit Biegekante (rein blau)
- `cad-weld` — zwei Bauteile (blau) verbunden mit Zickzack-Schweißnaht (rot)
- `cad-drill` — Iso-Blech mit Bohrloch (blau), Bohrer + Pfeil von oben (rot)
- `cad-extrude` — 2D-Profil (blau), Extrusions-Tiefenpolygon + Richtungspfeil (rot)
- `cad-pattern` — Original (blau) + 8 Kopien im Raster (rot) mit Richtungspfeilen

### Status
Icon-Picker im AddItem-Dialog zeigt jetzt **40 Vorlagen** zur Auswahl. Die Symbole sind sofort live (PNGs deployt nach `…\Plugins\HiCAD-HELP-Tools\icons\`). Im Toolbox-Dialog `↻ Reload` drücken oder im Pane neu laden, dann sind die neuen Icons im Picker sichtbar.

### Build
- AssemblyVersion 1.0.9.0 (DLL funktional unverändert).

## v1.0.8 — 2026-05-11

### Icons im HiCAD-Stil: Bestand blau, Aktion rot
HiCAD-Konvention: bestehende Geometrie wird **blau** dargestellt, was die Bearbeitung bewirkt/markiert/anlegt **rot**. Alle Use-Case-Icons entsprechend überarbeitet:

- **`formrohr-end-cap`** — Profil bleibt blau (transparent), die hinzugefügte Endkappe ist jetzt **rot** mit gestrichelter Innen-Kontur in rot.
- **`bohrungsanalyse`** — Blech + Bohrungen blau; Lupe **rot**, plus roter gestrichelter Mess-Pfeil von einer Bohrung zur Lupe.
- **`gelaender-anschnitt`** — Posten + Lauf-Gurt blau; Anschnitt-Linie als kräftiger **roter** Strich mit zwei roten Aktion-Pfeilen, die auf die Schnittstelle zeigen.
- **`wilplinger-schlaufen`** — Pfosten + Frontblech bleiben blau; Schlaufen + oberer Handlauf jetzt in **rot** (= das was das Skript erzeugt).
- **`wilplinger-schlaufen-bogen`** — Zylinder blau; erkannte Bogen-Kurve, Achsen-Pfeil und Diagnose-Lupe alle in **rot**.
- **`wilplinger-schlaufen-bemassung`** — bereits korrekt (Maße rot).
- **`gelaender-anschnitt-bemassung`** — bereits korrekt.

Bei den **generischen Icons** wurden die Aktions-Symbole umgefärbt:
- **`generic-arrow-right`** — Pfeil komplett **rot** (Aktion).
- **`generic-play`** — Kreis blau, Play-Dreieck **rot**.

Die übrigen generic-Icons (`wrench`, `gear`, `hammer`, `cube`, `check`, `star`, `folder`, `magnifier`, `chart`, `lightbulb`, `database`, `code`, `document`, `calc`) bleiben blau, da sie keine Bearbeitungs-Semantik haben.

### Build
- AssemblyVersion 1.0.8.0
- Icons direkt nach `…\Plugins\HiCAD-HELP-Tools\icons\` deployt (PNGs sind nicht gelockt, auch wenn HiCAD läuft). DLL-Bump nur für Versions-Stempel — funktional unverändert.

## v1.0.7 — 2026-05-10

### Neue Funktion: Items bearbeiten + löschen
- **Rechtsklick auf Toolbox-Tile** → erweitertes Kontextmenü mit zwei neuen Einträgen:
  - **„Bearbeiten…"** — öffnet den AddItemDialog mit allen Feldern vorausgefüllt (Titel, Beschreibung, Pfad, Gruppe, Icon). Speichern verschiebt das Item bei Bedarf in eine andere Gruppe; ID bleibt stabil. Wird die Original-Gruppe leer, wird sie automatisch entfernt.
  - **„Löschen…"** — Sicherheitsabfrage („Eintrag wirklich löschen?"), dann Eintrag aus `tools.json` entfernen. Script-Datei selbst bleibt erhalten. Leere Gruppe wird automatisch aufgeräumt.
- **AddItemDialog** unterstützt Edit-Mode: Titel + OK-Button-Text sind ans `IsEditMode`-Flag gebunden („Eintrag bearbeiten" / „Speichern" statt „Neuen Eintrag hinzufügen" / „Hinzufügen").
- **AddItemViewModel** zweiter Konstruktor `(groups, iconRoot, existingItem, currentGroupName)` für Edit-Mode. Ursprungs-ID + Ursprungs-Gruppe werden im Result mitgeliefert, damit der Caller das Original gezielt entfernen kann.
- **ToolboxTileViewModel** kennt jetzt seine `GroupName` und exposed `EditCommand` + `DeleteCommand`. Constructor-Erweiterung um zwei `Action<ToolboxTileViewModel>`-Callbacks.

### Wichtig
Edit/Delete sind nur über den Toolbox-Dialog erreichbar (Rechtsklick auf Tile). Pane und Menü sind read-only — sie spiegeln nur die Konfiguration.

## v1.0.6 — 2026-05-09

### Neue Funktion: Items per Dialog hinzufügen
- **„+ Hinzufügen"-Button** im Toolbox-Footer (links neben „↻ Reload") öffnet einen Dialog zum Anlegen neuer Items.
- **AddItemDialog** mit Feldern: Titel, Beschreibung, Script-Pfad (Browse-Button öffnet Datei-Auswahl), Gruppe (Combo: existierende Gruppen oder „+ Neue Gruppe…" mit Eingabefeld), **Icon-Picker** als Grid mit allen verfügbaren Icons aus `iconRoot`.
- Beim Speichern: ID wird aus dem Titel slugifiziert (mit Umlaut-Übersetzung), Konflikte automatisch durch Suffix `-2`/`-3`/… aufgelöst. `tools.json` wird atomar geschrieben, danach Toolbox-Reload.
- Validierung: Titel + Script-Pfad + Icon sind Pflicht; Script-Datei muss existieren; bei neuer Gruppe ist der Name Pflicht.

### 14 mitgelieferte Beispiel-Icons
Generische SVGs im einheitlichen HiCAD-Stil — auswählbar im Icon-Picker:
- `generic-wrench` (Schraubenschlüssel)
- `generic-gear` (Zahnrad)
- `generic-hammer` (Hammer)
- `generic-cube` (3D-Würfel)
- `generic-arrow-right` (Pfeil rechts — Aktion)
- `generic-check` (grünes Häkchen)
- `generic-star` (Stern — Favorit)
- `generic-folder` (Ordner)
- `generic-magnifier` (Lupe)
- `generic-chart` (Säulendiagramm)
- `generic-lightbulb` (Glühbirne — Idee)
- `generic-database` (Datenbank-Symbol)
- `generic-code` (`</>`-Klammern)
- `generic-play` (Play-Button)
- `generic-document` (Dokument mit Eselsohr)
- `generic-calc` (Taschenrechner)

### Build
- `post_build_copy.cmd` failt den Build nicht mehr, wenn die DLL gerade von HiCAD gelockt ist — er warnt nur. Erlaubt Iteration, ohne HiCAD jedes Mal zu schließen.
- AssemblyVersion 1.0.6.0.

## v1.0.5 — 2026-05-09

### Neue Gruppe: Test
- Neue Gruppe **„Test"** ganz oben mit dem Test-Slot **KI Aktiv** (`C:\HiCAD\HiCAD_3102\custom\KI\Kunden\KI_Aktiv.cs`).
- KI_Aktiv ist der aktuelle Test-Slot: Inhalt wird vom KI-Assistenten bei jeder Iteration überschrieben — Plugin bindet die Datei dauerhaft ein, kein Strg+J nötig.
- Neues SVG-Icon `ki-aktiv.svg`: Erlenmeyerkolben mit blauer Flüssigkeit, aufsteigende Blasen, roter „Aktiv"-LED rechts oben.

## v1.0.4 — 2026-05-09

### Fix: Pane-Tile-Status wird live aktualisiert
- **Pane-Reload-Button** (↻) im Header neben "Toolbox öffnen…". Liest `tools.json` neu, leert IconCache, baut alle Tiles neu auf. Kein HiCAD-Restart mehr nötig wenn Skript-Dateien hinzugekommen sind oder Icons getauscht wurden.
- **`ScriptExists`-Refresh** nach jedem Script-Run: WPF wertet `IsEnabled`-Binding für alle Pane-Tiles neu aus, damit ein Skript das eine andere Datei erzeugt sofort die zugehörigen Tiles aktiviert.
- **`PaneTileViewModel.RefreshScriptExists()`** Methode für externes INPC-Triggering.
- `PluginPaneViewModel` nimmt jetzt `ConfigLoader` als Konstruktor-Argument für Reload-Funktion.

### Hintergrund
Vorher wurde `ScriptExists` (= `File.Exists`) nur einmal beim Plugin-Init evaluiert. WPF cached den Wert; ein nachträglich erstelltes Skript blieb ausgegraut bis HiCAD neu gestartet wurde.

## v1.0.3 — 2026-05-09


### Neue Gruppe: Kunden
- Neue Gruppe **„Kunden"** mit drei Wilplinger-Scripts aus `C:\HiCAD\HiCAD_3102\custom\KI\Kunden\`:
  - **Wilplinger Schlaufengeländer** — Schlaufengeländer mit Dialog (Schemabild, hinteres Blech in zwei Segmenten, Front-Blech-Länge anpassbar).
  - **Wilplinger Schlaufeng. Bogen — Phase 1 Zylinder** — Diagnose-Skript: erkennt Zylinder-Achse, Radius und Bogen-Bereich aus einer ausgewählten Facet.
  - **Wilplinger Schlaufengeländer — Bemaßung** — Erzeugt Zeichnungsblatt mit 3 Ansichten + 6 Demo-Bemaßungen.
- Drei neue SVG-Icons im technischen-isometrischen Stil (`wilplinger-schlaufen.svg`, `wilplinger-schlaufen-bogen.svg`, `wilplinger-schlaufen-bemassung.svg`).
- `DefaultConfigBuilder.KundenRoot` Konstante für Kunden-Skript-Pfade.

## v1.0.2 — 2026-05-08

### Refactoring
- **PluginPaths**: Zentrale Konstanten-Klasse für alle App-Pfade (`%APPDATA%\HiCAD-HELP-Tools\`, Log-Verzeichnis, Akzeptanz-Datei). Eliminiert Magic-Strings in `FileLogger`, `ConfigLoader`, `TermsService`.
- **ScriptLauncher**: Gemeinsamer Helper für Script-Ausführung mit Status-Feedback und MessageBox-Behandlung. DRY-Refactor von `PaneTileViewModel` und `ToolboxTileViewModel`.
- **ScriptStatusEvent**: Strukturiertes Status-Event statt String-Callback (enthält `Kind` + `Title` + `Message`).

### Performance
- **IconResolver**: Cache für geladene PNGs — vermeidet wiederholtes Disk-IO. `ClearCache()` wird bei Toolbox-Reload aufgerufen, damit neue Icons sichtbar werden.
- **StatusBrushes**: Statische, gefrorene `SolidColorBrush`-Instanzen für Status-States (Neutral / Running / Success / Error).

### UX
- **Visueller Status-State**: Pane- und Toolbox-Footer ändern Hintergrundfarbe je nach Script-Ausgang (HiCAD-Blau ruhend → Amber während Lauf → Grün bei Erfolg → Rot bei Fehler).
- **Pane Versions-Pill**: Foreground auf dunkles Blau (#1F3A5F) umgestellt — bleibt lesbar bei wechselnden Footer-Farben.

### Robustheit
- **Plugin.Dispose**: Schließt offene Toolbox-Window, falls noch geöffnet.
- **WindowGeometry**: Wenn Window minimiert geschlossen wird, werden Left/Top/Width/Height NICHT mehr persistiert (vorher: garbage values gespeichert).
- **Plugin.Version**: Liest jetzt aus Assembly statt hardcoded `new Version(1, 0, 0, 0)`.

### Build & Versioning
- AssemblyVersion + AssemblyFileVersion auf `1.0.2.0` angehoben.

## v1.0.1 — 2026-05-08

### Polish (basierend auf Final-Review)
- `PaneTileViewModel.Run()`: zeigt MessageBox bei Script-Fehler (war stumm — nur Status-Zeile).
- `PluginPaneControl.xaml`: Pane-Tile graut aus wenn Script-Datei fehlt (`IsEnabled={Binding ScriptExists}`).
- `PluginPaneViewModel`: Version aus Assembly statt hardcoded.
- `ConfigLoader.LastLoadFellBackToDefault`: signalisiert Fallback bei korrupter `tools.json`. Pane-Status zeigt entsprechende Warnung.
- `Plugin.OpenToolbox`: `Owner = HiCAD-MainWindow` (Minimize/Restore-Verhalten) + stale-ref clear vor neuer Window-Erstellung.
- `TermsDialog`: korrekter Klassenname `HiCAD.Scripting.HicadScriptCompiler` statt veraltetem `ISD.Scripting.ScriptCompiler`.
- `IconResolver`: Sichtbares graues X als Fallback-Icon (vorher: unsichtbares Transparent).
- README.md hinzugefügt.

## v1.0.0 — 2026-05-08

### Initial Release
- Plugin lädt 3 vorkonfigurierte Scripts (Stahlbau / Geländer / Analyse) aus `C:\HiCAD\HiCAD_3102\custom\KI\`.
- Drei UI-Pfade: HiCAD-Menü (UserMenu), Plugin-Pane (Sidebar), modeless Toolbox-Dialog.
- Toolbox-Dialog mit Größen-Slider 48–256 px, Reload-Button, persistierter Geometrie.
- Rechtsklick auf Toolbox-Tile: Script-Datei öffnen / Im Explorer zeigen / Pfad kopieren.
- JSON-Config in `%APPDATA%\HiCAD-HELP-Tools\tools.json` (autom. erzeugt mit Defaults).
- Bitmap-Pipeline: SVG-Sources + Python-Build-Skript erzeugen 16/32/256 px PNGs.
- Erst-Start-Nutzungsbedingungen-Dialog.
- Auto-Deploy Post-Build (DLL + Icons → HiCAD\Plugins).
- Diagnostisches File-Logging unter `%APPDATA%\HiCAD-HELP-Tools\logs\`.
