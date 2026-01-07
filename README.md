# Progetto di Codifica di Testi - La Rassegna Settimanale

Il progetto è stato realizzato per l'esame di codifica di testi del corso di laurea in informatica umanistica presso l'università di Pisa (anno accademico 2024/2025). 

## Descrizione
Il progetto consiste nella codifica digitale in formato **XML-TEI** di alcune sezioni tratte dalla rivista storica *La Rassegna Settimanale*, nello specifico:
- **Vol. 4, N. 88** (7 settembre 1879)
- **Vol. 4, N. 95** (26 ottobre 1879)

L'edizione digitale include la visualizzazione in HTML generata tramite fogli di stile XSLT.

## Validazione
La validazione del file xml è stata effettuata tramite i seguenti comandi: 

  java -cp .\xerces-2_12_2-xml-schema-1.1\* dom.Counter .\La_Rassegna.xml

  java -cp .\xerces-2_12_2-xml-schema-1.1\* dom.Counter -v .\La_Rassegna.xml

Per riprodurre la validazione, è necessario scaricare xerces-2_12_2-xml-schema-1.1 e posizionarlo dentro la cartella del progetto
