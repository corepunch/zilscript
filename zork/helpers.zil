;"Small Zork verb helpers and death state.
  (c) Copyright 1983 Infocom, Inc. See LICENSE-ZORK-MIT."

<GLOBAL HS 0> ;"counts occurences of HELLO, SAILOR"


<ROUTINE V-READ-PAGE ()
	 <PERFORM ,V?READ ,PRSO>
	 <RTRUE>>


<ROUTINE V-SPRAY ()
	 <V-SQUEEZE>>

<ROUTINE V-SSPRAY ()
	 <PERFORM ,V?SPRAY ,PRSI ,PRSO>>


<GLOBAL DEATHS 0>


<ROUTINE MUNG-ROOM (RM STR)
	 <FSET .RM ,RMUNGBIT>
	 <PUTP .RM ,P?LDESC .STR>>


