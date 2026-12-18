
mob/var/tmp/goingDemonmange=0
mob/Spawn4
	verb
		MangekyouDevilSightPrep()
			set category="Doujutsu"
			set name = "Use Mangekyou"
			if(usr.firing)
				return
			usr.goingmange=1
			usr.sharingan3=0
			if(usr.Suses<=200)
				usr.Suses=201
			usr<<output("Now use DemonSight","chat")
			sleep(100)
			usr.goingmange=0
			usr.sharingan3=1

/*			if(usr.firing)
				return
			usr.goingmange=1
			usr.sharingan3=0
			if(usr.Suses<=w00)
				usr.Suses=w01
			usr<<output("Now use Sharingan","chat")
			sleep(100)
			usr.goingmange=0
			usr.sharingan3=1
*/
obj
	Sharingan1_1
		icon = 'DemonSight1.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Sharingan1_2
		icon = 'DemonSight1.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	Sharingan2_1
		icon = 'DemonSight2.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Sharingan2_2
		icon = 'DemonSight2.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	Sharingan3_1
		icon = 'DemonSight3.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Sharingan3_2
		icon = 'DemonSight3.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32


obj
	MangekyouItachi1
		icon = 'MangekyouDemonSight.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouItachi2
		icon = 'MangekyouDemonSight.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32


mob/Spawn4
	verb
		Devil_Sight() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Devil Sight"
			if(!usr.shari&&usr.sharingan1&&!usr.ST) // If the mob's firing var is one...
				usr.overlays += /obj/Sharingan1_1
				usr.overlays += /obj/Sharingan1_2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says:Demon Sight","chat")
				view()<<output("[usr]'s pupils dialate to form Stage 1 Demon Sight","chat")
				usr.shari=1
				usr.ST=1
				usr.hassharinganstageone += 1
				usr.Suses += 1
				usr.inspecialstate = 1
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/Sharingan1_1
				usr.overlays -= /obj/Sharingan1_2
				usr.overlays -= /obj/Sharingan1_1
				usr.overlays -= /obj/Sharingan1_2
				if(usr.Mnin>=150&&usr.Suses>=50)
					usr.sharingan2=1
					usr.sharingan1=0
				return
			if(!usr.shari&&usr.sharingan2&&!usr.ST) // If the firing var isn't 1...
				usr.overlays += /obj/Sharingan2_1
				usr.overlays += /obj/Sharingan2_2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says:Demon Sight","chat")
				view()<<output("[usr]'s pupils dialate to form Stage 2 Demon Sight","chat")
				usr.shari=1
				usr.ST=1
				usr.Suses += 1
				usr.inspecialstate = 1
				usr.hassharinganstagetwo += 1
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/Sharingan2_1
				usr.overlays -= /obj/Sharingan2_2
				usr.overlays -= /obj/Sharingan2_1
				usr.overlays -= /obj/Sharingan2_2
				if(usr.Mnin>=800&&usr.Mgen>=500&&usr.Suses>=100)
					usr.sharingan3=1
					usr.sharingan2=0
				return
			if(!usr.shari&&usr.sharingan3&&!usr.ST) // If the firing var isn't 1...
				usr.overlays += /obj/Sharingan3_1
				usr.overlays += /obj/Sharingan3_2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>S</FONT><FONT COLOR=#a0050f>h</FONT><FONT COLOR=#b40b1f>a</FONT><FONT COLOR=#c9102e>r</FONT><FONT COLOR=#dc143c>i</FONT><FONT COLOR=#ca1131>n</FONT><FONT COLOR=#b80d25>g</FONT><FONT COLOR=#a50818>a</FONT><FONT COLOR=#93040c>n</FONT><FONT COLOR=#800000>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Stage 3 Sharingan","chat")
				usr.Suses += 1
				usr.inspecialstate = 1
				usr.shari=1
				usr.ST=1
				usr.hassharinganstagethree += 1
				usr.Move_Delay=0
				usr.nin=usr.nin*1.2
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchi/verb/Counter
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/Sharingan3_1
				usr.overlays -= /obj/Sharingan3_2
				usr.overlays -= /obj/Sharingan3_1
				usr.overlays -= /obj/Sharingan3_2
				if(usr.Mnin>=1000&&usr.Mgen>=700&&usr.Suses>=125)
					usr.sharingan3=0
					usr.mangekyou=1
				return
			if(!usr.shari&&usr.mangekyou&&!usr.ST&&usr.goingmange&&usr.MangekyouItachi)
				usr.overlays += /obj/MangekyouItachi1
				usr.overlays += /obj/MangekyouItachi2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#696969>M</FONT><FONT COLOR=#766065>a</FONT><FONT COLOR=#835760>n</FONT><FONT COLOR=#904d5b>g</FONT><FONT COLOR=#9d4456>e</FONT><FONT COLOR=#a93a50>k</FONT><FONT COLOR=#b6314b>y</FONT><FONT COLOR=#c32746>o</FONT><FONT COLOR=#d01e41>u</FONT><FONT COLOR=#dc143c> </FONT><FONT COLOR=#d41337>S</FONT><FONT COLOR=#ca1131>h</FONT><FONT COLOR=#c10f2b>a</FONT><FONT COLOR=#b80d25>r</FONT><FONT COLOR=#af0b1f>i</FONT><FONT COLOR=#a50818>n</FONT><FONT COLOR=#9c0612>g</FONT><FONT COLOR=#93040c>a</FONT><FONT COLOR=#890206>n</FONT><FONT COLOR=#800000>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form the Mangekyou Sharingan","chat")
				usr.Suses += 1
				usr.inspecialstate = 1
				usr.shari=1
				usr.inmangekyou = 1
				usr.gen=usr.gen*1.2
				usr.ST=1
				usr.MSSuses += 1
				usr.hasmangekyousharingan += 1
				usr.sharingan3=1
				usr.blindnessing += 1
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/MangekyouItachi1
				usr.overlays -= /obj/MangekyouItachi2
				usr.overlays -= /obj/MangekyouItachi1
				usr.overlays -= /obj/MangekyouItachi2

mob/uchiha
	verb
		Devil_Sight_Revert() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Devil Sight Revert"
			if(usr.shari) // If the mob's firing var is one...
				usr<<output("You release your Devil Sight","chat")
				usr.icon = usr.Oicon
				usr.see_invisible = 0
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inmangekyou = 0
				usr.goingmange=0
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Amateratsu
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= /mob/uchiha/verb/Susanoo
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.verbs -= /mob/uchi/verb/Counter
				usr.verbs -= /mob/uchiha/verb/Sharingan_Revert
				usr.shari = 0
				sleep(50)
				usr.ST=0
				return

mob/uchiha
	verb
		DemonsCurse(mob/M in oview(1)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Sharingan Freeze"
			if(usr.firing)
				return
			if(M)
				if(M.froze)
					usr << "Their already froze.."
					return

			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.froze)
				return
			else // If the firing var isn't 1...
				M<<output("Your frozen by [usr]'s Sharingan.","chat")
				usr<<output("You froze [M] with your Sharingan","chat")
				var/Sleeptime = round(usr.gen -M.gen)
				if(Sleeptime <= 1)
					Sleeptime = 55
					M.Frozen = 1
					M.froze = 1
					sleep(Sleeptime)
					if(M)
						M.Frozen=0
						M<<output("You break out of [usr]'s Sharingan freeze.","chat")
						usr<<output("[M] is free from your Sharingan!","chat")
						M.froze = 0
					sleep(8)
				else
					M.Frozen=1
					M.froze = 1
					sleep(Sleeptime)
					if(M)
						M.Frozen=0
						M<<output("You break out of [usr]'s Sharingan freeze.","chat")
						usr<<output("[M] is free from your Sharingan!","chat")
						M.froze = 0
					sleep(8)
				sleep(100)
				usr.froze=0
				if(M)
					M.froze=0
					M.Frozen=0
mob/var/tmp/Demonilluminating=0
mob/uchiha
	verb
		DevilSight() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Devil Sight"
			if(usr.illuminating)
				return
			usr.illuminating=1
			usr.hassharinganilluminate += 1
			for(var/mob/npcs/Bunshin/B in world)
				if(usr.Mnin <= 25&&usr.Mgen <= 15&&usr.Mtai <= 20)
					usr << "Sorry not strong enough......"
					return
				else
					var/image/I = image('Bun.dmi',B,"googa")
					src << I
					usr.illu = 1
			for(var/mob/npcs/KBunshin/K in world)
				if(usr.Mnin <= 100&&usr.Mgen <= 111&&usr.Mtai <= 100)
					usr << "no......"
					return
				else
					var/image/I = image('Bun.dmi',K,"googa")
					src << I
					usr.illu = 1
			for(var/mob/M in oview(10))
				M.invisibility = 0
				if(M.kawa)
					M.overlays+='Bun.dmi'
			sleep(40)
			usr.illuminating=0


mob/uchiha
	verb
		DevilUtakata(mob/M in oview(5)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Utakata"
			set desc = "Utakata - Ephemeral"
			if(usr.firing)
				return
			if(usr.usingutakata)
				usr<<output("Your eyes can only handle one Utakata at a time!","chat")
				switch(input("Are you sure you would like to push the limit?", "Push Limit?") in list ("Yes","No"))
					if("Yes")
						if(!usr.eternalms)
							usr.blindnessing += 9
							view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
							M.Frozen=1
							M.firing=1
							M.froze = 1
							M.overlays += 'Utakata.dmi'
							sleep(200)
							M.froze = 0
							usr.usingutakata = 1
							M.Frozen=0
							M.firing=0
							M.overlays -= 'Utakata.dmi'
							sleep(20)
							var/damage = round(usr.gen*6)
							M.health -= damage
							view(usr)<<output("[M] has recieved [damage] damage from Utakata - Ephemeral","chat")
							M.firing=0
							if(M.health <=0)
								M.Death(usr)
							sleep(500)
							usr.usingutakata = 0
							usr.blindnessing += 1
							return
						else
							usr<<output("Your eyes can only handle one Utakata at a time!","chat")
							return
					if("No")
						return
			if(M.froze)
				return
			if(M.immortal)
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				usr.blindnessing += 1
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				return
			if(M.Parmor)
				M.armorhitrate += 1
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				usr.blindnessing += 1
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				return
			if(M.Sarmor)
				M.armorhitrate += 6
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				usr.blindnessing += 1
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				return
			if(usr.froze)
				return
			else
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				var/damage = round(usr.gen*6)
				M.health -= damage
				view(usr)<<output("[M] has recieved [damage] damage from Utakata - Ephemeral","chat")
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				usr.blindnessing += 1

turf/Entered(O)
	for(var/obj/Amateratsu1/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu2/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu3/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu4/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu5/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu6/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu7/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu8/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu9/Obj in src.contents)
		Obj.Trigger(O)
	..()
obj
	DemonFlames1
		icon = 'ama.dmi'
		icon_state = "0,0"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames2
		icon = 'ama.dmi'
		icon_state = "1,0"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames3
		icon = 'ama.dmi'
		icon_state = "2,0"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames4
		icon = 'ama.dmi'
		icon_state = "0,1"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames5
		icon = 'ama.dmi'
		icon_state = "1,1"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames6
		icon = 'ama.dmi'
		icon_state = "2,1"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames7
		icon = 'ama.dmi'
		icon_state = "0,2"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames8
		icon = 'ama.dmi'
		icon_state = "1,2"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	DemonFlames9
		icon = 'ama.dmi'
		icon_state = "2,2"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return

mob/uchiha
	verb
		DemonFlames()
			set category = "Doujutsu"
			set name = "Devil Flames"
			set desc = "Shining Devil Flames"
			if(usr.inamause)
				usr<<"Your left eye can only handle one Devil Flame use at a time!!!"
				switch(input("Are you sure you would like to push the limit?", "Push Limit?") in list ("Yes","No"))
					if("Yes")
						if(!usr.eternalms)
							usr.usingama = 1
							usr.inamause = 1
							usr.blindnessing += 9
							usr << "Double Click where you want the Devil Flames to appear!"
							return
						else
							usr<<"Your left eye can only handle one Devil Flame use at a time!!!"
							return
					if("No")
						return
			if(!usr.usingama)
				usr.usingama = 1
				usr.inamause = 1
				usr << "Double Click where you want the Devil Flames to appear!"

turf/DblClick()
	if(usr.usingama)
		usr.usingama = 0
		view()<<"<font color = red>[usr]: Shining Devil Flames!"
		var/obj/Amateratsu1/A = new /obj/Amateratsu1/
		var/obj/Amateratsu2/B = new /obj/Amateratsu2/
		var/obj/Amateratsu3/C = new /obj/Amateratsu3/
		var/obj/Amateratsu4/D = new /obj/Amateratsu4/
		var/obj/Amateratsu5/E = new /obj/Amateratsu5/
		var/obj/Amateratsu6/F = new /obj/Amateratsu6/
		var/obj/Amateratsu7/G = new /obj/Amateratsu7/
		var/obj/Amateratsu8/H = new /obj/Amateratsu8/
		var/obj/Amateratsu9/I = new /obj/Amateratsu9/
		A.loc = locate(x-1, y-1, z)
		B.loc = locate(x, y-1, z)
		C.loc = locate(x+1, y-1, z)
		D.loc = locate(x-1, y, z)
		E.loc = locate(x, y, z)
		F.loc = locate(x+1, y, z)
		G.loc = locate(x-1, y+1, z)
		H.loc = locate(x, y+1, z)
		I.loc = locate(x+1, y+1, z)
		A.Gowner=usr
		B.Gowner=usr
		C.Gowner=usr
		D.Gowner=usr
		E.Gowner=usr
		F.Gowner=usr
		G.Gowner=usr
		H.Gowner=usr
		I.Gowner=usr
		usr.blindnessing += 1
		sleep(600)
		del(A)
		del(B)
		del(C)
		del(D)
		del(E)
		del(F)
		del(G)
		del(H)
		del(I)
		sleep(100)
		usr.inamause = 0
		return
	if(usr.usingkamui)
		var/obj/Kamui/A = new /obj/Kamui/
		A.loc = locate(x, y, z)
		view(A)<<"<font color = red>[usr]: Kamui!"
		for(var/mob/M in oview(6,A))
			usr.usingkamui = 0
			M.Frozen = 0
			walk_towards(M,A)
			usr.blindnessing += 2
			sleep(400)
			del(A)
			sleep(100)
			walk_towards(M,M)
			usr.inkamuiuse = 0
			return
	else
		return

mob/medical
	verb
		DemonScalpals()
			set category = "Ninjutsu"
			set name = "Demon Scalpals"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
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
			if(!usr.chakrascapals)
				view()<<"<font color = red>[usr]: Mystical Palms!"
				usr.overlays += 'chakra scalpals.dmi'
				usr.chakrascapals =1
				usr.haschakrascalpel += 1
				usr.nin = usr.nin*2
				usr.tai = usr.tai*2
				usr.gen = usr.gen*2
				usr.verbs += new /mob/medical/verb/SliceTendons()
				usr.verbs += new /mob/medical/verb/ScrewNerves()
				usr.verbs += new /mob/medic/verb/MedicalStyle()
			else if(usr.chakrascapals)
				usr.overlays -= 'chakra scalpals.dmi'
				usr.chakrascapals =0
				usr.nin = usr.Mnin
				usr.tai = usr.Mtai
				usr.gen = usr.Mgen
				usr.verbs -= new /mob/medical/verb/SliceTendons()
				usr.verbs -= new /mob/medical/verb/ScrewNerves()
				usr.verbs -= new /mob/medic/verb/MedicalStyle()
				usr.medicalstyle = 0
				usr.Basic = 1
				usr<<"You revert the Mystical Palms."

obj
	Susanoo1
		icon = 'susanoo.dmi'
		icon_state = "0,0"
		pixel_x = -32
		layer = 999999999999
		density = 0
obj
	Susanoo2
		icon = 'susanoo.dmi'
		icon_state = "1,0"
		density = 0
obj
	Susanoo3
		icon = 'susanoo.dmi'
		icon_state = "2,0"
		pixel_x = 32
		layer = 999999999999
		density = 0
obj
	Susanoo4
		icon = 'susanoo.dmi'
		icon_state = "0,1"
		pixel_x = -32
		pixel_y = 32
		layer = 999999999999
		density = 0
obj
	Susanoo5
		icon = 'susanoo.dmi'
		icon_state = "1,1"
		pixel_y = 32
		layer = 999999999999
		density = 0
obj
	Susanoo6
		icon = 'susanoo.dmi'
		icon_state = "2,1"
		pixel_x = 32
		pixel_y = 32
		layer = 999999999999
		density = 0
obj
	Susanoo7
		icon = 'susanoo.dmi'
		icon_state = "0,2"
		pixel_x = -32
		pixel_y = 64
		layer = 999999999999
		density = 0
obj
	Susanoo8
		icon = 'susanoo.dmi'
		icon_state = "1,2"
		pixel_y = 64
		layer = 999999999999
		density = 0
obj
	Susanoo9
		icon = 'susanoo.dmi'
		icon_state = "2,2"
		pixel_x = 32
		pixel_y = 64
		layer = 999999999999
		density = 0
mob/uchiha
	verb
		DemonicSusanoo()
			set category = "Doujutsu"
			set name = "Susanoo"
			set desc = "God of the Storm: Susanoo"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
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
			if(!usr.insusanoo)
				view()<<"<font color = red>[usr]: God of the Storm.........."
				view()<<"<font color = red>[usr]: Susanoo!"
				usr.overlays += new /obj/Susanoo1/
				usr.overlays += new /obj/Susanoo2/
				usr.overlays += new /obj/Susanoo3/
				usr.overlays += new /obj/Susanoo4/
				usr.overlays += new /obj/Susanoo5/
				usr.overlays += new /obj/Susanoo6/
				usr.overlays += new /obj/Susanoo7/
				usr.overlays += new /obj/Susanoo8/
				usr.overlays += new /obj/Susanoo9/
				usr.verbs += /mob/uchiha/verb/Yata
				usr.verbs += /mob/uchiha/verb/SwordOfTotsuka
				usr.nin = usr.nin*2
				usr.tai = usr.tai*2
				usr.gen = usr.gen*2
				usr.inspecialstate = 1
				usr.insusanoo = 1
				usr.blindnessing += 1
			else if(usr.insusanoo)
				usr.nin = usr.Mnin
				usr.tai = usr.Mtai
				usr.gen = usr.Mgen
				usr.verbs -= /mob/uchiha/verb/Yata
				usr.verbs -= /mob/uchiha/verb/SwordOfTotsuka
				usr.inspecialstate = 0
				usr.insusanoo = 0
				usr.overlays -= new /obj/Susanoo1/
				usr.overlays -= new /obj/Susanoo2/
				usr.overlays -= new /obj/Susanoo3/
				usr.overlays -= new /obj/Susanoo4/
				usr.overlays -= new /obj/Susanoo5/
				usr.overlays -= new /obj/Susanoo6/
				usr.overlays -= new /obj/Susanoo7/
				usr.overlays -= new /obj/Susanoo8/
				usr.overlays -= new /obj/Susanoo9/
				usr<<"You revert Susanoo."

obj
	SwordOfTotsuka1
		icon = 'susanoo sword.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 8
					return
				if(M.Sarmor)
					M.armorhitrate += 8
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Sword Of Totsuka for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					src.loc = locate(M.x,M.y,M.z)
					M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	SwordOfTotsuka2
		icon = 'susanoo sword.dmi'
		icon_state = "tip"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 8
					return
				if(M.Sarmor)
					M.armorhitrate += 8
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Sword Of Totsuka for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					src.loc = locate(M.x,M.y,M.z)
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/uchiha
	verb
		Demon()
			set category = "Doujutsu"
			set name = "Sword Of Totsuka"
			set desc = "Sword of the Storm: Sword Of Totsuka"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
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
			if(usr.insusanoo)
				usr.firing = 1
				usr.Frozen = 1
				var/obj/SwordOfTotsuka1/K = new /obj/SwordOfTotsuka1
				var/obj/SwordOfTotsuka2/J = new /obj/SwordOfTotsuka2
				if(K)
					K.loc = usr.loc
					if(usr.dir==NORTH)
						K.x+=2
						K.y+=1
						walk(K,WEST)
					if(usr.dir==SOUTH)
						K.x-=2
						K.y-=1
						walk(K,EAST)
					if(usr.dir==WEST)
						K.y-=2
						K.x-=1
						walk(K,NORTH)
					if(usr.dir==EAST)
						K.y+=2
						K.x+=1
						walk(K,SOUTH)
					K.nin=src.nin
					K.name="Sword Of Totsuka"
					K.Move_Delay=1.4
					K.Gowner=src
				if(J)
					J.loc = usr.loc
					if(usr.dir==NORTH)
						J.x+=2
						J.y+=2
						walk(J,WEST)
					if(usr.dir==SOUTH)
						J.x-=2
						J.y-=2
						walk(J,EAST)
					if(usr.dir==WEST)
						J.y-=2
						J.x-=2
						walk(J,NORTH)
					if(usr.dir==EAST)
						J.y+=2
						J.x+=2
						walk(J,SOUTH)
					J.nin=src.nin
					J.name="Sword Of Totsuka"
					J.Move_Delay=1.4
					J.Gowner=src
				sleep(9)
				usr.firing = 0
				usr.Frozen = 0
				del(K)
				del(J)

obj
	Yata1
		icon = 'susanoo yata.dmi'
		icon_state = "0,0"
		layer = 999999999999
		density = 1
obj
	Yata2
		icon = 'susanoo yata.dmi'
		icon_state = "1,0"
		layer = 999999999999
		density = 1
obj
	Yata3
		icon = 'susanoo yata.dmi'
		icon_state = "2,0"
		layer = 999999999999
		density = 1
obj
	Yata4
		icon = 'susanoo yata.dmi'
		icon_state = "0,1"
		layer = 999999999999
		density = 1
obj
	Yata5
		icon = 'susanoo yata.dmi'
		icon_state = "1,1"
		layer = 999999999999
		density = 1
obj
	Yata6
		icon = 'susanoo yata.dmi'
		icon_state = "2,1"
		layer = 999999999999
		density = 1
obj
	Yata7
		icon = 'susanoo yata.dmi'
		icon_state = "0,2"
		layer = 999999999999
		density = 1
obj
	Yata8
		icon = 'susanoo yata.dmi'
		icon_state = "1,2"
		layer = 999999999999
		density = 1
obj
	Yata9
		icon = 'susanoo yata.dmi'
		icon_state = "2,2"
		layer = 999999999999
		density = 1
mob/uchiha
	verb
		DemonYata()
			set category = "Doujutsu"
			set name = "Yata Shield"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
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
			if(!usr.firing)
				view()<<"<font color = red>[usr]: Yata Shield!"
				usr.Frozen = 1
				usr.firing = 1
				var/obj/Yata1/A = new /obj/Yata1/
				var/obj/Yata2/B = new /obj/Yata2/
				var/obj/Yata3/C = new /obj/Yata3/
				var/obj/Yata4/D = new /obj/Yata4/
				var/obj/Yata5/E = new /obj/Yata5/
				var/obj/Yata6/F = new /obj/Yata6/
				var/obj/Yata7/G = new /obj/Yata7/
				var/obj/Yata8/H = new /obj/Yata8/
				var/obj/Yata9/I = new /obj/Yata9/
				A.loc = locate(usr.x-1, usr.y-1, usr.z)
				B.loc = locate(usr.x, usr.y-1, usr.z)
				C.loc = locate(usr.x+1, usr.y-1, usr.z)
				D.loc = locate(usr.x-1, usr.y, usr.z)
				E.loc = locate(usr.x, usr.y, usr.z)
				F.loc = locate(usr.x+1, usr.y, usr.z)
				G.loc = locate(usr.x-1, usr.y+1, usr.z)
				H.loc = locate(usr.x, usr.y+1, usr.z)
				I.loc = locate(usr.x+1, usr.y+1, usr.z)
				sleep(150)
				usr.Frozen = 0
				usr.firing = 0
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)

obj
	AMA
		icon = 'ama.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*50)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Amaterasu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)



//FIRST AMATERATSU
/*
mob/uchiha
	verb
		Amateratsu(mob/M in oview(11))
			set category = "Doujutsu"
			set name = "Amateratsu"
			set desc = "Amateratsu Shining Heaven"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(M.immortal)
				usr.inamause = 1
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.inamause = 0
				return
			if(M.Parmor)
				usr.inamause = 1
				M.armorhitrate += 7
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				usr.verbs += new /mob/uchiha/verb/AmateratsuFocus()
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.inamause = 0
				return
			if(M.Sarmor)
				usr.inamause = 1
				M.armorhitrate += 7
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				usr.verbs += new /mob/uchiha/verb/AmateratsuFocus()
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.inamause = 0
				return
			if(usr.firing)
				usr<<"Not now."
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
			if(usr.inamause)
				usr<<"Your left eye can only handle one Amateratsu use at a time!!!"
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
			if(!usr.firing)
				usr.inamause = 1
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				usr.verbs += new /mob/uchiha/verb/AmateratsuFocus()
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				M.health -= usr.nin*6
				M.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.verbs -= new /mob/uchiha/verb/AmateratsuFocus()
				usr.inamause = 0
				usr.inamafocus = 0



					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
