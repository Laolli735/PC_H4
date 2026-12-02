FUNCTION_BLOCK FB_Kertotaulu
VAR_INPUT
    Execute : BOOL;
    luku1 : Int;
    luku2 : Int;
END_VAR
VAR_OUTPUT
    Kertotaulu : ARRAY[1..10, 1..10] OF INT;
    Vastaus : INT;
END_VAR
VAR_TEMP
    i : INT;
    j : INT;
END_VAR

// Laskenta suoritetaan, kun Execute = TRUE
IF Execute THEN
    FOR i := 1 TO 10 DO
        FOR j := 1 TO 10 DO 
            Kertotaulu[i, j] := i * j;
        END_FOR;
    END_FOR;

    //Rajatarkistus ja vastauksen haku taulukosta
    IF (luku1 >= 1) AND (luku1 <= 10) AND (luku2 >= 1) AND (luku2 <= 10) THEN
    Vastaus := Kertotaulu[luku1, luku2];
    ELSE
        Vastaus := 0;
    END_IF;
END_IF;
