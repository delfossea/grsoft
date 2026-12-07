 10  REM  *** TOWER OF HANOI ***
 20  REM  *** APPLESOFT BASIC ***
 30  HOME 
 40  PRINT "TOWER OF HANOI"
 50  PRINT "Move all disks from peg 1 to peg 3."
 60  PRINT "Never put a bigger disk on a smaller."
 70  PRINT :
 80  INPUT "Disks (3-8): ";N
 90  IF N < 3 THEN N = 3
 100  IF N > 8 THEN N = 8
 110  DIM P(3),D(3,8)
 120  FOR I = 1 TO N:D(1,I) = N + 1 - I: NEXT 
 130 P(1) = N:P(2) = 0:P(3) = 0
 140 M = 0
 150 W = N
 160 H$ = ""
 170  FOR J = 1 TO 2 * W + 1:H$ = H$ + "#": NEXT 
 180  GOSUB 500
 190  PRINT :
 200  INPUT "FROM (1-3): ";A
 210  IF A < 1 OR A > 3 THEN 200
 220  INPUT "TO (1-3): ";B
 230  IF B < 1 OR B > 3 OR (B = A) THEN 220
 240  IF P(A) = 0 THEN  PRINT "  Empty!": GOTO 200
 250 K = D(A,P(A))
 260  IF P(B) > 0 AND K > D(B,P(B)) THEN  PRINT "  Illegal!": GOTO 200
 270 P(B) = P(B) + 1:D(B,P(B)) = K
 280 D(A,P(A)) = 0:P(A) = P(A) - 1
 290 M = M + 1
 300  GOSUB 500
 310  IF P(3) = N THEN 340
 320  PRINT :
 330  GOTO 200
 340  PRINT  CHR$ (7)
 350  PRINT "  SOLVED in ";M;" moves!"
 360  END 
 500  REM  *** DISPCCLAY ***
 510  HOME 
 520  PRINT "  TOWER OF HANOI -- Moves: ";M
 530  PRINT :
 540  FOR R = 1 TO N
 550  FOR C = 1 TO 3
 560 S = N - R + 1
 570  IF S > P(C) THEN 620
 580 D2 = D(C,S)
 590  PRINT  SPC( W - D2); MID$ (H$,1,2 * D2 + 1); SPC( W - D2);
 600  GOTO 630
 620  PRINT  SPC( W);"|"; SPC( W);
 630  NEXT 
 640  PRINT :
 650  NEXT 
 660  PRINT :
 670  FOR C = 1 TO 3: PRINT  SPC( W - 1);"|||"; SPC( W - 1);: NEXT 
 675  PRINT 
 680  PRINT 
 690  RETURN 

