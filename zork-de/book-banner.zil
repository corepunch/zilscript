;"The title, subtitle, credit, and release are one transcript block."
<ROUTINE V-VERSION ()
	<TELL ,BOOK-TITLE CR ,BOOK-SUBTITLE CR>
	<COND (,BOOK-CREDIT <TELL "Copyright © " N ,BOOK-YEAR " " ,BOOK-CREDIT CR>)
	      (T <TELL "Inoffizielles Fan-Abenteuer, " N ,BOOK-YEAR CR>)>
	<TELL "Ausgabe " N ,RELEASEID CR>>
