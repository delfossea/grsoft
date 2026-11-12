10 PRINT "Calcul des decimales de PI"
20 INPUT "Combien d'iterations voulez-vous ? "; N
30 LET PI = 0
40 LET DENOM = 1
50 FOR I = 1 TO N
60   IF (I MOD 2 = 1) THEN LET PI = PI + (1 / DENOM) ELSE LET PI = PI - (1 / DENOM)
110  LET DENOM = DENOM + 2
120 NEXT I
130 PRINT "Valeur approx. de PI : "; PI * 4
140 END
