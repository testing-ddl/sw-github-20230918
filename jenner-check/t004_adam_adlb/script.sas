/*****************************************************************************\
*  ____                  _
* |  _ \  ___  _ __ ___ (_)_ __   ___
* | | | |/ _ \| '_ ` _ \| | '_ \ / _ \
* | |_| | (_) | | | | | | | | | | (_) |
* |____/ \___/|_| |_| |_|_|_| |_|\___/
* ____________________________________________________________________________
* Sponsor              : Domino
* Study                : CDISC01
* Program              : ADLB.sas
* Purpose              : Create ADaM ADLB dummy dataset
* ____________________________________________________________________________
* DESCRIPTION
*
* Input files:  SDTM.LB
*               ADaM.ADSL
*
* Output files: ADaM.ADLB
*
* Macros:       None
*
* Assumptions:
*
* ____________________________________________________________________________
* PROGRAM HISTORY
*  10MAY2023  | Megan Harries  | Original
* ----------------------------------------------------------------------------
\*****************************************************************************/

*********;
** Setup environment including libraries for this reporting effort;
* (domino.sas environment setup is supplied by autoexec.sas in this bundle);
*********;

data adam.adlb;
	merge adam.adsl sdtm.lb (in = lb);
	by usubjid;
	if lb;
run;
