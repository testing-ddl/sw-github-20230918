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

data sdtm.vs;
  length usubjid $12 vstestcd $8;
  input usubjid $ vstestcd $ vsstresn visitnum;
  datalines;
S01-001 SYSBP 120 1
S01-001 DIABP 80 1
S01-002 SYSBP 134 1
S01-002 DIABP 88 1
S01-007 SYSBP 118 1
S01-007 DIABP 76 1
S01-013 SYSBP 142 1
S01-013 DIABP 91 1
;
run;
