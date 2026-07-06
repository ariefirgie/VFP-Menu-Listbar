FUNCTION GetRoleByNo(tcAlias, tcNoList)
	*GetRoleByNo("curoleuser", "1")
	*GetRoleByNo("curoleuser", "1,2")
	*GetRoleByNo("curoleuser", "1,3")
	*GetRoleByNo("curoleuser", "1,2,3,4")
	*GetRoleByNo("curoleuser", "2,4,7,9")
	* "ADMIN"
	* "ADMIN,KASIR"
	* "ADMIN,SUPERVISOR"
	* "ADMIN,KASIR,SUPERVISOR,MANAGER"	

	LOCAL lcAlias, lcNoList, lcResult, lnOldArea
	LOCAL lnRecNo, lcNo

	lcAlias  = IIF(EMPTY(tcAlias), "curoleuser", tcAlias)
	lcNoList = "," + STRTRAN(ALLTRIM(tcNoList), " ", "") + ","
	lcResult = ""

	IF !USED(lcAlias)
		RETURN ""
	ENDIF

	lnOldArea = SELECT()
	SELECT (lcAlias)
	GO TOP

	SCAN
		lnRecNo = RECNO()
		lcNo = "," + TRANSFORM(lnRecNo) + ","

		IF lcNo $ lcNoList
			lcResult = lcResult + IIF(EMPTY(lcResult), "", ",") + ;
				UPPER(ALLTRIM(&lcAlias..role_name))
		ENDIF
	ENDSCAN

	SELECT (lnOldArea)
	RETURN lcResult
ENDFUNC

PROCEDURE OpenMstProvinsi(tcGroup, tcItem)
	MESSAGEBOX("Jalankan Modul : " + tcGroup + " - " + tcItem)
ENDPROC
