obj
	ky1
		icon='kyuubi12.dmi'
		icon_state="3,1"
		density=1
		pixel_x=3
		pixel_y=1
		name="2"
obj
	ky2
		icon='kyuubi12.dmi'
		icon_state="2,2"
		density=1
		pixel_x=2
		pixel_y=2
		name="2"
obj
	ky3
		icon='kyuubi12.dmi'
		icon_state="3,2"
		density=1
		pixel_x=3
		pixel_y=2
		name="2"
obj
	ky4
		icon='kyuubi12.dmi'
		icon_state="0,2"
		density=1
		pixel_y=2
		pixel_x=0
		name="2"
obj
	ky5
		icon='Kyuubi12.dmi'
		icon_state="1,2"
		density=1
		pixel_x=1
		pixel_y=2
		name="2"
obj
	ky6
		icon='Kyuubi12.dmi'
		icon_state="0,0"
		density=1
		pixel_x=0
		pixel_y=0
		name="2"
obj
	ky7
		icon='Kyuubi12.dmi'
		icon_state="1,0"
		density=1
		pixel_x=1
		pixel_y=0
		name="2"
obj
	ky8
		icon='Kyuubi12.dmi'
		icon_state="2,0"
		density=1
		pixel_x=2
		pixel_y=0
		name="2"
obj
	ky9
		icon='Kyuubi12.dmi'
		icon_state="3,0"
		density=1
		pixel_x=3
		pixel_y=0
		name="2"
obj
	ky10
		icon='Kyuubi12.dmi'
		icon_state="4,0"
		density=1
		pixel_x=4
		pixel_y=0
		name="2"
obj
	ky11
		icon='Kyuubi12.dmi'
		icon_state="5,0"
		density=1
		pixel_x=5
		pixel_y=0
		name="2"
obj
	ky12
		icon='Kyuubi12.dmi'
		icon_state="0,1"
		density=1
		pixel_x=0
		pixel_y=1
		name="2"
obj
	ky12
		icon='Kyuubi12.dmi'
		icon_state="1,1"
		density=1
		pixel_x=1
		pixel_y=1
		name="2"
obj
	ky13
		icon='Kyuubi12.dmi'
		icon_state="4,1"
		density=1
		pixel_x=4
		pixel_y=1
		name="2"
obj
	ky14
		icon='Kyuubi12.dmi'
		icon_state="5,1"
		density=1
		pixel_x=5
		pixel_y=1
		name="2"
obj
	ky15
		icon='Kyuubi12.dmi'
		icon_state="0,2"
		density=1
		pixel_x=0
		pixel_y=2
		name="2"
obj
	ky16
		icon='Kyuubi12.dmi'
		icon_state="1,2"
		density=1
		pixel_x=1
		pixel_y=2
		name="2"
obj
	ky17
		icon='Kyuubi12.dmi'
		icon_state="4,2"
		density=1
		pixel_x=4
		pixel_y=2
		name="2"
obj
	ky18
		icon='Kyuubi12.dmi'
		icon_state="5,2"
		density=1
		pixel_x=5
		pixel_y=2
		name="2"
obj
	ky19
		icon='Kyuubi12.dmi'
		icon_state="0,3"
		density=1
		pixel_x=0
		pixel_y=3
		name="2"
obj
	ky20
		icon='Kyuubi12.dmi'
		icon_state="1,3"
		density=1
		pixel_x=1
		pixel_y=3
		name="2"
obj
	ky21
		icon='Kyuubi12.dmi'
		icon_state="2,3"
		density=1
		pixel_x=2
		pixel_y=3
		name="2"
obj
	ky22
		icon='Kyuubi12.dmi'
		icon_state="3,3"
		density=1
		pixel_x=3
		pixel_y=3
		name="2"
obj
	ky23
		icon='Kyuubi12.dmi'
		icon_state="4,3"
		density=1
		pixel_x=4
		pixel_y=3
		name="2"
obj
	ky24
		icon='Kyuubi12.dmi'
		icon_state="5,3"
		density=1
		pixel_x=5
		pixel_y=3
		name="2"
obj
	ky25
		icon='Kyuubi12.dmi'
		icon_state="2,1"
		density=1
		pixel_x=2
		pixel_y=1
		name="2"


mob
	KyuubiR
		icon='Kyuubi12.dmi'
		icon_state="2,1"
		density=1
		layer=FLY_LAYER

		Bump(atom/M)
			if(istype(M,/mob/)) // If they run into the player
				if(M == owner)
					src.loc=M.loc
					return
				if(src.firing)
					return
				if(src.Kaiten||src.sphere)
					return
				else
					var/mob/P = M
					var/Damage = src.tai/1.4
					P.health -= Damage // Takes the players health
					view() << "The [src] attacks [M] for [Damage]!"
					P.Death(src)
					src.firing = 1
					sleep(5)
					src.firing = 0
		New()
			..()
			overlays+=/obj/ky1
			overlays+=/obj/ky2
			overlays+=/obj/ky3
			overlays+=/obj/ky4
			overlays+=/obj/ky5
			overlays+=/obj/ky6
			overlays+=/obj/ky7
			overlays+=/obj/ky8
			overlays+=/obj/ky9
			overlays+=/obj/ky10
			overlays+=/obj/ky11
			overlays+=/obj/ky12
			overlays+=/obj/ky13
			overlays+=/obj/ky14
			overlays+=/obj/ky15
			overlays+=/obj/ky16
			overlays+=/obj/ky17
			overlays+=/obj/ky18
			overlays+=/obj/ky19
			overlays+=/obj/ky20
			overlays+=/obj/ky21
			overlays+=/obj/ky22
			overlays+=/obj/ky23
			overlays+=/obj/ky24

			..()
		verb/Ride()
			set src in oview(2)
			set category="Staff"
			for(var/mob/KyuubiR/G in oview(1,usr))
				if(G.owner==usr)
					if(!usr.ride&&!G.ride)
						usr.ride=1
						if(G)
							G.ride=1
						usr.Frozen=1
					else
						usr.ride=0
						usr.Frozen=0
						if(G)
							G.ride=0
		Move()
			..()
			var/mob/O = src.owner
			if(O.ride&&src.ride)
				O.loc=src.loc
				O.dir=src.dir
				O.y+=2


obj/Kyuubi_Summoning_Scroll
	icon = 'scrolls.dmi'
	icon_state = "bee"
	verb/Summon_Dogs()
		usr.Handseals()
		if(usr.firing)
			return
		if(!usr.handseals)
			return
		if(usr.chakra >= 40000)
			usr.firing=1
			usr.Dogup()
			usr.Summoneffect()
			view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Kuchiyose No Jutsu!"
			usr.randomdog()
			sleep(60)
			usr.firing=0
		else usr <<"You aren't good enough to summon!"
	verb/Get()
		set src in oview(1)
		src.loc = usr
		usr<<"You picked up a [src]"
	verb/Unsummon()
		for(var/mob/KyuubiR/B in world)
			if(B.owner==usr)
				usr.ride=0
				usr.kuchiyoseusing=0
				usr.Frozen=0
				del(B)
		for(var/mob/KyuubiR/B in world)
			if(B.owner==usr)
				usr.ride=0
				usr.Frozen=0
				usr.kuchiyoseusing=0
				del(B)

mob/proc
	randombee()
		if(usr.beesummoning>=50)
			if(usr.chakra>=10000&&usr.chakra<30000)
				src.firing = 1
				sleep(60)
				src.firing = 0
				var/mob/Medium_Bee/B = new()
				B.owner=src
				B.name = "Beetha"
				B.loc = locate(src.x, src.y - 1, src.z)
				B.tai = src.Mnin*5
				B.max_exp = 200
				B.exp = 1000
				src.kuchiyoseusing=1
				B.kuchiyose=1
				B.health = 150000
				src.chakra -= 10000
				return
			if(usr.chakra>=30000)
				src.firing = 1
				sleep(60)
				src.firing = 0
				var/mob/Bee/B = new()
				B.owner=src
				B.name = "Beetha"
				B.loc = locate(src.x, src.y - 1, src.z)
				B.tai = src.Mnin*10
				B.max_exp = 200
				src.kuchiyoseusing=1
				B.kuchiyose=1
				B.exp = 1000
				B.health = 500000
				src.chakra -= 10000
				return
		else
			usr.random=rand(1,4)
			if(usr.random==1)
				if(usr.chakra>=10000&&usr.chakra<30000)
					src.firing = 1
					sleep(60)
					src.firing = 0
					var/mob/Medium_Bee/B = new()
					B.owner=src
					B.kuchiyose=1
					B.name = "Beetha"
					B.loc = locate(src.x, src.y - 1, src.z)
					B.tai = src.Mnin*5
					B.max_exp = 200
					B.exp = 1000
					src.kuchiyoseusing=1
					B.health = 150000
					src.chakra -= 10000
					return
				if(usr.chakra>=30000)
					src.firing = 1
					sleep(60)
					src.firing = 0
					var/mob/Bee/B = new()
					B.owner=src
					B.name = "Beetha"
					B.loc = locate(src.x, src.y - 1, src.z)
					B.tai = src.Mnin*10
					B.max_exp = 200
					B.kuchiyose=1
					src.kuchiyoseusing=1
					B.exp = 1000
					B.health = 500000
					src.chakra -= 10000
					return
/*			else
				var/mob/failedbee/B = new()
				B.loc=usr.loc
				B.y-=1
				view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Oops.."
				sleep(50)
				del(B)*/

mob/proc
	randomdog()
		if(usr.dogsummoning>=50)
			if(usr.chakra>=10000&&usr.chakra<30000)
				src.firing = 1
				sleep(60)
				src.firing = 0
				var/mob/KyuubiR/B = new()
				B.SDowner=src
				B.name = "Kyuubi"
				B.loc = locate(src.x, src.y - 1, src.z)
				B.tai = src.Mnin*5
				B.max_exp = 200
				B.exp = 1000
				src.kuchiyoseusing=1
				B.kuchiyose=1
				B.health = 150000
				src.chakra -= 10000
				return
			if(usr.chakra>=30000)
				src.firing = 1
				sleep(60)
				src.firing = 0
				var/mob/KyuubiR/B = new()
				B.SDowner=src
				B.name = "Kyuubi"
				B.loc = locate(src.x, src.y - 1, src.z)
				B.tai = src.Mnin*10
				B.max_exp = 200
				src.kuchiyoseusing=1
				B.kuchiyose=1
				B.exp = 1000
				B.health = 500000
				src.chakra -= 10000
				return
		else
			usr.random=rand(1,4)
			if(usr.random==1)
				if(usr.chakra>=10000&&usr.chakra<30000)
					src.firing = 1
					sleep(60)
					src.firing = 0
					var/mob/KyuubiR/B = new()
					B.SDowner=src
					B.kuchiyose=1
					B.name = "Kyuubi"
					B.loc = locate(src.x, src.y - 1, src.z)
					B.tai = src.Mnin*5
					B.max_exp = 200
					B.exp = 1000
					src.kuchiyoseusing=1
					B.health = 150000
					src.chakra -= 10000
					return
				if(usr.chakra>=30000)
					src.firing = 1
					sleep(60)
					src.firing = 0
					var/mob/KyuubiR/B = new()
					B.SDowner=src
					B.name = "Kyuubi"
					B.loc = locate(src.x, src.y - 1, src.z)
					B.tai = src.Mnin*10
					B.max_exp = 200
					B.kuchiyose=1
					src.kuchiyoseusing=1
					B.exp = 1000
					B.health = 500000
					src.chakra -= 10000
					return
/*			else
				var/mob/failedbee/B = new()
				B.loc=usr.loc
				B.y-=1
				view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Oops.."
				sleep(50)
				del(B)
*/
obj/Bee_Summoning_Scroll
	icon = 'scrolls.dmi'
	icon_state = "bee"
	verb/Summon_Bee()
		usr.Handseals()
		if(usr.firing)
			return
		if(!usr.handseals)
			return
		if(usr.chakra >= 10000)
			usr.firing=1
			usr.beeup()
			usr.Summoneffect()
			view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Kuchiyose No Jutsu!"
			usr.randombee()
			sleep(60)
			usr.firing=0
		else usr <<"You aren't good enough to summon!"
	verb/Get()
		set src in oview(1)
		src.loc = usr
		usr<<"You picked up a [src]"
	verb/Unsummon()
		for(var/mob/Bee/B in world)
			if(B.owner==usr)
				usr.ride=0
				usr.kuchiyoseusing=0
				usr.Frozen=0
				del(B)
		for(var/mob/Medium_Bee/B in world)
			if(B.owner==usr)
				usr.ride=0
				usr.Frozen=0
				usr.kuchiyoseusing=0
				del(B)

mob/proc/beeup()
	var/chance=rand(1,9)
	if(chance==1)
		usr.beesummoning+=1
		usr <<"<font color=green>Your Bee summoning ability went up by 1!"
	else
		return
mob/proc/Dogup()
	var/chance=rand(1,3)
	if(chance==1)
		usr.dogsummoning+=1
		usr <<"<font color=green>Your Kyuubi summoning ability went up by 1!"
	else
		return



turf/Click()
	for(var/mob/Medium_Bee/M in view())
		if(M.owner==usr)
			walk_towards(M,src)
	..()
mob/Click()
	for(var/mob/Medium_Bee/M in view())
		if(M.owner==usr)
			walk_towards(M,src)

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////Bee////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


mob
	Bee
		icon='beetha1.dmi'
		icon_state="2"
		density=1
		layer=FLY_LAYER

		Bump(atom/M)
			if(istype(M,/mob/)) // If they run into the player
				if(M == owner)
					src.loc=M.loc
					return
				if(src.firing)
					return
				if(src.Kaiten||src.sphere)
					return
				else
					var/mob/P = M
					var/Damage = src.tai/1.4
					P.health -= Damage // Takes the players health
					view() << "The [src] attacks [M] for [Damage]!"
					P.Death(src)
					src.firing = 1
					sleep(7)
					src.firing = 0
		New()
			..()
			overlays+=/obj/bpart2
			overlays+=/obj/bpart3
			overlays+=/obj/bpart4
			overlays+=/obj/bpart5

			..()
		verb/Ride()
			set src in oview(1)
			set category="Summon"
			for(var/mob/Bee/G in oview(1,usr))
				if(G.owner==usr)
					if(!usr.ride&&!G.ride)
						usr.ride=1
						if(G)
							G.ride=1
						usr.Frozen=1
					else
						usr.ride=0
						usr.Frozen=0
						if(G)
							G.ride=0
		Move()
			..()
			var/mob/O = src.owner
			if(O.ride&&src.ride)
				O.loc=src.loc
				O.dir=src.dir
				O.y+=1

obj
	bpart2
		icon='beetha1.dmi'
		icon_state="1"
		density=1
		pixel_y=32
		name="2"
obj
	bpart3
		icon='beetha1.dmi'
		icon_state="3"
		density=1
		pixel_y=-32
		name="3"
obj
	bpart4
		icon='beetha1.dmi'
		icon_state="4"
		density=1
		pixel_x=32
		name="4"
obj
	bpart5
		icon='beetha1.dmi'
		icon_state="5"
		pixel_x=-32
		density=1
		name="5"


mob
	Medium_Bee
		icon='medium bee.dmi'
		icon_state="2"
		density=1

		layer=FLY_LAYER
		Bump(atom/M)
			if(istype(M,/mob/)) // If they run into the player
				if(M == owner||firing == 1)
					return
				if(src.Kaiten||src.sphere)
					return
				else
					var/mob/P = M
					var/Damage = src.tai/1.4
					P.health -= Damage // Takes the players health
					view() << "The [src] attacks [M] for [Damage]!"
					P.Death(src)
					src.firing = 1
					sleep(5)
					src.firing = 0
		New()
			..()

			overlays+=/obj/mbee2
			overlays+=/obj/mbee3
			overlays+=/obj/mbee4
			overlays+=/obj/mbee5
			..()
obj
	mbee2
		icon='beetha1.dmi'
		icon_state="1"
		density=1
		pixel_y=32
		name="2"
obj
	mbee3
		icon='beetha1.dmi'
		icon_state="3"
		density=1
		pixel_y=-32
		name="3"
obj
	mbee4
		icon='beetha1.dmi'
		icon_state="4"
		density=1
		pixel_x=32
		name="4"
obj
	mbee5
		icon='beetha1.dmi'
		icon_state="5"
		pixel_x=-32
		density=1
		name="5"





////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////Pein/////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


/*
mob/pein
	verb
		Rinnegan()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays+='rinnegan.dmi'
				usr.overlays += 'sharingan.dmi'
				view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>"
				view()<<"[usr]'s pupils dialate to form the Rin'negan"
				usr.rinnegan=1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.hengeN+=101
				sleep(15)
				usr.overlays-='rinnegan.dmi'
				usr.verbs += new /mob/pein/verb/DoppleGanger()
				usr.verbs += new /mob/pein/verb/Track()
				usr.verbs += new /mob/pein/verb/Assasinate()
				usr.verbs += new /mob/pein/verb/Transform()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.verbs -= new /mob/pein/verb/DoppleGanger()

		DoppleGanger(mob/M in world)
			set name = "Dopple Ganger"
			set desc = "Create a clone that can attack"
			set category = "Rin'negan"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Kaiten||usr.counter)
				return
			if(!usr.handseals)
				return
			if(DbunshinN >= 50)
				usr.firing = 1
				view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FFFF00>.</FONT><FONT COLOR=#FFF400>.</FONT><FONT COLOR=#FFEA00>.</FONT><FONT COLOR=#FFDF00>.</FONT><FONT COLOR=#FFD400>.</FONT><FONT COLOR=#FFCA00>.</FONT><FONT COLOR=#FFBF00>.</FONT><FONT COLOR=#FFB500>.</FONT><FONT COLOR=#FFAA00>.</FONT><FONT COLOR=#FF9F00>.</FONT><FONT COLOR=#FF9500>.</FONT><FONT COLOR=#FF8A00> </FONT><FONT COLOR=#FF8000>B</FONT><FONT COLOR=#FF7500>O</FONT><FONT COLOR=#FF6A00>D</FONT><FONT COLOR=#FF6000>Y</FONT><FONT COLOR=#FF5500> </FONT><FONT COLOR=#FF4A00>D</FONT><FONT COLOR=#FF4000>O</FONT><FONT COLOR=#FF3500>U</FONT><FONT COLOR=#FF2A00>B</FONT><FONT COLOR=#FF2000>L</FONT><FONT COLOR=#FF1500>E</FONT><FONT COLOR=#FF0B00>!</FONT><FONT COLOR=#FF0000>!</FONT>"
				var/mob/npcs/Bunshin/D = new /mob/npcs/DBunshin
				usr.DbunshinN += 1
				usr.bunshin += 4
				if(D)
					D.Clan = "[M.Clan]"
					D.Village = "[M.Village]"
					D.name = "([M.name])"
					D.original = usr
					D.icon = M.icon
					D.verbs += M.verbs
					D.overlays += M.overlays
					D.loc = locate(usr.x-1, usr.y, usr.z)
					flick("smoke2",D)
					D.max_exp = 2
					D.exp = 2
					D.tai = M.tai*2
					D.nin = M.nin*2
					D.gen = M.gen*2
					D.health = M.maxhealth
			else
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FFFF00>.</FONT><FONT COLOR=#FFF400>.</FONT><FONT COLOR=#FFEA00>.</FONT><FONT COLOR=#FFDF00>.</FONT><FONT COLOR=#FFD400>.</FONT><FONT COLOR=#FFCA00>.</FONT><FONT COLOR=#FFBF00>.</FONT><FONT COLOR=#FFB500>.</FONT><FONT COLOR=#FFAA00>.</FONT><FONT COLOR=#FF9F00>.</FONT><FONT COLOR=#FF9500>.</FONT><FONT COLOR=#FF8A00> </FONT><FONT COLOR=#FF8000>B</FONT><FONT COLOR=#FF7500>O</FONT><FONT COLOR=#FF6A00>D</FONT><FONT COLOR=#FF6000>Y</FONT><FONT COLOR=#FF5500> </FONT><FONT COLOR=#FF4A00>D</FONT><FONT COLOR=#FF4000>O</FONT><FONT COLOR=#FF3500>U</FONT><FONT COLOR=#FF2A00>B</FONT><FONT COLOR=#FF2000>L</FONT><FONT COLOR=#FF1500>E</FONT><FONT COLOR=#FF0B00>!</FONT><FONT COLOR=#FF0000>!</FONT>"
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/Bunshin/J = new /mob/npcs/DBunshin
					usr.DbunshinN += 1
					usr.bunshin += 2
					sleep(5)
					if(J)
						J.Clan = "[M.Clan]"
						J.Clan2="[M.Clan2]"
						J.Element="[M.Element]"
						J.Village = "[M.Village]"
						J.name = "([M.name])"
						J.original = usr
						J.icon = M.icon
						J.verbs += M.verbs
						J.overlays += M.overlays
						J.loc = locate(usr.x-1, usr.y, usr.z)
						flick("smoke2",J)
						J.max_exp = 2
						J.exp = 2
						J.tai = M.Mtai/2
						J.health = M.health/2
						J.Wfight = 0
					sleep(14)
					usr.firing=0
					usr.chakra -= 15
					usr.Mnin+=rand(1,25)
					usr.nin=usr.Mnin
					usr.Skills()
					usr<<"<font color = blue>Your ninjutsu increased!"
					sleep(500)
					del(J)

		Track(mob/M in view())
			set name = "Track"
			set category = "Double"
			for(var/mob/npcs/DBunshin/D in oview())
				if(D.original == usr)
					walk_towards(D,M)
			for(var/mob/npcs/DBunshin/J in oview())
				if(J.original == usr)
					walk_towards(J,M)


		Assasinate()
			set name = "Assasinate"
			set category = "Double"
			for(var/mob/npcs/DBunshin/D in oview())
				if(D.original == usr&&D.Wfight == 0)
					D.Wfight = 1
					usr<<"Your Double will now attack anything it bumps into."
					return
				else if(D.original == usr&&D.Wfight == 1)
					usr<<"Your Double will no longer attack anything."
					D.Wfight = 0
					return
				else
					usr<<"This is not your Double!"
					return
			for(var/mob/npcs/DBunshin/J in oview())
				if(J.original == usr&&J.Wfight == 0)
					J.Wfight = 1
					usr<<"Your Double will now attack anything it bumps into."
					return
				else if(J.original == usr&&J.Wfight == 1)
					usr<<"Your Double will no longer attack anything."
					J.Wfight = 0
					return
				else
					usr<<"This is not your Double!"
					return

mob/pein
	verb
		Transform(mob/M in oview(usr))
			set category = "Rin'negan"
			set name = "Control Body"
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			else
				view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: MWHUAHAHAHA!"
				usr.firing = 1
				usr.move = 0
				usr.chakra -= 10
				usr.Transform += 1
				usr.Chakragain()
				usr.firing = 0
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.icon = M.icon
				flick("smoke2",usr)
				usr.overlays += M.overlays
				usr.Clan2 = "[M.Clan2]"
				usr.Clan = "[M.Clan]"
				usr.Element="[M.Element]"
				usr.Village = "[M.Village]"

	for(var/mob/npcs/DBunshin/D in world)
		if(D.original == usr)
			if(D.Frozen)
				D.Frozen = 0
				walk_towards(D,src)
				D.moving=1
				sleep(600)
				D.Frozen=1
				D.moving =0
			else
				walk_towards(D,src)


*/


mob/Chibi
	verb
		SoulSteal()
			set category = "Ninjutsu"
			set name = "Soul Steal"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 500)
				usr << "Not enough chakra!"
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(!usr.handseals)
				return
			for(var/mob/M in oview(1))
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(M)
					if(usr.dir==NORTH)
						M.dir=SOUTH
					if(usr.dir==WEST)
						M.dir=EAST
					if(usr.dir==SOUTH)
						M.dir=NORTH
					if(usr.dir==EAST)
						M.dir=WEST
				view()<<output("<font size = 1><font color = green>[usr] Says: I am the Death Reaper's Minion. I have come to take your soul!","chat")
				M.froze = 1
				M.Frozen = 1
				usr.haschibisoulsteal += 1
				sleep(5)
				flick('deathgod2.dmi',M)
				sleep(30)
				M.health = 0
				M.Death(usr)
				M.froze = 0
				M.Frozen = 0
				world<<"<B><font color=red>[M] have died from [usr] Stealing thier soul!!"
obj
	MangekyouKakashi1
		icon = 'MangekyouKakashi.dmi'
		pixel_x = 32
		pixel_y = 32

mob/hatake
	verb
		Use_Sharingan()
			if(usr.HShar == 0)
				set category = "Doujutsu"
				set name = "Use Sharingan"
				usr.tai=usr.tai*4
				usr.nin=usr.nin*4
				usr.gen=usr.gen*4
				usr.verbs += /mob/hatake/verb/Anticipate
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.ST=1
				usr.HShar=1
				usr.icon = 'hatake sharingan.dmi'
				usr.inspecialstate = 1
				usr.hashatakesharingan += 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr] <font color=green>Says: <FONT COLOR=#7F0000>S</FONT><FONT COLOR=#9F4040>h</FONT><FONT COLOR=#BF8080>a</FONT><FONT COLOR=#DFBFBF>r</FONT><FONT COLOR=#FFFFFF>i</FONT><FONT COLOR=#FFFFFF>n</FONT><FONT COLOR=#DFBFBF>g</FONT><FONT COLOR=#BF8080>a</FONT><FONT COLOR=#9F4040>n</FONT><FONT COLOR=#7F0000>!</FONT>","chat")
				view()<<output("[usr] uncovers eye","chat")
				usr.overlays += /obj/Sharingan3_2
				sleep(15)
				usr.overlays -= /obj/Sharingan3_2
				usr.overlays -= /obj/Sharingan3_2
				return
			if(usr.HShar == 1&&usr.HMs == 1)
				usr.tai=usr.tai*2
				usr.nin=usr.nin*2
				usr.gen=usr.gen*2
				usr.verbs += /mob/hatake/verb/Warp
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.HShar=2
				usr.icon = 'hatake sharingan.dmi'
				usr.HMs=0
				usr.inspecialstate = 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr] <font color=green>Says: <FONT COLOR=#7F0000>M</FONT><FONT COLOR=#990000>A</FONT><FONT COLOR=#B20000>N</FONT><FONT COLOR=#CC0000>G</FONT><FONT COLOR=#E50000>E</FONT><FONT COLOR=#FF0000>K</FONT><FONT COLOR=#FF0000>Y</FONT><FONT COLOR=#E50000>O</FONT><FONT COLOR=#CC0000>U</FONT><FONT COLOR=#B20000>!</FONT><FONT COLOR=#990000>!</FONT><FONT COLOR=#7F0000>!</FONT>","chat")
				view()<<output("[usr]'s Sharingan Dialates to Mangekyou","chat")
				usr.overlays += /obj/MangekyouKakashi1
				sleep(15)
				usr.overlays -= /obj/MangekyouKakashi1
				usr.overlays -= /obj/MangekyouKakashi1
				if(usr.blindnessing >=26)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=42)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=74)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=95)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=118)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=142)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=175)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=188)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=208)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 1
					usr.Blindness_Stage2_Part_2()
				if(usr.blindnessing >=217)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 1
					usr.Blindness_Stage2_Part_3()
				if(usr.blindnessing >=241)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 1
					usr.Blindness_Stage2_Part_4()
				if(usr.blindnessing >=266)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 0
					usr.msblindstage2part5 = 1
					usr.Blindness_Stage2_Part_5()
				if(usr.blindnessing >=297)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 0
					usr.msblindstage2part5 = 0
					usr.msblindstage2part6 = 1
					usr.Blindness_Stage2_Part_6()
				if(usr.blindnessing >=308)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 0
					usr.msblindstage2part5 = 0
					usr.msblindstage2part6 = 0
					usr.msblindstage2part7 = 1
					usr.Blindness_Stage2_Part_7()
				return
			else if(usr.HMs == 0)
				usr<<"Covers Eye Up"
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.icon  = usr.Oicon
				usr.inspecialstate = 0
				usr.verbs -= /mob/hatake/verb/Anticipate
				usr.verbs -= /mob/hatake/verb/Warp
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.HShar=0
				return

mob/hatake
	verb
		Hatake_Mangekyou()
			if(usr.HMs == 0)
				set category = "Doujutsu"
				set name = "Mangekyou"
				usr.HMs=1
				usr.hashatakemangekyousharingan += 1
				usr<<"Now Use Sharingan"
				sleep(15)
				usr.HMs=0
			else
				return
obj
	Kamui
		icon = 'Kamui.dmi'
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					walk_towards(M,M)
					return
				if(M.Parmor)
					var/mob/O = src.Gowner
					M.armorhitrate += 1000000
					M.health = 0
					walk_towards(M,M)
					M.Death(O)
					return
				if(M.Sarmor)
					var/mob/O = src.Gowner
					M.armorhitrate += 1000000
					M.health = 0
					walk_towards(M,M)
					M.Death(O)
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.health = 0
					walk_towards(M,M)
					M.Death(O)
					return
mob/hatake
	verb
		Warp()
			set category = "Doujutsu"
			set name = "Kamui"
			set desc = "Kamui: Dark Hole"
			if(usr.inkamuiuse)
				usr << "Your left eye can only handle 1 Kamui at a time!"
				return
			if(!usr.usingkamui)
				usr.usingkamui = 1
				usr.inkamuiuse = 1
				usr << "Double Click where you want Kamui to appear!"


/*
mob/hatake
	verb
		Warp(mob/M in oview(4))
			set category = "Doujutsu"
			set name = "Kamui"
			if(usr.inamause)
				usr<<"Your left eye can only handle 1 Kamui use at a time!!!"
				return
			if(M.immortal)
				view()<<output("<font size=1><font face=verdana><font color=white><b>[usr] <font color=green>Says: <FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#F91111>.</FONT><FONT COLOR=#F32323>K</FONT><FONT COLOR=#EE3434>a</FONT><FONT COLOR=#E84545>m</FONT><FONT COLOR=#E25757>u</FONT><FONT COLOR=#DC6868>i</FONT><FONT COLOR=#D67A7A>!</FONT><FONT COLOR=#D08B8B>!</FONT><FONT COLOR=#CB9C9C>!</FONT><FONT COLOR=#C5AEAE>!</FONT><FONT COLOR=#BFBFBF>!</FONT>","chat")
				usr.overlays += 'HMangekyou.dmi'
				sleep(15)
				usr.overlays -= 'HMangekyou.dmi'
				usr.hashatakewarp += 1
				usr.inamause = 1
				flick('Kamui.dmi',M)
				sleep(600)
				usr.inamause = 0
				return
			if(M.Parmor)
				M.armorhitrate += 6
				view()<<output("<font size=1><font face=verdana><font color=white><b>[usr] <font color=green>Says: <FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#F91111>.</FONT><FONT COLOR=#F32323>K</FONT><FONT COLOR=#EE3434>a</FONT><FONT COLOR=#E84545>m</FONT><FONT COLOR=#E25757>u</FONT><FONT COLOR=#DC6868>i</FONT><FONT COLOR=#D67A7A>!</FONT><FONT COLOR=#D08B8B>!</FONT><FONT COLOR=#CB9C9C>!</FONT><FONT COLOR=#C5AEAE>!</FONT><FONT COLOR=#BFBFBF>!</FONT>","chat")
				usr.overlays += 'HMangekyou.dmi'
				sleep(15)
				usr.overlays -= 'HMangekyou.dmi'
				usr.hashatakewarp += 1
				usr.inamause = 1
				flick('Kamui.dmi',M)
				sleep(600)
				usr.inamause = 0
				return
			if(M.Sarmor)
				M.armorhitrate += 6
				view()<<output("<font size=1><font face=verdana><font color=white><b>[usr] <font color=green>Says: <FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#F91111>.</FONT><FONT COLOR=#F32323>K</FONT><FONT COLOR=#EE3434>a</FONT><FONT COLOR=#E84545>m</FONT><FONT COLOR=#E25757>u</FONT><FONT COLOR=#DC6868>i</FONT><FONT COLOR=#D67A7A>!</FONT><FONT COLOR=#D08B8B>!</FONT><FONT COLOR=#CB9C9C>!</FONT><FONT COLOR=#C5AEAE>!</FONT><FONT COLOR=#BFBFBF>!</FONT>","chat")
				usr.overlays += 'HMangekyou.dmi'
				sleep(15)
				usr.overlays -= 'HMangekyou.dmi'
				usr.hashatakewarp += 1
				usr.inamause = 1
				flick('Kamui.dmi',M)
				sleep(600)
				usr.inamause = 0
				return
			if(usr.maxhealth >= 1.00000e+005&&usr.Mchakra >= 1.00000e+005)
				view()<<output("<font size=1><font face=verdana><font color=white><b>[usr] <font color=green>Says: <FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#FF0000>.</FONT><FONT COLOR=#F91111>.</FONT><FONT COLOR=#F32323>K</FONT><FONT COLOR=#EE3434>a</FONT><FONT COLOR=#E84545>m</FONT><FONT COLOR=#E25757>u</FONT><FONT COLOR=#DC6868>i</FONT><FONT COLOR=#D67A7A>!</FONT><FONT COLOR=#D08B8B>!</FONT><FONT COLOR=#CB9C9C>!</FONT><FONT COLOR=#C5AEAE>!</FONT><FONT COLOR=#BFBFBF>!</FONT>","chat")
				usr.overlays += 'HMangekyou.dmi'
				sleep(15)
				usr.overlays -= 'HMangekyou.dmi'
				var/damage = round(usr.nin*1000)
				M.health -= damage
				usr.hashatakewarp += 1
				usr.inamause = 1
				usr.health = usr.maxhealth/damage
				M.health -= damage
				M.chakra -= damage
				flick('Kamui.dmi',M)
				view(usr)<<output("[M] has recieved [damage] damage from Kamui!!!","chat")
				usr<<"You feel the side effect of Kamui kick in!!!!"
				if(M.health <=0)
					flick('Kamui.dmi',M)
					sleep(15)
					M.Death(usr)
				sleep(600)
				usr.inamause = 0
			else
				view(usr)<<output("Your health and/or chakra is to low")
*/
mob/hatake
	verb
		NinDogs(mob/M in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Summon Nin-Dogs"
			usr.Handseals()
			if(usr.firing)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(M)
				if(M.froze)
					usr << "Their already froze.."
					return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			else // If the firing var isn't 1...
				M.overlays += 'HatakeDog.dmi'
				usr.hashatakenindogs += 1
				M<<"Your frozen by [usr]'s Dogs."
				usr<<"You froze [M] with your Dogs"
				var/Sleeptime = round(usr.gen/200)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#7F0000>S</FONT><FONT COLOR=#8F0000>U</FONT><FONT COLOR=#9F0000>M</FONT><FONT COLOR=#AF0000>M</FONT><FONT COLOR=#BF0000>O</FONT><FONT COLOR=#CF0000>N</FONT><FONT COLOR=#DF0000>I</FONT><FONT COLOR=#EF0000>N</FONT><FONT COLOR=#FF0000>G</FONT><FONT COLOR=#FF0000> </FONT><FONT COLOR=#EF0000>J</FONT><FONT COLOR=#DF0000>U</FONT><FONT COLOR=#CF0000>T</FONT><FONT COLOR=#BF0000>S</FONT><FONT COLOR=#AF0000>U</FONT><FONT COLOR=#9F0000>!</FONT><FONT COLOR=#8F0000>!</FONT><FONT COLOR=#7F0000>!</FONT>","chat")
				if(Sleeptime >= 100)
					Sleeptime = 100
					M.Frozen = 1
					M.froze = 1
					sleep(Sleeptime)
					if(M)
						M.Frozen=0
						M<<"You break away from [usr]'s Nin-Dogs."
						usr<<"[M] is free from your Nin-Dogs!"
						M.froze = 0
						M.overlays -= 'HatakeDog.dmi'
					sleep(8)
				else
					M.Frozen=1
					M.froze = 1
					sleep(Sleeptime)
					if(M)
						M.Frozen=0
						M<<output("You break away from [usr]'s Nin-Dogs.","chat")
						usr<<output("[M] is free from your Nin-Dogs!","chat")
						M.froze = 0
						M.overlays -= 'HatakeDog.dmi'
					sleep(8)
				sleep(100)
				if(M)
					M.froze=0

mob/hatake
	verb
		Anticipate() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Sharingan Focus"
			if(usr.firing)
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.counter==0)
				usr.counter=1
				usr.hashatakeanticipate += 1
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Let's GO!!","chat")
				usr.overlays += 'Anticipate.dmi'
				sleep(30)
				usr.counter=0
				usr.overlays -= 'Anticipate.dmi'
			else
				usr<<"Counter is already active."

mob/Hatake
	verb
		NinjaShadow()
			set popup_menu = 0
			set category = "Ninjutsu"
			set name = "Shadow Bend"
			usr.Handseals()
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.firing)
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.handseals)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			else
				var/list/O = usr.overlays.Copy()
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Shadow Bend no Jutsu!!","chat")
				usr.nin = usr.nin*2
				usr.icon = 'invis.dmi'
				usr.hashatakeninjashadow += 1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.SHarmor = 1
				usr.chakra -= 20
				usr.Chakragain()
				sleep(300)
				usr.nin = usr.Mnin
				usr<<output("You take down the Shadow No Jutsu.","chat")
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.SHarmor =0
mob/Hatake
	verb
		flashteleport(mob/M in world)
			set popup_menu = 0
			set category = "Ninjutsu"
			set name = "Hiraishin no jutsu"
			usr.Handseals()
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.firing)
				return
			if(!usr.handseals)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.chakra <= 1)
				usr<<"Not enough Chakra!"
				return
			if(M.z==2||M.z==10||M.z==13||M.z==15||M.z==16||M.z==17||M.z==18||M.z==20||M.z==25||M.z==28||M.z==29||M.z==30)
				usr<<"You can not teleport there."
				return
			else
				M << output("[usr] teleports next to you","chat")
				usr <<output( "You teleport next to [M]","chat")
				usr.loc = locate(M.x,M.y-1,M.z)
				usr.hashatakeflashteleport += 1


mob/uchi
	verb
		Counter() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Kyouten Chiten"
			set desc = "Magen Kyouten Chiten - Demonic Illusion Mirror Heaven and Earth Change"
			if(usr.firing)
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.counter==0)
				usr.counter=1
				usr.hassharingancounter += 1
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Magen Kyouten Chiten!!","chat")
				usr.overlays += /obj/Sharingan3_1
				usr.overlays += /obj/Sharingan3_2
				sleep(30)
				usr.counter=0
				usr.overlays -= /obj/Sharingan3_1
				usr.overlays -= /obj/Sharingan3_2
				usr.overlays -= /obj/Sharingan3_1
				usr.overlays -= /obj/Sharingan3_2
			else
				usr<<"Counter is already active."

mob/uchiha
	verb
		mangekyoustealleft(mob/M in oview(1)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Mangekyou Eye Steal(Left)"
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(M.captured)
				usr<<"They are captured"
				return
			if(M.caught)
				usr<<"They are captured"
				return
			if(M.inmangekyou)
				M.Frozen = 1
				usr.Frozen = 1
				usr.firing = 1
				M.firing = 1
				M<<output("[usr] hehehe i will take your left(eye) mangekyou then for your RIGHT EYE","chat")
				usr<<output("[usr] hehehe i will take your left(eye) mangekyou then for your RIGHT EYE","chat")
				sleep(50)
				M<<output("Itachi's Voice:[usr] must take your other eye for you to move again","chat")
				usr<<output("Itachi's Voice: you must take there other eye for you to move again","chat")
				M.overlays -= 'sharingan.dmi'
				M.overlays -= 'sharingan.dmi'
				M.overlays -= 'sharingan.dmi'
				M.overlays -= 'sharingan.dmi'
				M.icon = 'eye stolen left.dmi'
				M.Oicon = 'eye stolen left.dmi'
				M.overlays += 'eye right sharingan.dmi'
				usr.mseyeshave += 1
				M.msblindstage1part7 = 1
				M.Blindness_Stage1_Part_7()
				usr.verbs -= /mob/uchiha/verb/mangekyoustealleft
				usr.verbs += /mob/uchiha/verb/mangekyoustealright
				M.verbs -= /mob/uchiha/verb/Sharinganilluminate
				M.verbs -= /mob/uchiha/verb/Sharinganfreeze
				M.verbs -= /mob/uchiha/verb/Amateratsu
				M.verbs -= /mob/uchiha/verb/Tsukiyomi
				M.verbs -= /mob/uchiha/verb/Susanoo
				M.verbs -= /mob/uchiha/verb/Utakata
				M.verbs -= /mob/uchiha/verb/Sharingan
				M.verbs -= /mob/uchiha/verb/Sharingan_Revert
				return

mob/uchiha
	verb
		mangekyoustealright(mob/M in oview(1)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Mangekyou Eye Steal(Right)"
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(M.captured)
				usr<<"They are captured"
				return
			if(M.caught)
				usr<<"They are captured"
				return
			if(M.inmangekyou)
				M<<output("[usr] hehehe i toke both your mangekyou eyes now i shall achieve eternal mangekyou but ill let you see a little hehehe","chat")
				usr<<output("[usr] hehehe i toke both your mangekyou eyes now i shall achieve eternal mangekyou but ill let you see a little hehehe","chat")
				sleep(50)
				M<<output("Itachi's Voice:You can move again","chat")
				usr<<output("Itachi's Voice:You can move again","chat")
				M.Frozen = 0
				usr.Frozen = 0
				usr.firing = 0
				M.firing = 0
				M.overlays -= 'sharingan.dmi'
				M.overlays -= 'sharingan.dmi'
				M.overlays -= 'sharingan.dmi'
				M.overlays -= 'sharingan.dmi'
				M.icon = 'eye stolen both.dmi'
				M.Oicon = 'eye stolen both.dmi'
				usr.mseyeshave += 1
				M.msblindstage2part3 = 1
				M.Blindness_Stage2_Part_3()
				usr.verbs -= /mob/uchiha/verb/mangekyoustealright
				usr.verbs -= /mob/uchiha/verb/mangekyoustealleft
				usr.verbs -= /mob/uchiha/verb/Sharingan
				usr.verbs -= /mob/uchiha/verb/Sharingan_Revert
				usr.verbs += /mob/uchiha/verb/formeternalms
				M.verbs -= /mob/uchiha/verb/Sharinganilluminate
				M.verbs -= /mob/uchiha/verb/Sharinganfreeze
				M.verbs -= /mob/uchiha/verb/Amateratsu
				M.verbs -= /mob/uchiha/verb/Tsukiyomi
				M.verbs -= /mob/uchiha/verb/Susanoo
				M.verbs -= /mob/uchiha/verb/Utakata
				M.verbs -= /mob/uchi/verb/Counter
				M.verbs -= /mob/uchiha/verb/Sharingan_Revert
				M.SaveK()
				return

mob/uchiha
	verb
		formeternalms() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Form Eternal Mangekyou"
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.mseyeshave >= 2)
				usr.verbs -= /mob/uchiha/verb/mangekyoustealright
				usr.verbs -= /mob/uchiha/verb/mangekyoustealleft
				usr.verbs -= /mob/uchiha/verb/formeternalms
				usr.verbs -= /mob/uchiha/verb/MangekyouPrep
				usr.Clan = "Awakened Uchiha"
				usr.eternalms = 1
				usr.eternalms = 1
				usr.mseyeshave = 0
				usr.random = rand(1,6)
				if(random==1)
					usr.verbs += /mob/uchiha/verb/eternalmangekyou1
					usr.SaveK()
				if(random==2)
					usr.verbs += /mob/uchiha/verb/eternalmangekyou2
					usr.SaveK()
				if(random==3)
					usr.verbs += /mob/uchiha/verb/eternalmangekyou3
					usr.SaveK()
				if(random==4)
					usr.verbs += /mob/uchiha/verb/eternalmangekyou4
					usr.SaveK()
				if(random==5)
					usr.verbs += /mob/uchiha/verb/eternalmangekyou5
					usr.SaveK()
				if(random==6)
					usr.verbs += /mob/uchiha/verb/eternalmangekyou6
					usr.SaveK()
obj
	MangekyouEBrotherItachi1
		icon = 'MangekyouEBrotherItachi.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouEBrotherItachi2
		icon = 'MangekyouEBrotherItachi.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouEBrotherKakashi1
		icon = 'MangekyouEBrotherKakashi.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouEBrotherKakashi2
		icon = 'MangekyouEBrotherKakashi.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouECustom1_1
		icon = 'MangekyouECustom1.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouECustom1_2
		icon = 'MangekyouECustom1.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouECustom2_1
		icon = 'MangekyouECustom2.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouECustom2_2
		icon = 'MangekyouECustom2.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouEMadaraBrother1
		icon = 'MangekyouEMadaraBrother.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouEMadaraBrother2
		icon = 'MangekyouEMadaraBrother.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouEMadaraItachi1
		icon = 'MangekyouEMadaraItachi.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouEMadaraItachi2
		icon = 'MangekyouEMadaraItachi.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

mob/uchiha
	verb
		eternalmangekyou1()
			set name = "Eternal Mangekyou Sharingan"
			set category = "Doujutsu"
			if(!usr.ineternalms)
				usr.overlays += /obj/MangekyouEBrotherItachi1
				usr.overlays += /obj/MangekyouEBrotherItachi2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Eternal</FONT> <FONT COLOR=#FF8442>Mange</FONT><FONT COLOR=#FF8944>kyou</FONT> <FONT COLOR=#FF8D46>Shar</FONT><FONT COLOR=#FF9248>i</FONT><FONT COLOR=#FF9649>n</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Eternal Mangekyou Sharingan","chat")
				usr.ineternalms=1
				usr.see_invisible = 1
				usr.haseternalms += 1
				usr.inspecialstate = 1
				sleep(30)
				usr.overlays -= /obj/MangekyouEBrotherItachi1
				usr.overlays -= /obj/MangekyouEBrotherItachi2
				usr.overlays -= /obj/MangekyouEBrotherItachi1
				usr.overlays -= /obj/MangekyouEBrotherItachi2
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchi/verb/Counter
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.msblindstage1part1 = 0
				usr.msblindstage1part2 = 0
				usr.msblindstage1part3 = 0
				usr.msblindstage1part4 = 0
				usr.msblindstage1part5 = 0
				usr.msblindstage1part6 = 0
				usr.msblindstage1part7 = 0
				usr.msblindstage2part1 = 0
				usr.msblindstage2part2 = 0
				usr.msblindstage2part3 = 0
				usr.msblindstage2part4 = 0
				usr.msblindstage2part5 = 0
				usr.msblindstage2part6 = 0
				usr.msblindstage2part7 = 0
				usr.Blindingness_Healing()
			else if(usr.ineternalms)
				view()<<"Eyes dialate from Eternal Mangekyou Sharingan"
				usr.ineternalms=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.verbs -= /mob/uchi/verb/Counter
				usr.verbs -= /mob/uchiha/verb/Amateratsu
				usr.verbs -= /mob/uchiha/verb/Susanoo
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze

mob/uchiha
	verb
		eternalmangekyou2()
			set name = "Eternal Mangekyou Sharingan"
			set category = "Doujutsu"
			if(!usr.ineternalms)
				usr.overlays += /obj/MangekyouEBrotherKakashi1
				usr.overlays += /obj/MangekyouEBrotherKakashi2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Eternal</FONT> <FONT COLOR=#FF8442>Mange</FONT><FONT COLOR=#FF8944>kyou</FONT> <FONT COLOR=#FF8D46>Shar</FONT><FONT COLOR=#FF9248>i</FONT><FONT COLOR=#FF9649>n</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Eternal Mangekyou Sharingan","chat")
				usr.ineternalms=1
				usr.see_invisible = 1
				usr.haseternalms += 1
				usr.inspecialstate = 1
				sleep(30)
				usr.overlays -= /obj/MangekyouEBrotherKakashi1
				usr.overlays -= /obj/MangekyouEBrotherKakashi2
				usr.overlays -= /obj/MangekyouEBrotherKakashi1
				usr.overlays -= /obj/MangekyouEBrotherKakashi2
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/hatake/verb/Anticipate
				usr.verbs += /mob/hatake/verb/Warp
				usr.msblindstage1part1 = 0
				usr.msblindstage1part2 = 0
				usr.msblindstage1part3 = 0
				usr.msblindstage1part4 = 0
				usr.msblindstage1part5 = 0
				usr.msblindstage1part6 = 0
				usr.msblindstage1part7 = 0
				usr.msblindstage2part1 = 0
				usr.msblindstage2part2 = 0
				usr.msblindstage2part3 = 0
				usr.msblindstage2part4 = 0
				usr.msblindstage2part5 = 0
				usr.msblindstage2part6 = 0
				usr.msblindstage2part7 = 0
				usr.Blindingness_Healing()
			else if(usr.ineternalms)
				view()<<"Eyes dialate from Eternal Mangekyou Sharingan"
				usr.ineternalms=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.verbs -= /mob/hatake/verb/Anticipate
				usr.verbs -= /mob/hatake/verb/Warp

mob/uchiha
	verb
		eternalmangekyou3()
			set name = "Eternal Mangekyou Sharingan"
			set category = "Doujutsu"
			if(!usr.ineternalms)
				usr.overlays += /obj/MangekyouECustom1_1
				usr.overlays += /obj/MangekyouECustom1_2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Eternal</FONT> <FONT COLOR=#FF8442>Mange</FONT><FONT COLOR=#FF8944>kyou</FONT> <FONT COLOR=#FF8D46>Shar</FONT><FONT COLOR=#FF9248>i</FONT><FONT COLOR=#FF9649>n</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Eternal Mangekyou Sharingan","chat")
				usr.ineternalms=1
				usr.see_invisible = 1
				usr.haseternalms += 1
				usr.inspecialstate = 1
				sleep(30)
				usr.overlays -= /obj/MangekyouECustom1_1
				usr.overlays -= /obj/MangekyouECustom1_2
				usr.overlays -= /obj/MangekyouECustom1_1
				usr.overlays -= /obj/MangekyouECustom1_2
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/hatake/verb/Anticipate
				usr.verbs += /mob/hatake/verb/Warp
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.msblindstage1part1 = 0
				usr.msblindstage1part2 = 0
				usr.msblindstage1part3 = 0
				usr.msblindstage1part4 = 0
				usr.msblindstage1part5 = 0
				usr.msblindstage1part6 = 0
				usr.msblindstage1part7 = 0
				usr.msblindstage2part1 = 0
				usr.msblindstage2part2 = 0
				usr.msblindstage2part3 = 0
				usr.msblindstage2part4 = 0
				usr.msblindstage2part5 = 0
				usr.msblindstage2part6 = 0
				usr.msblindstage2part7 = 0
				usr.Blindingness_Healing()
			else if(usr.ineternalms)
				view()<<"Eyes dialate from Eternal Mangekyou Sharingan"
				usr.ineternalms=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Amateratsu
				usr.verbs -= /mob/uchiha/verb/Susanoo

mob/uchiha
	verb
		eternalmangekyou4()
			set name = "Eternal Mangekyou Sharingan"
			set category = "Doujutsu"
			if(!usr.ineternalms)
				usr.overlays += /obj/MangekyouECustom2_1
				usr.overlays += /obj/MangekyouECustom2_2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Eternal</FONT> <FONT COLOR=#FF8442>Mange</FONT><FONT COLOR=#FF8944>kyou</FONT> <FONT COLOR=#FF8D46>Shar</FONT><FONT COLOR=#FF9248>i</FONT><FONT COLOR=#FF9649>n</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Eternal Mangekyou Sharingan","chat")
				usr.ineternalms=1
				usr.see_invisible = 1
				usr.haseternalms += 1
				usr.inspecialstate = 1
				sleep(30)
				usr.overlays -= /obj/MangekyouECustom2_1
				usr.overlays -= /obj/MangekyouECustom2_2
				usr.overlays -= /obj/MangekyouECustom2_1
				usr.overlays -= /obj/MangekyouECustom2_2
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchi/verb/Counter
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.msblindstage1part1 = 0
				usr.msblindstage1part2 = 0
				usr.msblindstage1part3 = 0
				usr.msblindstage1part4 = 0
				usr.msblindstage1part5 = 0
				usr.msblindstage1part6 = 0
				usr.msblindstage1part7 = 0
				usr.msblindstage2part1 = 0
				usr.msblindstage2part2 = 0
				usr.msblindstage2part3 = 0
				usr.msblindstage2part4 = 0
				usr.msblindstage2part5 = 0
				usr.msblindstage2part6 = 0
				usr.msblindstage2part7 = 0
				usr.Blindingness_Healing()
			else if(usr.ineternalms)
				view()<<"Eyes dialate from Eternal Mangekyou Sharingan"
				usr.ineternalms=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= /mob/uchi/verb/Counter
				usr.verbs -= /mob/uchiha/verb/Susanoo

mob/uchiha
	verb
		eternalmangekyou5()
			set name = "Eternal Mangekyou Sharingan"
			set category = "Doujutsu"
			if(!usr.ineternalms)
				usr.overlays += /obj/MangekyouEMadaraBrother1
				usr.overlays += /obj/MangekyouEMadaraBrother2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Eternal</FONT> <FONT COLOR=#FF8442>Mange</FONT><FONT COLOR=#FF8944>kyou</FONT> <FONT COLOR=#FF8D46>Shar</FONT><FONT COLOR=#FF9248>i</FONT><FONT COLOR=#FF9649>n</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Eternal Mangekyou Sharingan","chat")
				usr.ineternalms=1
				usr.see_invisible = 1
				usr.haseternalms += 1
				usr.inspecialstate = 1
				sleep(30)
				usr.overlays -= /obj/MangekyouEMadaraBrother1
				usr.overlays -= /obj/MangekyouEMadaraBrother2
				usr.overlays -= /obj/MangekyouEMadaraBrother1
				usr.overlays -= /obj/MangekyouEMadaraBrother2
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.msblindstage1part1 = 0
				usr.msblindstage1part2 = 0
				usr.msblindstage1part3 = 0
				usr.msblindstage1part4 = 0
				usr.msblindstage1part5 = 0
				usr.msblindstage1part6 = 0
				usr.msblindstage1part7 = 0
				usr.msblindstage2part1 = 0
				usr.msblindstage2part2 = 0
				usr.msblindstage2part3 = 0
				usr.msblindstage2part4 = 0
				usr.msblindstage2part5 = 0
				usr.msblindstage2part6 = 0
				usr.msblindstage2part7 = 0
				usr.Blindingness_Healing()
			else if(usr.ineternalms)
				view()<<"Eyes dialate from Eternal Mangekyou Sharingan"
				usr.ineternalms=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Amateratsu
				usr.verbs -= /mob/uchiha/verb/Susanoo
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi

mob/uchiha
	verb
		eternalmangekyou6()
			set name = "Eternal Mangekyou Sharingan"
			set category = "Doujutsu"
			if(!usr.ineternalms)
				usr.overlays += /obj/MangekyouEMadaraItachi1
				usr.overlays += /obj/MangekyouEMadaraItachi2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Eternal</FONT> <FONT COLOR=#FF8442>Mange</FONT><FONT COLOR=#FF8944>kyou</FONT> <FONT COLOR=#FF8D46>Shar</FONT><FONT COLOR=#FF9248>i</FONT><FONT COLOR=#FF9649>n</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Eternal Mangekyou Sharingan","chat")
				usr.ineternalms=1
				usr.see_invisible = 1
				usr.haseternalms += 1
				usr.inspecialstate = 1
				sleep(30)
				usr.overlays -= /obj/MangekyouEMadaraItachi1
				usr.overlays -= /obj/MangekyouEMadaraItachi2
				usr.overlays -= /obj/MangekyouEMadaraItachi1
				usr.overlays -= /obj/MangekyouEMadaraItachi2
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchi/verb/Counter
				usr.msblindstage1part1 = 0
				usr.msblindstage1part2 = 0
				usr.msblindstage1part3 = 0
				usr.msblindstage1part4 = 0
				usr.msblindstage1part5 = 0
				usr.msblindstage1part6 = 0
				usr.msblindstage1part7 = 0
				usr.msblindstage2part1 = 0
				usr.msblindstage2part2 = 0
				usr.msblindstage2part3 = 0
				usr.msblindstage2part4 = 0
				usr.msblindstage2part5 = 0
				usr.msblindstage2part6 = 0
				usr.msblindstage2part7 = 0
				usr.Blindingness_Healing()
			else if(usr.ineternalms)
				view()<<"Eyes dialate from Eternal Mangekyou Sharingan"
				usr.ineternalms=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Amateratsu
				usr.verbs -= /mob/uchiha/verb/Susanoo
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.verbs -= /mob/uchi/verb/Counter
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi

mob/Deidara
	verb
		sharinganrepel(mob/M in oview(usr)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Sharingan Repel"
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.captured)
				usr<<"They are captured"
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(M.caught)
				usr<<"They are captured"
				return
			if(M.shari)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <font color=silver>Sharingan Repel</FONT>","chat")
				view()<<output("[usr] Sharingan Repel","chat")
				M.icon = M.Oicon
				M.see_invisible = 0
				M.nin=usr.Mnin
				M.gen=usr.Mgen
				M.inmangekyou = 0
				M.goingmange=0
				M.verbs -= /mob/uchiha/verb/Sharinganilluminate
				M.verbs -= /mob/uchiha/verb/Sharinganfreeze
				M.verbs -= /mob/uchiha/verb/Amateratsu
				M.verbs -= /mob/uchiha/verb/Tsukiyomi
				M.verbs -= /mob/uchiha/verb/Susanoo
				M.verbs -= /mob/uchiha/verb/Utakata
				M.verbs -= /mob/uchi/verb/Counter
				M.verbs -= /mob/uchiha/verb/Sharingan_Revert
				M.shari = 0
				sleep(50)
				M.ST=0
				return

mob/Deidara
	verb
		EyePiece()
			set name = "Eye Piece"
			set category = "Doujutsu"
			if(!usr.eyepiece)
				usr.overlays+='EyePieceActivate.dmi'
				usr.overlays += 'EyePiece.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>EyePiece</FONT>","chat")
				view()<<output("[usr]'s actiavted there Eye Piece","chat")
				usr.eyepiece=1
				usr.hasdeidaraeyepiece += 1
				usr.see_invisible = 1
				usr.eyepiece = 1
				usr.inspecialstate = 1
				sleep(30)
				usr.verbs += new /mob/Deidara/verb/sharinganrepel()
				usr.overlays-='EyePieceActivate.dmi'
			else if(usr.eyepiece)
				view()<<"[usr]'s Eye Piece deactivates"
				usr.eyepiece=0
				usr.verbs -= new /mob/Deidara/verb/sharinganrepel()
				usr.overlays -= 'EyePiece.dmi'
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.eyepiece = 0
				usr.inspecialstate = 0

mob/sharinnegan
	verb
		Sharinnegan()
			set name = "Sharin'negan"
			set category = "Doujutsu"
			if(!usr.sharinnegan)
				usr.overlays+='sharinnegan.dmi'
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Shar</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the deadliest doujutsu ever Sharin'negan","chat")
				usr.sharinnegan=1
				usr.see_invisible = 1
				usr.SRSuses += 1
				usr.hasnagotansharinnegan += 1
				usr.Indeathmode = 1
				usr.inspecialstate = 1
				sleep(30)
				usr.blindnessing += 0
				usr.overlays-='sharinnegan.dmi'
				usr.verbs += new /mob/pein/verb/DoppleGanger()
				usr.verbs += new /mob/pein/verb/Track()
				usr.verbs += new /mob/pein/verb/Assasinate()
				usr.verbs += new /mob/pein/verb/Transform()
				usr.verbs += new /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += new /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += new /mob/uchiha/verb/Amateratsu
				usr.verbs += new /mob/uchiha/verb/Tsukiyomi
				usr.verbs += new /mob/gaara/verb/SabakuKyuu()
				usr.verbs += new /mob/gaara/verb/SandSphere()
				usr.verbs += new /mob/Hyuuga/verb/HakkeshouKaiten()
				usr.verbs += /mob/uchi/verb/Counter
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=18)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=20)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
					usr.Mgen = 0
					usr.gen = 0
				if(usr.blindnessing >=22)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=24)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=26)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
					usr.Mnin = 0
					usr.nin = 0
				if(usr.blindnessing >=28)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=30)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 1
					usr.Blindness_Stage2_Part_2()
					usr.Mtai = 0
					usr.tai = 0
				if(usr.blindnessing >=34)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 1
					usr.Blindness_Stage2_Part_3()
				if(usr.blindnessing >=36)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 1
					usr.Blindness_Stage2_Part_4()
				if(usr.blindnessing >=38)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 0
					usr.msblindstage2part5 = 1
					usr.Blindness_Stage2_Part_5()
				if(usr.blindnessing >=40)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 0
					usr.msblindstage2part5 = 0
					usr.msblindstage2part6 = 1
					usr.Blindness_Stage2_Part_6()
					usr.Mchakra = 0
					usr.chakra = 0
				if(usr.blindnessing >=42)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 0
					usr.msblindstage2part2 = 0
					usr.msblindstage2part3 = 0
					usr.msblindstage2part4 = 0
					usr.msblindstage2part5 = 0
					usr.msblindstage2part6 = 0
					usr.msblindstage2part7 = 1
					usr.Blindness_Stage2_Part_7()
					usr.maxhealth = 0
					usr.health = 0
			else if(usr.sharinnegan)
				view()<<"Eyes dialate from Sharin'negan"
				usr.sharinnegan=0
				usr.icon = usr.Oicon
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.Indeathmode = 0
				usr.inspecialstate = 0
				usr.verbs -= new /mob/pein/verb/DoppleGanger()
				usr.verbs -= new /mob/pein/verb/Track()
				usr.verbs -= new /mob/pein/verb/Assasinate()
				usr.verbs -= new /mob/pein/verb/Transform()
				usr.verbs -= new /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= new /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= new /mob/uchiha/verb/Amateratsu
				usr.verbs -= new /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= new /mob/gaara/verb/SabakuKyuu()
				usr.verbs -= new /mob/gaara/verb/SandSphere()
				usr.verbs -= new /mob/Hyuuga/verb/HakkeshouKaiten()
				usr.verbs -= /mob/uchi/verb/Counter

mob/uchiha
	verb
		Chidori_Nagashi()
			set name = "Chidori Nagashi"
			set category = "Ninjutsu"
			if(!usr.chidorinagashi)
				usr.overlays-='shippuden sasukes holder with katana.dmi'
				usr.overlays += 'shippuden nagashi katana chidori blade.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>Chidori Nagashi</FONT>","chat")
				view()<<output("[usr] activates Chidori Nagashi","chat")
				usr.chidorinagashi=1
				usr.hasuchihachidorinagashi += 1
				usr.tai=usr.tai*3
				usr.nin=usr.nin*3
				usr.gen=usr.gen*3
				NAGASHIAUTOOUT
				if(usr.chidorinagashi)
					usr.chakra -= (pick(1.00000e+006,4.00000e+006,1.00000e+007,2.00000e+008))
					if(usr.chakra <= 1.00001e+007)
						usr.overlays-='shippuden nagashi katana chidori blade.dmi'
						usr.overlays+='shippuden sasukes holder with katana.dmi'
						view()<<"[usr] reverts from Chidori Nagashi"
						usr.chidorinagashi=0
						usr.tai=usr.Mtai
						usr.nin=usr.Mnin
						usr.gen=usr.Mgen
					else
						sleep(pick(1,2,4))
						goto NAGASHIAUTOOUT
			else if(usr.chidorinagashi)
				usr.overlays-='shippuden nagashi katana chidori blade.dmi'
				usr.overlays+='shippuden sasukes holder with katana.dmi'
				view()<<"[usr] reverts from Chidori Nagashi"
				usr.chidorinagashi=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen

mob/pein
	verb
		Transform(mob/M in oview(usr))
			set category = "Doujutsu"
			set name = "Control Body"
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.Transform)
				usr<<"You've already used this jutsu you cant use it more then once"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			else
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: We Are now The Same Mwahhahaha!","chat")
				usr.firing = 0
				usr.haspeincontrolbody += 1
				usr.move = 0
				usr.chakra -= 10
				usr.Transform += 1
				usr.Chakragain()
				usr.firing = 0
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.icon = M.icon
				flick("smoke2",usr)
				usr.overlays += M.overlays
				usr.Clan = "[M.Clan]"

obj
	Rinnegan1
		icon = 'rinnegan.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Rinnegan2
		icon = 'rinnegan.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

mob/pein
	verb
		RinneganMain()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes main.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.tai=usr.tai*14
				usr.nin=usr.nin*14
				usr.gen=usr.gen*14
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				//usr.verbs += new /mob/Pain/verb/GegouGekki()
				//usr.verbs += new /mob/Pain/verb/GegouGekki2()
				usr.verbs += new /mob/pein/verb/DoppleGanger()
				usr.verbs += new /mob/pein/verb/Track()
				usr.verbs += new /mob/pein/verb/Assasinate()
				usr.verbs += new /mob/pein/verb/Transform()
				usr.verbs += new /mob/pein/verb/BanshouTenin()
				usr.verbs += new /mob/pein/verb/ChakraBarrier()
				usr.verbs += new /mob/Pain/verb/GedouRinneTensei()
				usr.verbs += new /mob/Pain/verb/DeathGodsStrike()
				usr.verbs += new /mob/Pain/verb/KuchiyoseNoJutsu()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				//usr.verbs -= new /mob/Pain/verb/GegouGekki()
				//usr.verbs -= new /mob/Pain/verb/GegouGekki2()
				usr.verbs -= new /mob/pein/verb/DoppleGanger()
				usr.verbs -= new /mob/pein/verb/Track()
				usr.verbs -= new /mob/pein/verb/Assasinate()
				usr.verbs -= new /mob/pein/verb/Transform()
				usr.verbs -= new /mob/pein/verb/BanshouTenin()
				usr.verbs -= new /mob/pein/verb/ChakraBarrier()
				usr.verbs -= new /mob/Pain/verb/GedouRinneTensei()
				usr.verbs -= new /mob/Pain/verb/DeathGodsStrike()
				usr.verbs -= new /mob/Pain/verb/KuchiyoseNoJutsu()

mob/pein
	verb
		RinneganBodyOne()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes base1.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.hasnagatorinnegan += 1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.verbs += new /mob/pein/verb/DoppleGanger()
				usr.verbs += new /mob/pein/verb/Track()
				usr.verbs += new /mob/pein/verb/Assasinate()
				usr.verbs += new /mob/pein/verb/Transform()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				usr.verbs -= new /mob/pein/verb/DoppleGanger()
				usr.verbs -= new /mob/pein/verb/Track()
				usr.verbs -= new /mob/pein/verb/Assasinate()
				usr.verbs -= new /mob/pein/verb/Transform()

mob/pein
	verb
		RinneganBodyTwo()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes base2.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.hasnagatorinnegan += 1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.verbs += new /mob/pein/verb/Transform()
				usr.verbs += new /mob/pein/verb/DoppleGanger()
				usr.verbs += new /mob/pein/verb/Track()
				usr.verbs += new /mob/pein/verb/Assasinate()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				usr.verbs -= new /mob/pein/verb/Transform()
				usr.verbs -= new /mob/pein/verb/DoppleGanger()
				usr.verbs -= new /mob/pein/verb/Track()
				usr.verbs -= new /mob/pein/verb/Assasinate()

mob/pein
	verb
		RinneganBodyThree()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes base3.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.hasnagatorinnegan += 1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.verbs += new /mob/pein/verb/Transform()
				usr.verbs += new /mob/Pain/verb/KuchiyoseNoJutsu()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				usr.verbs -= new /mob/pein/verb/Transform()
				usr.verbs -= new /mob/Pain/verb/KuchiyoseNoJutsu()

mob/pein
	verb
		RinneganBodyFour()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes base4.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.hasnagatorinnegan += 1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.verbs += new /mob/pein/verb/Transform()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				usr.verbs -= new /mob/pein/verb/Transform()

mob/pein
	verb
		RinneganBodyFive()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes base5.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.hasnagatorinnegan += 1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.verbs += new /mob/pein/verb/Transform()
				usr.verbs += new /mob/pein/verb/DoppleGanger()
				usr.verbs += new /mob/pein/verb/Track()
				usr.verbs += new /mob/pein/verb/Assasinate()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				usr.verbs -= new /mob/pein/verb/Transform()
				usr.verbs -= new /mob/pein/verb/DoppleGanger()
				usr.verbs -= new /mob/pein/verb/Track()
				usr.verbs -= new /mob/pein/verb/Assasinate()

mob/pein
	verb
		Rinnegan()
			set name = "Rin'negan"
			set category = "Doujutsu"
			if(!usr.rinnegan)
				usr.overlays += /obj/Rinnegan1
				usr.overlays += /obj/Rinnegan2
				usr.icon = 'rinnegan eyes.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FF8040>R</FONT><FONT COLOR=#FF8442>i</FONT><FONT COLOR=#FF8944>n</FONT><FONT COLOR=#FF8D46>'</FONT><FONT COLOR=#FF9248>n</FONT><FONT COLOR=#FF9649>e</FONT><FONT COLOR=#FF9B4B>g</FONT><FONT COLOR=#FF9F4D>a</FONT><FONT COLOR=#FFA44F>n</FONT><FONT COLOR=#FFA851>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Rin'negan","chat")
				usr.rinnegan=1
				usr.hasnagatorinnegan += 1
				usr.tai=usr.tai*9
				usr.nin=usr.nin*9
				usr.gen=usr.gen*9
				usr.see_invisible = 1
				usr.inspecialstate = 1
				sleep(15)
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.overlays -= /obj/Rinnegan1
				usr.overlays -= /obj/Rinnegan2
				usr.verbs += new /mob/pein/verb/Transform()
			else if(usr.rinnegan)
				view()<<"Eyes dialate from Rinnegan"
				usr.rinnegan=0
				usr.tai=usr.Mtai
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inspecialstate = 0
				usr.icon = usr.Oicon
				usr.verbs -= new /mob/pein/verb/Transform()

		DoppleGanger(mob/M in world)
			set name = "Dopple Ganger"
			set desc = "Create a clone that can attack"
			set category = "Doujutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.chakra <= 15)
				usr << "Not enough chakra!"
				return
			if(usr.inso)
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Kaiten||usr.counter)
				return
			if(!usr.handseals)
				return
			if(DbunshinN >= 1)
				usr.hasnagatodoppleganger += 1
				usr.firing = 0
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FFFF00>.</FONT><FONT COLOR=#FFF400>.</FONT><FONT COLOR=#FFEA00>.</FONT><FONT COLOR=#FFDF00>.</FONT><FONT COLOR=#FFD400>.</FONT><FONT COLOR=#FFCA00>.</FONT><FONT COLOR=#FFBF00>.</FONT><FONT COLOR=#FFB500>.</FONT><FONT COLOR=#FFAA00>.</FONT><FONT COLOR=#FF9F00>.</FONT><FONT COLOR=#FF9500>.</FONT><FONT COLOR=#FF8A00> </FONT><FONT COLOR=#FF8000>B</FONT><FONT COLOR=#FF7500>O</FONT><FONT COLOR=#FF6A00>D</FONT><FONT COLOR=#FF6000>Y</FONT><FONT COLOR=#FF5500> </FONT><FONT COLOR=#FF4A00>D</FONT><FONT COLOR=#FF4000>O</FONT><FONT COLOR=#FF3500>U</FONT><FONT COLOR=#FF2A00>B</FONT><FONT COLOR=#FF2000>L</FONT><FONT COLOR=#FF1500>E</FONT><FONT COLOR=#FF0B00>!</FONT><FONT COLOR=#FF0000>!</FONT>","chat")
				var/mob/npcs/Bunshin/D = new /mob/npcs/DBunshin
				usr.DbunshinN += 1
				usr.bunshin += 4
				if(D)
					D.Clan = "[M.Clan]"
					D.Village = "[M.Village]"
					D.name = "([M.name])"
					D.original = usr
					D.icon = M.icon
					D.verbs += M.verbs
					D.overlays += M.overlays
					D.loc = locate(usr.x-1, usr.y, usr.z)
					flick("smoke2",D)
					D.max_exp = 2
					D.exp = 2
					D.tai = M.tai*2
					D.nin = M.nin*2
					D.gen = M.gen*2
					D.health = M.maxhealth
			else
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#FFFF00>.</FONT><FONT COLOR=#FFF400>.</FONT><FONT COLOR=#FFEA00>.</FONT><FONT COLOR=#FFDF00>.</FONT><FONT COLOR=#FFD400>.</FONT><FONT COLOR=#FFCA00>.</FONT><FONT COLOR=#FFBF00>.</FONT><FONT COLOR=#FFB500>.</FONT><FONT COLOR=#FFAA00>.</FONT><FONT COLOR=#FF9F00>.</FONT><FONT COLOR=#FF9500>.</FONT><FONT COLOR=#FF8A00> </FONT><FONT COLOR=#FF8000>B</FONT><FONT COLOR=#FF7500>O</FONT><FONT COLOR=#FF6A00>D</FONT><FONT COLOR=#FF6000>Y</FONT><FONT COLOR=#FF5500> </FONT><FONT COLOR=#FF4A00>D</FONT><FONT COLOR=#FF4000>O</FONT><FONT COLOR=#FF3500>U</FONT><FONT COLOR=#FF2A00>B</FONT><FONT COLOR=#FF2000>L</FONT><FONT COLOR=#FF1500>E</FONT><FONT COLOR=#FF0B00>!</FONT><FONT COLOR=#FF0000>!</FONT>","chat")
					usr.firing = 0
					usr.KillBunshin()
					var/mob/npcs/Bunshin/J = new /mob/npcs/DBunshin
					usr.DbunshinN += 1
					usr.bunshin += 2
					sleep(5)
					if(J)
						J.Clan = "[M.Clan]"
						J.Village = "[M.Village]"
						J.name = "([M.name])"
						J.original = usr
						J.icon = M.icon
						J.verbs += M.verbs
						J.overlays += M.overlays
						J.loc = locate(usr.x-1, usr.y, usr.z)
						flick("smoke2",J)
						J.max_exp = 2
						J.exp = 2
						J.tai = M.Mtai/2
						J.health = M.health/2
						J.Wfight = 0
					sleep(14)
					usr.firing=0
					usr.chakra -= 15
					usr.Mnin+=rand(1,25)
					usr.nin=usr.Mnin
					usr.Skills()
					usr<<"<font color = blue>Your ninjutsu increased!"
					sleep(500)
					del(J)

		Track(mob/M in view())
			set name = "Track"
			set category = "Doujutsu"
			for(var/mob/npcs/DBunshin/D in oview())
				if(D.original == usr)
					walk_towards(D,M)
			for(var/mob/npcs/DBunshin/J in oview())
				if(J.original == usr)
					walk_towards(J,M)


		Assasinate()
			set name = "Assasinate"
			set category = "Doujutsu"
			for(var/mob/npcs/DBunshin/D in oview())
				if(D.original == usr&&D.Wfight == 0)
					D.Wfight = 1
					usr<<"Your Double will now attack anything it bumps into."
					return
				else if(D.original == usr&&D.Wfight == 1)
					usr<<"Your Double will no longer attack anything."
					D.Wfight = 0
					return
				else
					usr<<"This is not your Double!"
					return
			for(var/mob/npcs/DBunshin/J in oview())
				if(J.original == usr&&J.Wfight == 0)
					J.Wfight = 1
					usr<<"Your Double will now attack anything it bumps into."
					return
				else if(J.original == usr&&J.Wfight == 1)
					usr<<"Your Double will no longer attack anything."
					J.Wfight = 0
					return
				else
					usr<<"This is not your Double!"
					return






mob/var/tmp/goingmange6=0
mob/uchiha
	verb
		MangekyouPrep2()
			set category="Doujutsu"
			set name = "Use Mangekyou"
			if(usr.firing)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.goingmange6=1
			usr.sharingan3=0
			if(usr.Suses<=200)
				usr.Suses=201
			usr<<"Now use Sharingan"
			sleep(100)
			usr.goingmange6=0
			usr.sharingan3=1
mob/var/tmp/goingEmange=0
mob/uchiha
	verb
		EMangekyouPrep()
			set category="Doujutsu"
			set name = "Use Eternal Mangekyou"
			if(usr.firing)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.goingEmange=1
			usr.sharingan3=0
			if(usr.Suses<=500)
				usr.Suses=501
			usr<<"Now use Sharingan"
			sleep(100)
			usr.goingEmange=0
			usr.sharingan3=1
mob/var/tmp/goingmange3=0
mob/hatake
	verb
		MangekyouPrep()
			set category="Doujutsu"
			set name = "Use Mangekyou"
			if(usr.firing)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.goingmange=1
			usr.sharingan3=0
			if(usr.Suses<=100)
				usr.Suses=101
			usr<<"Now use Sharingan"
			sleep(100)
			usr.goingmange3=0
			usr.sharingan3=1
mob/var/tmp/goingmange2=0
mob/mysterio
	verb
		MangekyouPrep2()
			set category="Doujutsu"
			set name = "Use Eternal Shinatogan"
			if(usr.firing)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.goingmange2=1
			usr.sharingan3=0
			if(usr.Suses<=100)
				usr.Suses=101
			usr<<"Now use Shinatogan"
			sleep(100)
			usr.goingmange2=0
			usr.sharingan3=1


mob/Diedara
	verb
		ClaySousou()
			set category = "Ninjutsu"
			set name = "Clay Sousou"
			usr.Handseals()
			if(!usr.handseals)
				return
			if(usr.clayamountheld <= 200)
				usr<<"You dont have enough clay formed(200)!"
				return
			for(var/mob/M in oview(10,usr))
				if(usr.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(src.Kaiten)
					return
				if(usr.Frozen)
					usr<<"Your frozen"
					return
				if(usr.caught)
					usr<<"Your captured"
					return
				if(usr.captured)
					usr<<"Your captured"
					return
				if(usr.froze)
					usr<<"Your frozen"
					return
				if(usr.resting)
					usr<<"Not while resting"
					return
				if(usr.meditating)
					usr<<"Not while meditating"
					return
				if(M.counter)
					usr<<"They copy and reflect it back at you."
					M<<"You copy and reflect it back at them."
					usr.health -= M.Mnin/5
					usr.clayamountheld -= 500
					Death(usr)
					return
				if(usr.chakra<=10000)
					usr<<"Not Enough Chakra"
					return
				if(M.captured)
					usr.hasdeidaraclaysousou += 1
					usr.firing=1
					usr.clayamountheld -= 500
					var/damage=usr.nin*5
					view(usr)<<output("Clay Sousou!","chat")
					flick("sousou",M)
					M.overlays-='claykyuu.dmi'
					M.overlays-='claykyuu.dmi'
					usr.Chakragain()
					M.overlays-='claykyuu.dmi'
					M.health-=damage
					M.captured=0
					usr.firing=0
					if(M.health<=0)
						M.Death(usr)
				else
					return
mob/Diedara
	verb
		ClayKyuu(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Clay Kyuu"
			usr.Handseals()
			if(!usr.handseals)
				return
			if(usr.clayamountheld <= 3000)
				usr<<"You dont have enough clay formed(3000)!"
				return
			if(usr.firing)
				return
			if(usr.sphere)
				return
			if(usr.Kaiten)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.chakra<=10000)
				usr<<"Not Enough Chakra"
				return
			if(M.Kaiten)
				return
			if(M.counter)
				usr<<"They copy and reflect it back at you."
				M<<"You copy and reflect it back at them."
				usr.health -= M.Mnin/5
				Death(usr)
				return
			if(M.captured)
				usr<<"He is already caught!"
				return
			else
				if(usr.KyuuN>=100)
					usr.clayamountheld -= 3000
					usr.hasdeidaraclaykyuu += 1
					usr.chakra -= 10000
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.KyuuN += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Clay Kyuu!","chat")
					M.overlays+='claykyuu.dmi'
					M.captured=1
					usr.Chakragain()
					M.Frozen=1
					sleep(100)
					if(M)
						M.captured=0
						M.Frozen=0
						M.overlays-='claykyuu.dmi'
						M.overlays-='claykyuu.dmi'
						M.overlays-='claykyuu.dmi'
						M.overlays-='claykyuu.dmi'
						usr.firing=0
					return
				else
					usr.random=rand(1,5)
					if(usr.random==1)
						usr.chakra -= 10000
						usr.clayamountheld -= 3000
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.KyuuN += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Clay Kyuu!","chat")
						M.overlays+='claykyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(100)
						if(M)
							M.captured=0
							M.Frozen=0
							M.overlays-='claykyuu.dmi'
							M.overlays-='claykyuu.dmi'
							M.overlays-='claykyuu.dmi'
							M.overlays-='claykyuu.dmi'
							usr.firing=0
						return
					if(usr.random==2)
						usr.chakra -= 10000
						usr.clayamountheld -= 3000
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.KyuuN += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Clay Kyuu!","chat")
						M.overlays+='claykyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(100)
						if(M)
							M.captured=0
							M.Frozen=0
							M.overlays-='claykyuu.dmi'
							M.overlays-='claykyuu.dmi'
							M.overlays-='claykyuu.dmi'
							M.overlays-='claykyuu.dmi'
						usr.firing=0
						return
					if(usr.random==3)
						usr<<"You fail to use Clay Kyuu"
						usr.clayamountheld -= 1500
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					if(usr.random==4)
						usr<<"You fail to use Clay Kyuu"
						usr.clayamountheld -= 1500
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					if(usr.random==5)
						usr<<"You fail to use Clay Kyuu"
						usr.clayamountheld -= 1500
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					sleep(100)
					usr.firing=0
					if(M)
						M.captured=0



















