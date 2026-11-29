;"The title, subtitle, credit, and release are one transcript block."
<ROUTINE V-VERSION ()
	<TELL ,BOOK-TITLE CR ,BOOK-SUBTITLE CR>
	<COND (,BOOK-CREDIT <TELL "Copyright © " N ,BOOK-YEAR " " ,BOOK-CREDIT CR>)
	      (T <TELL "Unofficial fan adventure, " N ,BOOK-YEAR CR>)>
	<TELL "Release " N ,RELEASEID CR>>
