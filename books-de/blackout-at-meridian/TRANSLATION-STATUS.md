# Stromausfall in Meridian

Die deutsche Ausgabe von „Blackout at Meridian“ steht in [books-de/Catalog.lua](../Catalog.lua). Sie verwendet die gemeinsame deutsche Zork-Grammatik in [zork-de](../../zork-de). Die [Syntax der Geschichte](syntax.zil) ergänzt sie um Verben und Satzformen für die Rettung.

## Hinweise und Wortwahl

Die Hinweise folgen dem Zustand der Rettung. Auf der Brücke unterscheiden sie etwa zwischen einem losen Gurt, einem gesicherten Wagen und einer abgeschlossenen Evakuierung. [verbs.zil](verbs.zil) enthält die Hinweise für die Hauptroute, [misc.zil](misc.zil) die für die Nebenwege. Die vierte Stufe nennt den entscheidenden Zusammenhang, ohne eine Eingabe vorzugeben.

Die Tests verwenden die Wörter aus den Szenen, auch in gebeugter Form. Zu den Beispielen gehören „Fahrgäste“ und „Fahrgästen“, „Händler“ und „Händlern“ sowie trennbare Verben wie „anheben“ und „abnehmen“.

## Spieltests

| Test | Abdeckung |
|---|---|
| [Ladetest](test/test_ladetest_de.lua) | Spielstart |
| [Hinweise](test/test_hinweise_de.lua) | Stufen, Obergrenze und Wechsel nach Fortschritt |
| [Klinik zuerst](test/test_walkthrough_de.lua) | Hauptweg über beide Bezirke bis zum Ende |
| [Markt zuerst](test/test_markt_zuerst_de.lua) | Zweite Reihenfolge, natürliche Befehle und wiederholtes Hören am Horn |
| [Nebenwege](test/test_nebenwege_de.lua) | Sieben Nebenräume mit Kabine, Sortierboden, Glocke, Drehbogen und Handrad |
