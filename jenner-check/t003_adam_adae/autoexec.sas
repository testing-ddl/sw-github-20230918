/* cap input rows for the captured run */
options obs=100;

/* the sdtm and adam libraries are created on first reference */

data sdtm.dm;
  length usubjid $12 actarm $22 sex $1;
  input usubjid $ actarm & $22. age sex $;
  datalines;
S01-001 Placebo                 54 F
S01-002 Placebo                 61 M
S01-003 Placebo                 67 F
S01-004 Placebo                 72 M
S01-005 Placebo                 77 F
S01-006 Placebo                 83 M
S01-007 Xanomeline Low Dose     58 F
S01-008 Xanomeline Low Dose     63 M
S01-009 Xanomeline Low Dose     69 F
S01-010 Xanomeline Low Dose     74 M
S01-011 Xanomeline Low Dose     79 F
S01-012 Xanomeline Low Dose     85 M
S01-013 Xanomeline High Dose    59 F
S01-014 Xanomeline High Dose    62 M
S01-015 Xanomeline High Dose    68 F
S01-016 Xanomeline High Dose    73 M
S01-017 Xanomeline High Dose    76 F
S01-018 Xanomeline High Dose    81 M
S01-019 Screen Failure          50 F
;
run;

/* ADaM subject-level input that the upstream ADSL program produces */
data adam.adsl;
  set sdtm.dm;
run;

data sdtm.ae;
  length usubjid $12 aeterm $20;
  input usubjid $ aeterm & $20. aestdy;
  datalines;
S01-001 HEADACHE             5
S01-002 NAUSEA               20
S01-008 DIZZINESS            100
S01-014 RASH                 170
S01-015 FATIGUE              10
;
run;

data sdtm.ex;
  length usubjid $12;
  input usubjid $ visitnum exdose;
  datalines;
S01-001 3 0
S01-002 4 54
S01-008 4 54
S01-014 12 81
S01-015 3 81
;
run;
