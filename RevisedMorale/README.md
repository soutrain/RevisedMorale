# RevisedMorale 1.0

## English

The standalone mod RevisedMorale by Soutrain is a complete overhaul of the game's morale (mood) mechanic, sparetime activity planning and buidlings. A lot of testing has been spent on balancing the mood system through game progression. It includes numerous bug and Logical fixes. The mod incoporates small parts of RevisedPlanner v0.2 by Salibantes especially parts of the Bar Control but seperately expands its logic. 
-Just like in vanilla, a keg of beer can be shared among up to four people, but the bar now fills up more often. This means that, given sufficient demand, beer can now be distributed much more efficiently in the bar, leading to cost savings. The bar operates at full capacity more often by letting waiting guests in all at once.
-A handful of various disco bugs have been fixed, so the disco is finally a fully functional entertainment building (EB).
-The theater has always had 5 audience seats, but more than 3 were never used due to several code errors. This has been fixed.
-A large number of pathing errors in all entertainment buildings, as well as in bathrooms and living rooms, have been fixed, allowing the buildings to be used much more efficiently.
-Additional logic related to the ENs has been added to ensure they are used more efficiently.
-A very interesting original vanilla game mechanic (funposs), which determined mood gains based on the buildings already visited during a leisure shift and the social interactions that took place, was identified in the code. This mechanic turned out to be unbalanced in the vanilla version and was generally overridden by “emergency mechanics” that kicked in when mood was low, so that little of the mechanic was noticeable, and when it was, it led to illogical consequences.This game mechanic has now been refined and rebalanced, with the implementation of a “semi-flexible sequence of leisure activities with sufficient flexibility.” Emergency mechanics have been reduced to a minimum and are intended to take effect only rarely or temporarily in specific situations, such as when moving Settlements in order to prevent soft-locks due to bad morale.

Translated with DeepL.com (free version)

This 1.0 release contains the gameplay of beta1.99. See the separate player and developer change logs for details.

Back up your saves. Replace the previous RevisedMorale or RevisedPlanner installation in ModManager; do not run both. Keep BugFix enabled. Existing saves require previous use of RevisedPlanner or RevisedMorale based on it; otherwise start a new game. ProductionStatistics is separate. RevisedMoral should be compatible with other mods from the Mod Manager package. Not every combination of mod versions has been tested. Confirmed compatibility with Barrow, BetterStorage, BugFix, DwarfStatistics, ProductionsStatistics, Recycling, Rimless, StoneDoor, and Switcher Generation Caves.
Recommended if you have the Switcher Generation Caves mod installed: It is recommended to set “Generate new, Engin-generated caves” to “Off” when planning settlements, as otherwise very sprawling settlements may result, which can negatively affect the mod's balancing.


Development diagnostics are off by default. Create an empty file named `RevisedMorale_DIAGNOSTICS_ON.txt` in the game directory or its Data folder to enable the retained release diagnostics. Remove both copies (if present) to disable them. The log is appended to `RevisedMorale_1.0_DIAG.txt` in the game working directory. Archive or delete an old log before a new test. Historic experimental traces that had already been retired remain dormant; no diagnostic switch activates the experimental age repair. Built-in game error reporting and manually requested console reports are not disabled. No marker is included. Restart the game after installing the release or changing the marker if needed.

## Deutsch

Die eigenständige Mod RevisedMorale von Soutrain ist eine vollständige Überarbeitung der Moral-Spielmechaniken (Stimmung), der Planung von Freizeit und Freizeitgebäuden. Ausgiebig wurden die Stimmungs-Mechaniken über den Verlauf der Spielprogression getestet und gebalanced. RevisedMorale integriert gewisse Abschnitte von RevisedPlanner v0.2 von Salibantes insbesondere bezüglich der Barsteuerung, erweitert diese jedoch eigenständig. Kompabilität: Spielstände, die mit RevisedPlanner gestartet wurden können mit RevisedMorale weitergeführt werden.
-Ein Fass Bier kann wie in vanilla auch auf bis zu vier Personen verteilt werden, die Bar wird jedoch jetzt häufiger voll. D.h. in der Bar kann bei einer ausreichenden Nachfrage das Bier nun deutlich effizienter Verteilt werden, was Einsparungen ermöglicht. Die Bar wird häufiger ausgelastet, indem wartende Gäste gemeinsam eingelassen werden. 
-Eine Handvoll verschiedener Disco-Bugs wurden behoben, sodass die Disco nun endlich ein vollwertiges Unterhaltungsgebäude (UG) darstellt. 
-Das Theater hatte schon immer 5 Zuschauerplätze, mehr als 3 wurden wegen mehrerer Codefehler aber nie genutzt. Dies wurde behoben. 
-Eine große Fülle an Wegefehler in allen Unterhaltungsgebäuden, sowie in Bädern und Wohnzimmern wurden Behoben, sodass die Gebäude wesentlich effizienter genutzt werden können.
-weitere Logiken zu den UGs wurden hinzugefügt, sodass sie effizienter genutzt werden
-eine sehr interessante ursprüngliche Vanilla Spielmechanik (funposs), die die Stimmungszugewinne in Abhängigkeit der in einer Freizeitschicht bereits besuchten Gebäude sowie der getätigten sozialen Interaktionen setzte wurde im code identifiziert. Diese Mechanik stellte sich im Vanilla als ungebalanced heraus und wurde in der Regel durch "Notfallmechaniken", die bei niedriger Stimmung eingriffen außer Kraft gesetzt, sodass wenig von der Mechanik zu spüren war, und wenn doch, unlogische Konsequenzen nach sich zog. Diese Spielmechanik wurde nun aufpoliert und gebalancedm, wobei eine "semi-flexible Reihenfolge der Freizeitaktivitäten mit ausreichend variablen Spielraum" implementiert wurde. Notfallmechaniken wurden auf ein Minimum zurückgefahren und sollen nur selten oder in bestimmten Situationen vorübergehend greifen, wie beispielsweise Siedlungsumzüge, um durch schlechte Stimmung bedingte Softlocks zu verhindern.

Die Version 1.0 übernimmt das Spielverhalten von beta1.99. Einzelheiten stehen in den separaten Änderungsprotokollen für Spieler und Entwickler.

Spielstände sichern. Die vorherige RevisedMorale- beziehungsweise RevisedPlanner-Version im ModManager ersetzen; nicht beide aktivieren. BugFix aktiviert lassen. Bestehende Spielstände setzen die vorherige Nutzung von RevisedPlanner oder einer darauf basierenden RevisedMorale-Version voraus; sonst ein neues Spiel beginnen. ProductionStatistics ist eine eigenständige Mod. RevisedMoral sollte kompatibel mit anderen Mods aus dem Modmanager-Paket sein. Nicht jede Kombination von Modversionen wurde geprüft. Bestätigte Kompabilität mit Barrow, BetterStorage, BugFix, DwarfStatistics, ProductionsStatistics, Recycling, Rimless, StoneDoor, Switcher Generation Caves. 
Empfohlen mit installierter Mod Switcher Generation Caves: Bildung neuer, Engin-generierter Höhlen bei der Siedlungsplanung auf "Aus" stellen wird empfohlen, da andernfalls sehr weitläufige Siedlungen entstehen können, die das Balancing der Mod negativ beeinflussen.

Die Entwicklungsdiagnosen sind standardmäßig ausgeschaltet. Zum Einschalten eine leere Datei `RevisedMorale_DIAGNOSTICS_ON.txt` im Spielordner oder seinem Data-Ordner anlegen. Zum Abschalten beide etwa vorhandenen Markierungsdateien entfernen. Das Protokoll `RevisedMorale_1.0_DIAG.txt` wird im Arbeitsordner des Spiels fortlaufend ergänzt. Alte Protokolle vor einem neuen Test archivieren oder löschen. Bereits verworfene historische Testdiagnosen bleiben inaktiv; der Diagnoseschalter aktiviert keine experimentelle Altersreparatur. Die spielinternen Fehlermeldungen und manuell aufgerufenen Konsolenausgaben bleiben erhalten. Keine Markierungsdatei wird mitgeliefert. Nach Installation beziehungsweise bei Bedarf nach Änderung der Markierungsdatei das Spiel neu starten.

## Credits / Lizenz

- Author / Autor: Soutrain
- RevisedPlanner v0.2: Salibantes – https://github.com/saibantes/Wiggles.RevisedPlanner.mod
- BugFix: DigglesMods community – https://github.com/DigglesMods/BugFix
- GNU GPL v3; original LICENSE retained / ursprüngliche LICENSE beibehalten.
