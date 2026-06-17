options obs=100;
/* Original script used:  libname epi5143 '\\Mac\Home\Desktop\EPI5143 work folder\data';
   That path is the student's local Parallels share. We point the same libname at WORK
   and supply a mock nencounter dataset with the column shape the analysis reads. */
libname epi5143 '.';
data epi5143.nencounter;
  length EncVisitTypeCd $ 5;
  format EncStartDtm datetime20.;
  input EncWID EncPatWID EncVisitTypeCd $ y m d;
  EncStartDtm = dhms(mdy(m,d,y), 8, 30, 0);
  drop y m d;
datalines;
1001 5001 INPT  2004 1 15
1002 5001 EMERG 2005 6 20
1003 5001 INPT  2002 3 10
1004 5002 EMERG 2004 2 18
1005 5002 EMERG 2004 2 18
1006 5003 INPT  2006 7 1
1007 5003 INPT  2007 8 9
1008 5003 EMERG 2003 1 5
1009 5004 EMERG 2001 12 25
1010 5005 INPT  2008 4 4
1011 5005 INPT  2009 5 5
1012 5005 EMERG 2010 6 6
1013 5006 EMERG 2004 9 9
1014 5007 INPT  2005 10 10
1015 5007 INPT  2005 10 10
;
run;
