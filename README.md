# PLC Kertotaulu (CODESYS ST / Siemens SCL)

Harjoitustyö `PC_H4_<opiskelijanumero>`: Toimilohko (FB), joka laskee 1–10 kertotaulun kaksiulotteiseen taulukkoon (`ARRAY[1..10, 1..10]`) sisäkkäisillä `FOR`-silmukoilla ja palauttaa haetun tulon pääohjelmalle.

## Toiminta
- **FB_Kertotaulu:** Laskee kertotaulun taulukkoon ja palauttaa yksittäisen tuloksen (`Vastaus`) syötettyjen lukujen (`luku1`, `luku2`) perusteella. Sisältää rajatarkistuksen arvoille 1–10.
- **PLC_PRG / OB1:** Kutsuu toimilohkoa digitaalitulon nousevalla reunalla, jolloin laskenta suoritetaan vain kerran liipaisua kohden.
- **Sykliaika:** Asetettu 100 ms syklille.