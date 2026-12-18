obj
	AAKAS
		name = "Anti-Akatsuki Suit"
		worn = 0
		icon = 'AAKAS.dmi'
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'AAKAS.dmi'//temp icon
				//	usr.overlays -= 'AAKAS2.dmi'
				//	usr.overlays -= 'AAKAS3.dmi'
				//	usr.overlays -= 'AAKAS4.dmi'
				//	usr.overlays -= 'AAKAS5.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.bandanat = 0
			else
				switch(input("What akatsuki suit style would you like?","Akatsuki suit style picker")in list("Normal"))
					if("Normal")
						src.worn = 1
						usr.overlays += 'AAKAS.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 1


mob/AA/verb/Leader(mob/M in world)
	set category="Oranization"
	set name="AA Leader"
	if(M.Village=="None")
		M.Village="Anti-Akatsuki"
		M.rank="Anti Akatsuki Leader"
		var/obj/AAKAS/S = new()
		S.loc=M
		M.leafS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.missingninjaS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=1
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
		M.cap = Ocap
		M.akatsukimember=0
		M.AA=1

mob/var/AA
mob/AA/verb/InviteA(mob/M in world)
	set category="Oranization"
	set name="AA Invite"
	if(M.Village=="None")
		M.Village="Anti-Akatsuki"
		M.rank="Anti Akatsuki Member"
		var/obj/AAKAS/S = new()
		S.loc=M
		M.leafS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.missingninjaS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=1
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
		M.cap = Ocap
		M.akatsukimember=0
		M.AA=1
