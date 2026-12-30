# Begründung der Berechtigungen

Für Rückfragen im Review, die Datensicherheits-Angaben oder ein Freitextfeld
„Warum braucht die App diese Berechtigung?“. Jeweils Deutsch und Englisch
zum Kopieren.

## INTERNET

**Deutsch**

> Meal Prep funktioniert vollständig offline. Die Internet-Berechtigung wird
> nur genutzt, wenn der Nutzer freiwillig einen selbst gehosteten
> Familienserver (Mai Hub) einträgt. Die App verbindet sich dann
> ausschließlich mit dieser Adresse und nur über HTTPS, um Profile, Rezepte,
> Essensplan und Einkaufsliste Ende-zu-Ende-verschlüsselt mit den Geräten der
> Familie abzugleichen. Ohne eingetragenen Server gibt es keinen Netzverkehr
> (abgesehen von Diagnosedaten der Google-Bibliothek ML Kit für den
> QR-Scanner, siehe Datensicherheit).

**English**

> Meal Prep works fully offline. The internet permission is only used if the
> user voluntarily enters a self-hosted family server (Mai Hub). The app then
> connects only to that address, over HTTPS only, to sync profiles, recipes,
> meal plan and shopping list end-to-end encrypted with the family’s
> devices. Without a configured server there is no network traffic (apart
> from diagnostic data of Google’s ML Kit library for the QR scanner, see
> Data safety).

## CAMERA (Kamera)

**Deutsch**

> Die Kamera wird nur geöffnet, wenn der Nutzer einen Einladungs- oder
> Geräte-QR-Code seines Familienservers scannt. Der Code wird auf dem Gerät
> erkannt; Bilder werden weder gespeichert noch übertragen. Ohne die
> Berechtigung lässt sich die Einladung auch als Text einfügen.

**English**

> The camera is only opened when the user scans an invitation or device QR
> code of their family server. The code is recognised on the device; images
> are neither stored nor transmitted. Without the permission the invitation
> can also be pasted as text.

## RECORD_AUDIO (Mikrofon)

**Deutsch**

> Für die Spracheingabe der Einkaufsliste („zwei Liter Milch und Brot“).
> Das Mikrofon wird nur nach Tippen auf die Mikrofon-Taste genutzt. Die App
> bittet den Spracherkennungsdienst von Android zuerst um Erkennung auf dem
> Gerät; sie speichert keine Aufnahmen, nur den erkannten Text als Einträge.
> Ohne die Berechtigung bleibt die App voll nutzbar (Eingabe per Tastatur).

**English**

> For voice input on the shopping list (“two litres of milk and bread”).
> The microphone is only used after tapping the microphone button. The app
> asks Android’s speech recognition service for on-device recognition first;
> it stores no recordings, only the recognised text as items. Without the
> permission the app stays fully usable (keyboard input).

## Nicht verwendet

Keine Standort-, Kontakte-, Benachrichtigungs-, Telefon- oder
Speicher-Berechtigung. Sicherungen laufen über die Dateiauswahl bzw. das
Teilen-Menü von Android.
