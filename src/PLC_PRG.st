PROGRAM PLC_PRG
VAR
    Inst_Kertotaulu : FB_Kertotaulu;
    Edge_Memory : BOOL;
    Trigger : BOOL;
END_VAR

//Digitaalitulon nousevan reunan tunnistus
Trigger := GVL_Globaali.I_Start_Nappi AND NOT Edge_Memory;
Edge_Memory := GVL_Globaali.I_Start_Nappi;

//Toimilohkon kutsu
Inst_Kertotaulu(
    Execute := Trigger,
    luku1 := GVL_Globaali.Syotto_Luku1,
    luku2 := GVL_Globaali.Syotto_Luku2,
    Kertotaulu => GVL_Globaali.Global_Kertotaulu,
    Vastaus ==> GVL_Globaali.Tulos_Vastaus
);