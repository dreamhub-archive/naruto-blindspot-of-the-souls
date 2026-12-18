mob
	var
		C1SummoningOut = 0
		C2SummoningOut = 0
		C3SummoningOut = 0
		SandKyuuMonster1Out = 0

obj
	ClayExplosion
		icon='explosion2.dmi'
		layer = MOB_LAYER+1

mob/ClayEnemys
	verb
		ClayBird1()
			set category="Ninjutsu"
			set name="C1 Bird Katsu"
			for(var/mob/ClayEnemys/ClayBird1/E)
				if(E.owner==usr)
					if(usr.C1SummoningOut)
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayExplosion/CB = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB2 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB3 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB4 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB5 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB6 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB7 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB8 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB9 = new /obj/ClayExplosion/
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						CB.owner = usr
						CB2.owner = usr
						CB3.owner = usr
						CB4.owner = usr
						CB5.owner = usr
						CB6.owner = usr
						CB7.owner = usr
						CB8.owner = usr
						CB9.owner = usr
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								E.Frozen = 1
								sleep(50)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								usr.verbs -= new /mob/ClayEnemys/verb/ClayBird1()
								usr.C1SummoningOut = 0
								usr.controlled = null
								usr.client.eye = src
								usr.inspecialstate = 0
								if(E.owner==usr)
									del(E)
								return
							M.Frozen = 1
							E.Frozen = 1
							sleep(50)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							M.health -= E.nin
							M.Frozen = 0
							M.Death(usr)
							usr.verbs -= new /mob/ClayEnemys/verb/ClayBird1()
							usr.C1SummoningOut = 0
							usr.controlled = null
							usr.client.eye = src
							usr.inspecialstate = 0
							if(E.owner==usr)
								del(E)
						sleep(50)
						E.Frozen = 1
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						usr.verbs -= new /mob/ClayEnemys/verb/ClayBird1()
						usr.C1SummoningOut = 0
						usr.controlled = null
						usr.client.eye = src
						usr.inspecialstate = 0
						if(E.owner==usr)
							del(E)
		ClaySpider1()
			set category="Ninjutsu"
			set name="C1 Spider Katsu"
			for(var/mob/ClayEnemys/ClaySpider1/E)
				if(E.owner==usr)
					if(usr.C1SummoningOut)
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayExplosion/CB = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB2 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB3 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB4 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB5 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB6 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB7 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB8 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB9 = new /obj/ClayExplosion/
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						CB.owner = usr
						CB2.owner = usr
						CB3.owner = usr
						CB4.owner = usr
						CB5.owner = usr
						CB6.owner = usr
						CB7.owner = usr
						CB8.owner = usr
						CB9.owner = usr
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								E.Frozen = 1
								sleep(50)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider1()
								usr.C1SummoningOut = 0
								usr.controlled = null
								usr.client.eye = src
								usr.inspecialstate = 0
								if(E.owner==usr)
									del(E)
								return
							M.Frozen = 1
							E.Frozen = 1
							sleep(50)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							M.health -= E.nin
							M.Frozen = 0
							M.Death(usr)
							usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider1()
							usr.C1SummoningOut = 0
							usr.controlled = null
							usr.client.eye = src
							usr.inspecialstate = 0
							if(E.owner==usr)
								del(E)
						sleep(50)
						E.Frozen = 1
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider1()
						usr.C1SummoningOut = 0
						usr.controlled = null
						usr.client.eye = src
						usr.inspecialstate = 0
						if(E.owner==usr)
							del(E)
		ClayBird2()
			set category="Ninjutsu"
			set name="C2 Bird Katsu"
			for(var/mob/ClayEnemys/ClayBird2/E)
				if(E.owner==usr)
					if(usr.C2SummoningOut)
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayExplosion/CB = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB2 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB3 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB4 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB5 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB6 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB7 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB8 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB9 = new /obj/ClayExplosion/
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						CB.owner = usr
						CB2.owner = usr
						CB3.owner = usr
						CB4.owner = usr
						CB5.owner = usr
						CB6.owner = usr
						CB7.owner = usr
						CB8.owner = usr
						CB9.owner = usr
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								E.Frozen = 1
								sleep(50)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								usr.verbs -= new /mob/ClayEnemys/verb/ClayBird2()
								usr.C2SummoningOut = 0
								usr.controlled = null
								usr.client.eye = src
								usr.inspecialstate = 0
								if(E.owner==usr)
									del(E)
								return
							M.Frozen = 1
							E.Frozen = 1
							sleep(50)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							M.health -= E.nin
							M.Frozen = 0
							M.Death(usr)
							usr.verbs -= new /mob/ClayEnemys/verb/ClayBird2()
							usr.C2SummoningOut = 0
							usr.controlled = null
							usr.client.eye = src
							usr.inspecialstate = 0
							if(E.owner==usr)
								del(E)
						sleep(50)
						E.Frozen = 1
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						usr.verbs -= new /mob/ClayEnemys/verb/ClayBird2()
						usr.C2SummoningOut = 0
						usr.controlled = null
						usr.client.eye = src
						usr.inspecialstate = 0
						if(E.owner==usr)
							del(E)
		ClaySpider2()
			set category="Ninjutsu"
			set name="C2 Spider Katsu"
			for(var/mob/ClayEnemys/ClaySpider2/E)
				if(E.owner==usr)
					if(usr.C2SummoningOut)
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayExplosion/CB = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB2 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB3 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB4 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB5 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB6 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB7 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB8 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB9 = new /obj/ClayExplosion/
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						CB.owner = usr
						CB2.owner = usr
						CB3.owner = usr
						CB4.owner = usr
						CB5.owner = usr
						CB6.owner = usr
						CB7.owner = usr
						CB8.owner = usr
						CB9.owner = usr
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								E.Frozen = 1
								sleep(50)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider2()
								usr.C2SummoningOut = 0
								usr.controlled = null
								usr.client.eye = src
								usr.inspecialstate = 0
								if(E.owner==usr)
									del(E)
								return
							M.Frozen = 1
							E.Frozen = 1
							sleep(50)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							M.health -= E.nin
							M.Frozen = 0
							M.Death(usr)
							usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider2()
							usr.C2SummoningOut = 0
							usr.controlled = null
							usr.client.eye = src
							usr.inspecialstate = 0
							if(E.owner==usr)
								del(E)
						sleep(50)
						E.Frozen = 1
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider2()
						usr.C2SummoningOut = 0
						usr.controlled = null
						usr.client.eye = src
						usr.inspecialstate = 0
						if(E.owner==usr)
							del(E)
		ClayMonster2()
			set category="Ninjutsu"
			set name="C2 Monster Katsu"
			for(var/mob/ClayEnemys/ClayMonster2/E)
				if(E.owner==usr)
					if(usr.C2SummoningOut)
						usr.overlays -= 'C2 Clay Monster Trail.dmi'
						usr.overlays -= 'C2 Clay Monster Trail.dmi'
						usr.overlays -= 'C2 Clay Monster Trail.dmi'
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayExplosion/CB = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB2 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB3 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB4 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB5 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB6 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB7 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB8 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB9 = new /obj/ClayExplosion/
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						CB.owner = usr
						CB2.owner = usr
						CB3.owner = usr
						CB4.owner = usr
						CB5.owner = usr
						CB6.owner = usr
						CB7.owner = usr
						CB8.owner = usr
						CB9.owner = usr
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								E.Frozen = 1
								sleep(50)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								usr.verbs -= new /mob/ClayEnemys/verb/ClayMonster2()
								usr.C2SummoningOut = 0
								usr.controlled = null
								usr.client.eye = src
								usr.inspecialstate = 0
								if(E.owner==usr)
									del(E)
								return
							M.Frozen = 1
							E.Frozen = 1
							sleep(50)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							M.health -= E.nin
							M.Frozen = 0
							M.Death(usr)
							usr.verbs -= new /mob/ClayEnemys/verb/ClayMonster2()
							usr.C2SummoningOut = 0
							usr.controlled = null
							usr.client.eye = src
							usr.inspecialstate = 0
							if(E.owner==usr)
								del(E)
						sleep(50)
						E.Frozen = 1
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						usr.verbs -= new /mob/ClayEnemys/verb/ClayMonster2()
						usr.C2SummoningOut = 0
						usr.controlled = null
						usr.client.eye = src
						usr.inspecialstate = 0
						if(E.owner==usr)
							del(E)
		ClayMine2()
			set category="Ninjutsu"
			set name="C2 Mine Katsu"
			for(var/obj/claymine/E)
				if(E.Gowner==usr)
					if(!usr.firing)
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayExplosion/CB = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB2 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB3 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB4 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB5 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB6 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB7 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB8 = new /obj/ClayExplosion/
						var/obj/ClayExplosion/CB9 = new /obj/ClayExplosion/
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						CB.owner = usr
						CB2.owner = usr
						CB3.owner = usr
						CB4.owner = usr
						CB5.owner = usr
						CB6.owner = usr
						CB7.owner = usr
						CB8.owner = usr
						CB9.owner = usr
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								sleep(2)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								usr.C2SummoningOut = 0
								del(E)
								return
							M.Frozen = 1
							sleep(2)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							M.health -= usr.ClayMineDamage
							M.Frozen = 0
							M.Death(usr)
							usr.C2SummoningOut = 0
							del(E)
						sleep(2)
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						usr.C2SummoningOut = 0
						del(E)
		GamaBomb3()
			set category="Ninjutsu"
			set name="C3 GamaBomb Katsu"
			for(var/mob/ClayEnemys/GamaBomb3/E)
				if(E.owner==usr)
					if(usr.C3SummoningOut)
						view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Katsu!","chat")
						var/obj/ClayBodyBomb/CB = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB2 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB3 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB4 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB5 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB6 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB7 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB8 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB9 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB10 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB11 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB12 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB13 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB14 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB15 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB16 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB17 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB18 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB19 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB20 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB21 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB22 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB23 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB24 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB25 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB26 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB27 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB28 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB29 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB30 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB31 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB32 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB33 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB34 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB35 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB36 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB37 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB38 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB39 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB40 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB41 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB42 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB43 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB44 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB45 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB46 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB47 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB48 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB49 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB50 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB51 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB52 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB53 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB54 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB55 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB56 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB57 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB58 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB59 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB60 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB61 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB62 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB63 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB64 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB65 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB66 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB67 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB68 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB69 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB70 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB71 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB72 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB73 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB74 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB75 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB76 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB77 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB78 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB79 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB80 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB81 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB82 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB83 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB84 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB85 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB86 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB87 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB88 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB89 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB90 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB91 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB92 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB93 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB94 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB95 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB96 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB97 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB98 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB99 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB100 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB101 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB102 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB103 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB104 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB105 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB106 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB107 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB108 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB109 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB110 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB111 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB112 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB113 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB114 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB115 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB116 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB117 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB118 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB119 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB120 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB121 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB122 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB123 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB124 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB125 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB126 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB127 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB128 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB129 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB130 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB131 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB132 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB133 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB134 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB135 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB136 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB137 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB138 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB139 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB140 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB141 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB142 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB143 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB144 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB145 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB146 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB147 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB148 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB149 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB150 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB151 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB152 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB153 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB154 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB155 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB156 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB157 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB158 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB159 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB160 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB161 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB162 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB163 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB164 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB165 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB166 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB167 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB168 = new /obj/ClayBodyBomb/
						var/obj/ClayBodyBomb/CB169 = new /obj/ClayBodyBomb/
						CB169.owner=usr
						CB168.owner=usr
						CB167.owner=usr
						CB166.owner=usr
						CB165.owner=usr
						CB164.owner=usr
						CB163.owner=usr
						CB162.owner=usr
						CB161.owner=usr
						CB160.owner=usr
						CB159.owner=usr
						CB158.owner=usr
						CB157.owner=usr
						CB156.owner=usr
						CB155.owner=usr
						CB154.owner=usr
						CB153.owner=usr
						CB152.owner=usr
						CB151.owner=usr
						CB150.owner=usr
						CB149.owner=usr
						CB148.owner=usr
						CB147.owner=usr
						CB146.owner=usr
						CB145.owner=usr
						CB144.owner=usr
						CB143.owner=usr
						CB142.owner=usr
						CB141.owner=usr
						CB140.owner=usr
						CB139.owner=usr
						CB138.owner=usr
						CB137.owner=usr
						CB136.owner=usr
						CB135.owner=usr
						CB134.owner=usr
						CB133.owner=usr
						CB132.owner=usr
						CB131.owner=usr
						CB130.owner=usr
						CB129.owner=usr
						CB128.owner=usr
						CB127.owner=usr
						CB126.owner=usr
						CB125.owner=usr
						CB124.owner=usr
						CB123.owner=usr
						CB122.owner=usr
						CB121.owner=usr
						CB120.owner=usr
						CB119.owner=usr
						CB118.owner=usr
						CB117.owner=usr
						CB116.owner=usr
						CB115.owner=usr
						CB114.owner=usr
						CB113.owner=usr
						CB112.owner=usr
						CB111.owner=usr
						CB110.owner=usr
						CB109.owner=usr
						CB108.owner=usr
						CB107.owner=usr
						CB106.owner=usr
						CB105.owner=usr
						CB104.owner=usr
						CB103.owner=usr
						CB102.owner=usr
						CB101.owner=usr
						CB100.owner=usr
						CB99.owner=usr
						CB98.owner=usr
						CB97.owner=usr
						CB96.owner=usr
						CB95.owner=usr
						CB94.owner=usr
						CB93.owner=usr
						CB92.owner=usr
						CB91.owner=usr
						CB90.owner=usr
						CB89.owner=usr
						CB88.owner=usr
						CB87.owner=usr
						CB86.owner=usr
						CB85.owner=usr
						CB84.owner=usr
						CB83.owner=usr
						CB82.owner=usr
						CB81.owner=usr
						CB80.owner=usr
						CB79.owner=usr
						CB78.owner=usr
						CB77.owner=usr
						CB76.owner=usr
						CB75.owner=usr
						CB74.owner=usr
						CB73.owner=usr
						CB72.owner=usr
						CB71.owner=usr
						CB70.owner=usr
						CB69.owner=usr
						CB68.owner=usr
						CB67.owner=usr
						CB66.owner=usr
						CB65.owner=usr
						CB64.owner=usr
						CB63.owner=usr
						CB62.owner=usr
						CB61.owner=usr
						CB60.owner=usr
						CB59.owner=usr
						CB58.owner=usr
						CB57.owner=usr
						CB56.owner=usr
						CB55.owner=usr
						CB54.owner=usr
						CB53.owner=usr
						CB52.owner=usr
						CB51.owner=usr
						CB50.owner=usr
						CB49.owner=usr
						CB48.owner=usr
						CB47.owner=usr
						CB46.owner=usr
						CB45.owner=usr
						CB44.owner=usr
						CB43.owner=usr
						CB42.owner=usr
						CB41.owner=usr
						CB40.owner=usr
						CB39.owner=usr
						CB38.owner=usr
						CB37.owner=usr
						CB36.owner=usr
						CB35.owner=usr
						CB34.owner=usr
						CB33.owner=usr
						CB32.owner=usr
						CB31.owner=usr
						CB30.owner=usr
						CB29.owner=usr
						CB28.owner=usr
						CB27.owner=usr
						CB26.owner=usr
						CB25.owner=usr
						CB24.owner=usr
						CB23.owner=usr
						CB22.owner=usr
						CB21.owner=usr
						CB20.owner=usr
						CB19.owner=usr
						CB18.owner=usr
						CB17.owner=usr
						CB16.owner=usr
						CB15.owner=usr
						CB14.owner=usr
						CB13.owner=usr
						CB12.owner=usr
						CB11.owner=usr
						CB10.owner=usr
						CB9.owner=usr
						CB8.owner=usr
						CB7.owner=usr
						CB6.owner=usr
						CB5.owner=usr
						CB4.owner=usr
						CB3.owner=usr
						CB2.owner=usr
						CB.owner=usr
						CB169.loc = locate(E.x+1,E.y-6,E.z)
						CB168.loc = locate(E.x+1,E.y+6,E.z)
						CB167.loc = locate(E.x+2,E.y-6,E.z)
						CB166.loc = locate(E.x+2,E.y+6,E.z)
						CB165.loc = locate(E.x+3,E.y-6,E.z)
						CB164.loc = locate(E.x+3,E.y+6,E.z)
						CB163.loc = locate(E.x+4,E.y-6,E.z)
						CB162.loc = locate(E.x+4,E.y+6,E.z)
						CB161.loc = locate(E.x+5,E.y-6,E.z)
						CB160.loc = locate(E.x+5,E.y+6,E.z)
						CB159.loc = locate(E.x+6,E.y-6,E.z)
						CB158.loc = locate(E.x+6,E.y-5,E.z)
						CB157.loc = locate(E.x+6,E.y-4,E.z)
						CB156.loc = locate(E.x+6,E.y-3,E.z)
						CB155.loc = locate(E.x+6,E.y-2,E.z)
						CB154.loc = locate(E.x+6,E.y-1,E.z)
						CB153.loc = locate(E.x+6,E.y,E.z)
						CB152.loc = locate(E.x+6,E.y+1,E.z)
						CB151.loc = locate(E.x+6,E.y+2,E.z)
						CB150.loc = locate(E.x+6,E.y+3,E.z)
						CB149.loc = locate(E.x+6,E.y+4,E.z)
						CB148.loc = locate(E.x+6,E.y+5,E.z)
						CB147.loc = locate(E.x+6,E.y+6,E.z)
						CB146.loc = locate(E.x,E.y-6,E.z)
						CB145.loc = locate(E.x,E.y+6,E.z)
						CB144.loc = locate(E.x-1,E.y-6,E.z)
						CB143.loc = locate(E.x-1,E.y+6,E.z)
						CB142.loc = locate(E.x-2,E.y-6,E.z)
						CB141.loc = locate(E.x-2,E.y+6,E.z)
						CB140.loc = locate(E.x-3,E.y-6,E.z)
						CB139.loc = locate(E.x-3,E.y+6,E.z)
						CB138.loc = locate(E.x-4,E.y-6,E.z)
						CB137.loc = locate(E.x-4,E.y+6,E.z)
						CB136.loc = locate(E.x-5,E.y-6,E.z)
						CB135.loc = locate(E.x-5,E.y+6,E.z)
						CB134.loc = locate(E.x-6,E.y-6,E.z)
						CB133.loc = locate(E.x-6,E.y-5,E.z)
						CB132.loc = locate(E.x-6,E.y-4,E.z)
						CB131.loc = locate(E.x-6,E.y-3,E.z)
						CB130.loc = locate(E.x-6,E.y-2,E.z)
						CB129.loc = locate(E.x-6,E.y-1,E.z)
						CB128.loc = locate(E.x-6,E.y,E.z)
						CB127.loc = locate(E.x-6,E.y+1,E.z)
						CB126.loc = locate(E.x-6,E.y+2,E.z)
						CB125.loc = locate(E.x-6,E.y+3,E.z)
						CB124.loc = locate(E.x-6,E.y+4,E.z)
						CB123.loc = locate(E.x-6,E.y+5,E.z)
						CB122.loc = locate(E.x-6,E.y+6,E.z)
						CB121.loc = locate(E.x+1,E.y-5,E.z)
						CB120.loc = locate(E.x+1,E.y+5,E.z)
						CB119.loc = locate(E.x+2,E.y-5,E.z)
						CB118.loc = locate(E.x+2,E.y+5,E.z)
						CB117.loc = locate(E.x+3,E.y-5,E.z)
						CB116.loc = locate(E.x+3,E.y+5,E.z)
						CB115.loc = locate(E.x+4,E.y-5,E.z)
						CB114.loc = locate(E.x+4,E.y+5,E.z)
						CB113.loc = locate(E.x+5,E.y-5,E.z)
						CB112.loc = locate(E.x+5,E.y-4,E.z)
						CB111.loc = locate(E.x+5,E.y-3,E.z)
						CB110.loc = locate(E.x+5,E.y-2,E.z)
						CB109.loc = locate(E.x+5,E.y-1,E.z)
						CB108.loc = locate(E.x+5,E.y,E.z)
						CB107.loc = locate(E.x+5,E.y+1,E.z)
						CB106.loc = locate(E.x+5,E.y+2,E.z)
						CB105.loc = locate(E.x+5,E.y+3,E.z)
						CB104.loc = locate(E.x+5,E.y+4,E.z)
						CB103.loc = locate(E.x+5,E.y+5,E.z)
						CB102.loc = locate(E.x,E.y-5,E.z)
						CB101.loc = locate(E.x,E.y+5,E.z)
						CB100.loc = locate(E.x-1,E.y-5,E.z)
						CB99.loc = locate(E.x-1,E.y+5,E.z)
						CB98.loc = locate(E.x-2,E.y-5,E.z)
						CB97.loc = locate(E.x-2,E.y+5,E.z)
						CB96.loc = locate(E.x-3,E.y-5,E.z)
						CB95.loc = locate(E.x-3,E.y+5,E.z)
						CB94.loc = locate(E.x-4,E.y-5,E.z)
						CB93.loc = locate(E.x-4,E.y+5,E.z)
						CB92.loc = locate(E.x-5,E.y-5,E.z)
						CB91.loc = locate(E.x-5,E.y-4,E.z)
						CB90.loc = locate(E.x-5,E.y-3,E.z)
						CB89.loc = locate(E.x-5,E.y-2,E.z)
						CB88.loc = locate(E.x-5,E.y-1,E.z)
						CB87.loc = locate(E.x-5,E.y,E.z)
						CB86.loc = locate(E.x-5,E.y+1,E.z)
						CB85.loc = locate(E.x-5,E.y+2,E.z)
						CB84.loc = locate(E.x-5,E.y+3,E.z)
						CB83.loc = locate(E.x-5,E.y+4,E.z)
						CB82.loc = locate(E.x-5,E.y+5,E.z)
						CB81.loc = locate(E.x+4,E.y,E.z)
						CB80.loc = locate(E.x+4,E.y-1,E.z)
						CB79.loc = locate(E.x+4,E.y+1,E.z)
						CB78.loc = locate(E.x+4,E.y-2,E.z)
						CB77.loc = locate(E.x+4,E.y+2,E.z)
						CB76.loc = locate(E.x+4,E.y-3,E.z)
						CB75.loc = locate(E.x+4,E.y+3,E.z)
						CB74.loc = locate(E.x+4,E.y-4,E.z)
						CB73.loc = locate(E.x+4,E.y+4,E.z)
						CB72.loc = locate(E.x+3,E.y-4,E.z)
						CB71.loc = locate(E.x+3,E.y+4,E.z)
						CB70.loc = locate(E.x+2,E.y-4,E.z)
						CB69.loc = locate(E.x+2,E.y+4,E.z)
						CB68.loc = locate(E.x+1,E.y-4,E.z)
						CB67.loc = locate(E.x+1,E.y+4,E.z)
						CB66.loc = locate(E.x,E.y-4,E.z)
						CB65.loc = locate(E.x,E.y+4,E.z)
						CB64.loc = locate(E.x-1,E.y-4,E.z)
						CB63.loc = locate(E.x-1,E.y+4,E.z)
						CB62.loc = locate(E.x-2,E.y-4,E.z)
						CB61.loc = locate(E.x-2,E.y+4,E.z)
						CB60.loc = locate(E.x-3,E.y-4,E.z)
						CB59.loc = locate(E.x-3,E.y+4,E.z)
						CB58.loc = locate(E.x-4,E.y-4,E.z)
						CB57.loc = locate(E.x-4,E.y-3,E.z)
						CB56.loc = locate(E.x-4,E.y-2,E.z)
						CB55.loc = locate(E.x-4,E.y-1,E.z)
						CB54.loc = locate(E.x-4,E.y,E.z)
						CB53.loc = locate(E.x-4,E.y+1,E.z)
						CB52.loc = locate(E.x-4,E.y+2,E.z)
						CB51.loc = locate(E.x-4,E.y+3,E.z)
						CB50.loc = locate(E.x-4,E.y+4,E.z)
						CB49.loc = locate(E.x+3,E.y,E.z)
						CB48.loc = locate(E.x+3,E.y+3,E.z)
						CB47.loc = locate(E.x+3,E.y-1,E.z)
						CB46.loc = locate(E.x+3,E.y+1,E.z)
						CB45.loc = locate(E.x+3,E.y-2,E.z)
						CB44.loc = locate(E.x+3,E.y+2,E.z)
						CB43.loc = locate(E.x+3,E.y-3,E.z)
						CB42.loc = locate(E.x,E.y+3,E.z)
						CB41.loc = locate(E.x+2,E.y-3,E.z)
						CB40.loc = locate(E.x+2,E.y+3,E.z)
						CB39.loc = locate(E.x+1,E.y-3,E.z)
						CB38.loc = locate(E.x+1,E.y+3,E.z)
						CB37.loc = locate(E.x-1,E.y-3,E.z)
						CB36.loc = locate(E.x-1,E.y+3,E.z)
						CB35.loc = locate(E.x-2,E.y-3,E.z)
						CB34.loc = locate(E.x-2,E.y+3,E.z)
						CB33.loc = locate(E.x-3,E.y-3,E.z)
						CB32.loc = locate(E.x-3,E.y-2,E.z)
						CB31.loc = locate(E.x-3,E.y-1,E.z)
						CB30.loc = locate(E.x,E.y-3,E.z)
						CB29.loc = locate(E.x-3,E.y,E.z)
						CB28.loc = locate(E.x-3,E.y+1,E.z)
						CB27.loc = locate(E.x-3,E.y+2,E.z)
						CB26.loc = locate(E.x-3,E.y+3,E.z)
						CB25.loc = locate(E.x+1,E.y+2,E.z)
						CB24.loc = locate(E.x+1,E.y-2,E.z)
						CB23.loc = locate(E.x,E.y+2,E.z)
						CB22.loc = locate(E.x,E.y-2,E.z)
						CB21.loc = locate(E.x-1,E.y-2,E.z)
						CB20.loc = locate(E.x-1,E.y+2,E.z)
						CB19.loc = locate(E.x+2,E.y-2,E.z)
						CB18.loc = locate(E.x+2,E.y-1,E.z)
						CB17.loc = locate(E.x+2,E.y,E.z)
						CB16.loc = locate(E.x+2,E.y+1,E.z)
						CB15.loc = locate(E.x+2,E.y+2,E.z)
						CB14.loc = locate(E.x-2,E.y-2,E.z)
						CB13.loc = locate(E.x-2,E.y-1,E.z)
						CB12.loc = locate(E.x-2,E.y,E.z)
						CB11.loc = locate(E.x-2,E.y+1,E.z)
						CB10.loc = locate(E.x-2,E.y+2,E.z)
						CB9.loc = locate(E.x-1,E.y-1,E.z)
						CB8.loc = locate(E.x-1,E.y+1,E.z)
						CB7.loc = locate(E.x+1,E.y-1,E.z)
						CB6.loc = locate(E.x+1,E.y+1,E.z)
						CB5.loc = locate(E.x-1,E.y,E.z)
						CB4.loc = locate(E.x+1,E.y,E.z)
						CB3.loc = locate(E.x,E.y-1,E.z)
						CB2.loc = locate(E.x,E.y+1,E.z)
						CB.loc = locate(E.x,E.y,E.z)
						for(var/mob/M in oview(6,E))
							if(M.immortal)
								E.Frozen = 1
								sleep(50)
								del(CB)
								del(CB2)
								del(CB3)
								del(CB4)
								del(CB5)
								del(CB6)
								del(CB7)
								del(CB8)
								del(CB9)
								del(CB10)
								del(CB11)
								del(CB12)
								del(CB13)
								del(CB14)
								del(CB15)
								del(CB16)
								del(CB17)
								del(CB18)
								del(CB19)
								del(CB20)
								del(CB21)
								del(CB22)
								del(CB23)
								del(CB24)
								del(CB25)
								del(CB26)
								del(CB27)
								del(CB28)
								del(CB29)
								del(CB30)
								del(CB31)
								del(CB32)
								del(CB33)
								del(CB34)
								del(CB35)
								del(CB36)
								del(CB37)
								del(CB38)
								del(CB39)
								del(CB40)
								del(CB41)
								del(CB42)
								del(CB43)
								del(CB44)
								del(CB45)
								del(CB46)
								del(CB47)
								del(CB48)
								del(CB49)
								del(CB50)
								del(CB51)
								del(CB52)
								del(CB53)
								del(CB54)
								del(CB55)
								del(CB56)
								del(CB57)
								del(CB58)
								del(CB59)
								del(CB60)
								del(CB61)
								del(CB62)
								del(CB63)
								del(CB64)
								del(CB65)
								del(CB66)
								del(CB67)
								del(CB68)
								del(CB69)
								del(CB70)
								del(CB71)
								del(CB72)
								del(CB73)
								del(CB74)
								del(CB75)
								del(CB76)
								del(CB77)
								del(CB78)
								del(CB79)
								del(CB80)
								del(CB81)
								del(CB82)
								del(CB83)
								del(CB84)
								del(CB85)
								del(CB86)
								del(CB87)
								del(CB88)
								del(CB89)
								del(CB90)
								del(CB91)
								del(CB92)
								del(CB93)
								del(CB94)
								del(CB95)
								del(CB96)
								del(CB97)
								del(CB98)
								del(CB99)
								del(CB100)
								del(CB101)
								del(CB102)
								del(CB103)
								del(CB104)
								del(CB105)
								del(CB106)
								del(CB107)
								del(CB108)
								del(CB109)
								del(CB110)
								del(CB111)
								del(CB112)
								del(CB113)
								del(CB114)
								del(CB115)
								del(CB116)
								del(CB117)
								del(CB118)
								del(CB119)
								del(CB120)
								del(CB121)
								del(CB122)
								del(CB123)
								del(CB124)
								del(CB125)
								del(CB126)
								del(CB127)
								del(CB128)
								del(CB129)
								del(CB130)
								del(CB131)
								del(CB132)
								del(CB133)
								del(CB134)
								del(CB135)
								del(CB136)
								del(CB137)
								del(CB138)
								del(CB139)
								del(CB140)
								del(CB141)
								del(CB142)
								del(CB143)
								del(CB144)
								del(CB145)
								del(CB146)
								del(CB147)
								del(CB148)
								del(CB149)
								del(CB150)
								del(CB151)
								del(CB152)
								del(CB153)
								del(CB154)
								del(CB155)
								del(CB156)
								del(CB157)
								del(CB158)
								del(CB159)
								del(CB160)
								del(CB161)
								del(CB162)
								del(CB163)
								del(CB164)
								del(CB165)
								del(CB166)
								del(CB167)
								del(CB168)
								del(CB169)
								usr.verbs -= new /mob/ClayEnemys/verb/GamaBomb3()
								usr.C3SummoningOut = 0
								if(E.owner==usr)
									del(E)
								return
							M.Frozen = 1
							E.Frozen = 1
							sleep(50)
							del(CB)
							del(CB2)
							del(CB3)
							del(CB4)
							del(CB5)
							del(CB6)
							del(CB7)
							del(CB8)
							del(CB9)
							del(CB10)
							del(CB11)
							del(CB12)
							del(CB13)
							del(CB14)
							del(CB15)
							del(CB16)
							del(CB17)
							del(CB18)
							del(CB19)
							del(CB20)
							del(CB21)
							del(CB22)
							del(CB23)
							del(CB24)
							del(CB25)
							del(CB26)
							del(CB27)
							del(CB28)
							del(CB29)
							del(CB30)
							del(CB31)
							del(CB32)
							del(CB33)
							del(CB34)
							del(CB35)
							del(CB36)
							del(CB37)
							del(CB38)
							del(CB39)
							del(CB40)
							del(CB41)
							del(CB42)
							del(CB43)
							del(CB44)
							del(CB45)
							del(CB46)
							del(CB47)
							del(CB48)
							del(CB49)
							del(CB50)
							del(CB51)
							del(CB52)
							del(CB53)
							del(CB54)
							del(CB55)
							del(CB56)
							del(CB57)
							del(CB58)
							del(CB59)
							del(CB60)
							del(CB61)
							del(CB62)
							del(CB63)
							del(CB64)
							del(CB65)
							del(CB66)
							del(CB67)
							del(CB68)
							del(CB69)
							del(CB70)
							del(CB71)
							del(CB72)
							del(CB73)
							del(CB74)
							del(CB75)
							del(CB76)
							del(CB77)
							del(CB78)
							del(CB79)
							del(CB80)
							del(CB81)
							del(CB82)
							del(CB83)
							del(CB84)
							del(CB85)
							del(CB86)
							del(CB87)
							del(CB88)
							del(CB89)
							del(CB90)
							del(CB91)
							del(CB92)
							del(CB93)
							del(CB94)
							del(CB95)
							del(CB96)
							del(CB97)
							del(CB98)
							del(CB99)
							del(CB100)
							del(CB101)
							del(CB102)
							del(CB103)
							del(CB104)
							del(CB105)
							del(CB106)
							del(CB107)
							del(CB108)
							del(CB109)
							del(CB110)
							del(CB111)
							del(CB112)
							del(CB113)
							del(CB114)
							del(CB115)
							del(CB116)
							del(CB117)
							del(CB118)
							del(CB119)
							del(CB120)
							del(CB121)
							del(CB122)
							del(CB123)
							del(CB124)
							del(CB125)
							del(CB126)
							del(CB127)
							del(CB128)
							del(CB129)
							del(CB130)
							del(CB131)
							del(CB132)
							del(CB133)
							del(CB134)
							del(CB135)
							del(CB136)
							del(CB137)
							del(CB138)
							del(CB139)
							del(CB140)
							del(CB141)
							del(CB142)
							del(CB143)
							del(CB144)
							del(CB145)
							del(CB146)
							del(CB147)
							del(CB148)
							del(CB149)
							del(CB150)
							del(CB151)
							del(CB152)
							del(CB153)
							del(CB154)
							del(CB155)
							del(CB156)
							del(CB157)
							del(CB158)
							del(CB159)
							del(CB160)
							del(CB161)
							del(CB162)
							del(CB163)
							del(CB164)
							del(CB165)
							del(CB166)
							del(CB167)
							del(CB168)
							del(CB169)
							M.health -= E.nin*30
							M.Frozen = 0
							M.Death(usr)
							usr.verbs -= new /mob/ClayEnemys/verb/GamaBomb3()
							usr.C3SummoningOut = 0
							if(E.owner==usr)
								del(E)
						sleep(50)
						E.Frozen = 1
						del(CB)
						del(CB2)
						del(CB3)
						del(CB4)
						del(CB5)
						del(CB6)
						del(CB7)
						del(CB8)
						del(CB9)
						del(CB10)
						del(CB11)
						del(CB12)
						del(CB13)
						del(CB14)
						del(CB15)
						del(CB16)
						del(CB17)
						del(CB18)
						del(CB19)
						del(CB20)
						del(CB21)
						del(CB22)
						del(CB23)
						del(CB24)
						del(CB25)
						del(CB26)
						del(CB27)
						del(CB28)
						del(CB29)
						del(CB30)
						del(CB31)
						del(CB32)
						del(CB33)
						del(CB34)
						del(CB35)
						del(CB36)
						del(CB37)
						del(CB38)
						del(CB39)
						del(CB40)
						del(CB41)
						del(CB42)
						del(CB43)
						del(CB44)
						del(CB45)
						del(CB46)
						del(CB47)
						del(CB48)
						del(CB49)
						del(CB50)
						del(CB51)
						del(CB52)
						del(CB53)
						del(CB54)
						del(CB55)
						del(CB56)
						del(CB57)
						del(CB58)
						del(CB59)
						del(CB60)
						del(CB61)
						del(CB62)
						del(CB63)
						del(CB64)
						del(CB65)
						del(CB66)
						del(CB67)
						del(CB68)
						del(CB69)
						del(CB70)
						del(CB71)
						del(CB72)
						del(CB73)
						del(CB74)
						del(CB75)
						del(CB76)
						del(CB77)
						del(CB78)
						del(CB79)
						del(CB80)
						del(CB81)
						del(CB82)
						del(CB83)
						del(CB84)
						del(CB85)
						del(CB86)
						del(CB87)
						del(CB88)
						del(CB89)
						del(CB90)
						del(CB91)
						del(CB92)
						del(CB93)
						del(CB94)
						del(CB95)
						del(CB96)
						del(CB97)
						del(CB98)
						del(CB99)
						del(CB100)
						del(CB101)
						del(CB102)
						del(CB103)
						del(CB104)
						del(CB105)
						del(CB106)
						del(CB107)
						del(CB108)
						del(CB109)
						del(CB110)
						del(CB111)
						del(CB112)
						del(CB113)
						del(CB114)
						del(CB115)
						del(CB116)
						del(CB117)
						del(CB118)
						del(CB119)
						del(CB120)
						del(CB121)
						del(CB122)
						del(CB123)
						del(CB124)
						del(CB125)
						del(CB126)
						del(CB127)
						del(CB128)
						del(CB129)
						del(CB130)
						del(CB131)
						del(CB132)
						del(CB133)
						del(CB134)
						del(CB135)
						del(CB136)
						del(CB137)
						del(CB138)
						del(CB139)
						del(CB140)
						del(CB141)
						del(CB142)
						del(CB143)
						del(CB144)
						del(CB145)
						del(CB146)
						del(CB147)
						del(CB148)
						del(CB149)
						del(CB150)
						del(CB151)
						del(CB152)
						del(CB153)
						del(CB154)
						del(CB155)
						del(CB156)
						del(CB157)
						del(CB158)
						del(CB159)
						del(CB160)
						del(CB161)
						del(CB162)
						del(CB163)
						del(CB164)
						del(CB165)
						del(CB166)
						del(CB167)
						del(CB168)
						del(CB169)
						usr.verbs -= new /mob/ClayEnemys/verb/GamaBomb3()
						usr.C3SummoningOut = 0
						if(E.owner==usr)
							del(E)
mob/SandEnemys
	verb
		SandKyuuMonster1()
			set category="Ninjutsu"
			set name="Monster Sand Kyuu"
			for(var/mob/SandEnemys/SandKyuuMonster1/E)
				if(E.owner==usr)
					if(usr.SandKyuuMonster1Out)
						for(var/mob/M in oview(1,E))
							view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Sand Kyuu!","chat")
							view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Sand Kyuu!","chat")
							usr.KyuuN += 1
							M.overlays+='kyuu.dmi'
							M.captured=1
							usr.Chakragain()
							M.Frozen=1
							E.Frozen = 1
							sleep(100)
							view(usr) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Sand Sousou!","chat")
							view(E) <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Sand Sousou!","chat")
							M.captured=0
							M.Frozen=0
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							usr.firing=0
							M.health -= E.nin
							M.Death(usr)
							usr.verbs -= new /mob/SandEnemys/verb/SandKyuuMonster1()
							usr.SandKyuuMonster1Out = 0
							usr.controlled = null
							usr.client.eye = src
							usr.inspecialstate = 0
							if(E.owner==usr)
								del(E)
							return

mob
	ClayEnemys
		ClayBird1
			human = 1
			NPC = 1
			icon='exsplosiveclaybird.dmi'

			proc/Die()
				flick("smoke2",src)
				del(src)
		ClaySpider1
			human = 1
			NPC = 1
			icon='exsplosiveclayspider.dmi'

			proc/Die()
				flick("smoke2",src)
				del(src)
		ClayBird2
			human = 1
			NPC = 1
			icon='C2 Clay Bird.dmi'

			proc/Die()
				flick("smoke2",src)
				del(src)
		ClaySpider2
			human = 1
			NPC = 1
			icon='C2 Clay Spider.dmi'

			proc/Die()
				flick("smoke2",src)
				del(src)
		ClayMonster2
			human = 1
			C2Monster = 1
			NPC = 1
			icon='C2 Clay Monster.dmi'

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == owner||M == src.original||M.name==src.name)
						return
					else
						if(src.firing)
							return
						var/mob/P = M
						var/Damage = src.tai
						src.firing=1
						if(P.Kaiten)
							del(src)
						if(P.immortal)
							return
						if(P.Parmor)
							P.armorhitrate += 1
							return
						if(P.Sarmor)
							P.armorhitrate += 1
							return
						if(P.drunk&&P.NonClan)
							view()<<"[M] dodges [src]'s attack"
							sleep(13)
							src.firing=0
							return
						P.health -= Damage
						view() << "The [src] attacks [M] for [Damage]!"
						P.Death(src)
						sleep(10)
						src.firing=0
		GamaBomb3
			human = 1
			NPC = 1
			New()
				..()
				src.bigicon(list(src.icon,'C3 GamaBomb.dmi'))

			proc/Die()
				flick("smoke2",src)
				del(src)
obj
	claytrail
		name = "Clay Monster Trail"
		icon = 'C2ClayMonsterClayTrail.dmi'
		New()
			spawn(rand(30,50))
			del src
mob
	SandEnemys
		SandKyuuMonster1
			human = 1
			NPC = 1
			icon='Sand Kyuu Monster.dmi'

			proc/Die()
				flick("smoke2",src)
				del(src)

mob/Deidara
	verb
		C1Summoning()
			set category = "Ninjutsu"
			set name = "C1 Summoning"
			if(usr.C1SummoningOut)
				usr.verbs -= new /mob/ClayEnemys/verb/ClayBird1()
				usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider1()
				usr.verbs -= new /mob/ClayEnemys/verb/ClayBird2()
				usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider2()
				usr.verbs -= new /mob/ClayEnemys/verb/ClayMonster2()
				usr.verbs -= new /mob/ClayEnemys/verb/GamaBomb3()
				usr.C1SummoningOut = 0
				usr.C2SummoningOut = 0
				usr.C3SummoningOut = 0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/ClayEnemys/M)
					if(M.owner==usr)
						del(M)
				return
			if(usr.clayamountheld <= 4000)
				usr<<"Not enough clay(need 4000)"
				return
			switch(input("Which C1 Summoning do you wish to Summon?", text) in list ("C1 Bird","C1 Spider","Cancel"))
				if("C1 Bird")
					if(!usr.C1SummoningOut)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> This is one of my arts!","chat")
						usr.C1SummoningOut = 1
						usr.clayamountheld -= 4000
						usr.verbs += new /mob/ClayEnemys/verb/ClayBird1()
						var/mob/ClayEnemys/ClayBird1/M = new(locate(usr.x+1,usr.y,usr.z))
						usr.controlled = M
						usr.client.eye = M
						usr.client.perspective = 255
						usr.inspecialstate = 1
						M.owner=usr
						M.density = 0
						M.name="[usr.name]'s Clay Bird"
						M.tai=usr.tai
						M.nin=usr.nin
						M.gen=usr.gen
						M.health = usr.health
						M.chakra = usr.chakra
						M.Village = usr.Village
						M.level = usr.level
						M.waterwalk = 1
				if("C1 Spider")
					if(!usr.C1SummoningOut)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> This is one of my arts!","chat")
						usr.C1SummoningOut = 1
						usr.clayamountheld -= 4000
						usr.verbs += new /mob/ClayEnemys/verb/ClaySpider1()
						var/mob/ClayEnemys/ClaySpider1/M = new(locate(usr.x+1,usr.y,usr.z))
						usr.controlled = M
						usr.client.eye = M
						usr.client.perspective = 255
						usr.inspecialstate = 1
						M.owner=usr
						M.name="[usr.name]'s Clay Spider"
						M.tai=usr.tai
						M.nin=usr.nin
						M.gen=usr.gen
						M.health = usr.health
						M.chakra = usr.chakra
						M.Village = usr.Village
						M.level = usr.level
						M.waterwalk = 1
				if("Cancel")
					return

mob/Deidara
	verb
		C2Summoning()
			set category = "Ninjutsu"
			set name = "C2 Summoning"
			if(usr.C2SummoningOut)
				usr.verbs -= new /mob/ClayEnemys/verb/ClayBird1()
				usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider1()
				usr.verbs -= new /mob/ClayEnemys/verb/ClayBird2()
				usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider2()
				usr.verbs -= new /mob/ClayEnemys/verb/ClayMonster2()
				usr.verbs -= new /mob/ClayEnemys/verb/GamaBomb3()
				usr.C1SummoningOut = 0
				usr.C2SummoningOut = 0
				usr.C3SummoningOut = 0
				usr.underlays -= 'C2 Clay Monster Trail.dmi'
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/ClayEnemys/M)
					if(M.owner==usr)
						del(M)
				return
			if(usr.clayamountheld <= 8000)
				usr<<"Not enough clay(need 8000)"
				return
			switch(input("Which C2 Summoning do you wish to Summon?", text) in list ("C2 Bird","C2 Mine","C2 Monster","C2 Spider","Cancel"))
				if("C2 Bird")
					if(!usr.C2SummoningOut)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> This is one of my arts!","chat")
						usr.C2SummoningOut = 1
						usr.clayamountheld -= 8000
						usr.verbs += new /mob/ClayEnemys/verb/ClayBird2()
						var/mob/ClayEnemys/ClayBird2/M = new(locate(usr.x+1,usr.y,usr.z))
						usr.controlled = M
						usr.client.eye = M
						usr.client.perspective = 255
						usr.inspecialstate = 1
						M.owner=usr
						M.density = 0
						M.name="[usr.name]'s Clay Bird"
						M.tai=usr.tai*2
						M.nin=usr.nin*2
						M.gen=usr.gen*2
						M.health = usr.health*2
						M.chakra = usr.chakra*2
						M.Village = usr.Village
						M.level = usr.level*2
						M.waterwalk = 1
				if("C2 Spider")
					if(!usr.C2SummoningOut)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> This is one of my arts!","chat")
						usr.C2SummoningOut = 1
						usr.clayamountheld -= 8000
						usr.verbs += new /mob/ClayEnemys/verb/ClaySpider2()
						var/mob/ClayEnemys/ClaySpider2/M = new(locate(usr.x+1,usr.y,usr.z))
						usr.controlled = M
						usr.client.eye = M
						usr.client.perspective = 255
						usr.inspecialstate = 1
						M.owner=usr
						M.name="[usr.name]'s Clay Spider"
						M.tai=usr.tai*2
						M.nin=usr.nin*2
						M.gen=usr.gen*2
						M.health = usr.health*2
						M.chakra = usr.chakra*2
						M.Village = usr.Village
						M.level = usr.level*2
						M.waterwalk = 1
				if("C2 Mine")
					if(!usr.firing)
						usr<<output("You begin to form a clay mine!","chat")
						usr.clayamountheld -= 8000
						sleep(7)
						usr<<output("You set down a clay mine!","chat")
						var/obj/claymine/S = new /obj/claymine
						usr.verbs += new /mob/ClayEnemys/verb/ClayMine2()
						S.loc = src.loc
						S.Gowner=usr
						usr.ClayMineDamage = usr.nin*2
				if("C2 Monster")
					if(!usr.C2SummoningOut)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> This is one of my finest arts!","chat")
						usr.C2SummoningOut = 1
						usr.clayamountheld -= 8000
						usr.overlays += 'C2 Clay Monster Trail.dmi'
						usr.verbs += new /mob/ClayEnemys/verb/ClayMonster2()
						var/mob/ClayEnemys/ClayMonster2/M = new(locate(usr.x+1,usr.y,usr.z))
						usr.controlled = M
						usr.client.eye = M
						usr.client.perspective = 255
						usr.inspecialstate = 1
						M.owner=usr
						M.name="[usr.name]'s Clay Monster"
						M.tai=usr.tai*4
						M.nin=usr.nin*4
						M.gen=usr.gen*4
						M.health = usr.health*4
						M.chakra = usr.chakra*4
						M.Village = usr.Village
						M.level = usr.level*4
						M.waterwalk = 1
						usr.overlays -= 'C2 Clay Monster Trail.dmi'
				if("Cancel")
					return

mob/Deidara
	verb
		C3Summoning()
			set category = "Ninjutsu"
			set name = "C3 Summoning"
			if(usr.C3SummoningOut)
				usr.verbs -= new /mob/ClayEnemys/verb/ClayBird1()
				usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider1()
				usr.verbs -= new /mob/ClayEnemys/verb/ClayBird2()
				usr.verbs -= new /mob/ClayEnemys/verb/ClaySpider2()
				usr.verbs -= new /mob/ClayEnemys/verb/ClayMonster2()
				usr.verbs -= new /mob/ClayEnemys/verb/GamaBomb3()
				usr.C1SummoningOut = 0
				usr.C2SummoningOut = 0
				usr.C3SummoningOut = 0
				usr.underlays -= 'C2 Clay Monster Trail.dmi'
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/ClayEnemys/M)
					if(M.owner==usr)
						del(M)
				return
			if(usr.clayamountheld <= 20000)
				usr<<"Not enough clay(need 20000)"
				return
			switch(input("Which C3 Summoning do you wish to Summon?", text) in list ("C3 GamaBomb","Cancel"))
				if("C3 GamaBomb")
					if(!usr.C3SummoningOut)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> This is my best art ever hahaha NOW FEAR MY ART!","chat")
						usr.C3SummoningOut = 1
						usr.clayamountheld -= 20000
						usr.verbs += new /mob/ClayEnemys/verb/GamaBomb3()
						var/mob/ClayEnemys/GamaBomb3/M = new(locate(usr.x,usr.y-1,usr.z))
						M.owner=usr
						M.density = 1
						M.name="[usr.name]'s GamaBomb"
						M.tai=usr.tai*8
						M.nin=usr.nin*8
						M.gen=usr.gen*8
						M.health = usr.health*60
						M.chakra = usr.chakra*8
						M.Village = usr.Village
						M.level = usr.level*8
						M.waterwalk = 1
				if("Cancel")
					return

mob/Gaara
	verb
		SandKyuuMonster()
			set category = "Ninjutsu"
			set name = "Sand Kyuu Monster"
			if(usr.chakra <= 4000)
				usr<<"Not enough chakra(need 4000)"
				return
			if(!usr.SandKyuuMonster1Out)
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Sand Kyuu Monster Summoning!","chat")
				usr.SandKyuuMonster1Out = 1
				usr.chakra -= 4000
				usr.verbs += new /mob/SandEnemys/verb/SandKyuuMonster1()
				var/mob/SandEnemys/SandKyuuMonster1/M = new(locate(usr.x+1,usr.y,usr.z))
				usr.controlled = M
				usr.client.eye = M
				usr.client.perspective = 255
				usr.inspecialstate = 1
				M.owner=usr
				M.name="[usr.name]'s Sand Kyuu Monster"
				M.tai=usr.tai*6
				M.nin=usr.nin*6
				M.gen=usr.gen*6
				M.health = usr.health*6
				M.chakra = usr.chakra*6
				M.Village = usr.Village
				M.level = usr.level*6
				M.waterwalk = 1
			else if(usr.SandKyuuMonster1Out)
				usr.verbs -= new /mob/SandEnemys/verb/SandKyuuMonster1()
				usr.SandKyuuMonster1Out = 0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/SandEnemys/SandKyuuMonster1/M)
					if(M.owner==usr)
						del(M)







obj
	ChakraStrings
		icon = 'Chakra Strings.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.chakra -= damage
					M.Frozen = 1
					M.overlays += 'Chakra Strings Caught.dmi'
					sleep(50)
					M.overlays -= 'Chakra Strings Caught.dmi'
					M.Frozen = 0
					src.density = 0
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/ChakraStringsstrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 ChakraStringsstrail
  icon = 'Chakra Strings.dmi'
  icon_state = ""
  layer = 999
  New()
   spawn(30)
   del src

mob/fuuma
	verb
		ChakraStrings(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Chakra Strings"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 2400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 2400
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Chakra Strings!","chat")
					var/obj/ChakraStrings/K = new /obj/ChakraStrings
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return


mob/fuuma
	verb
		ChakraCoffin(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Chakra Coffin"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 4400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 4400
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Time to die be crushed!","chat")
					m.overlays += 'Chakra Coffin.dmi'
					sleep(100)
					m.overlays -= 'Chakra Coffin.dmi'
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Now die!","chat")
					m.health -= usr.nin*6
					m.Death(usr)



mob/sora
	verb
		FlyingSwallow(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Taijutsu"
			set name = "Flying Swallow"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 4400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.swordequipped)
				usr<<output("You must have your sword equiped!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing&&usr.swordequipped)
					usr.chakra -= 4400
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Flying Swallow!","chat")
					m.overlays += 'chakra sword.dmi'
					sleep(20)
					m.overlays -= 'chakra sword.dmi'
					m.health -= usr.nin*6
					m.Death(usr)


obj
	WindPalm
		icon = 'Wind Palm.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/damage = round(src.nin*5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Wind Release: Beast Violent Wind Palm for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/sora
	verb
		WindPalm(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Wind Palm"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 2400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 2400
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Wind Release: Beast Violent Wind Palm!","chat")
					var/obj/WindPalm/K = new /obj/WindPalm
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return

obj
	WavePalm
		icon = 'Wind Palm.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Wind Release: Beast Wave Palm for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/sora
	verb
		WavePalm(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Wave Palm"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 2400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 2400
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Wind Release: Beast Wave Palm!","chat")
					var/obj/WavePalm/K = new /obj/WavePalm
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return

obj
	IceWhale
		icon = 'Ice Whale.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton Ice Syle: Ice Whale for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/Nadare
	verb
		IceWhale(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Ice Whale"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 2400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= usr.chakra/2
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Suiton Ice Style: Ice Whale!","chat")
					var/obj/IceWhale/K = new /obj/IceWhale
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return

mob/Suigetsu
	verb
		WaterEngulpment(mob/M in oview(6)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Water Engulpment"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 60000)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 60000
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Suiton Style: Water Engulpment!","chat")
					M.Frozen = 1
					M.overlays += 'Water Engulpment.dmi'
					sleep(150)
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Suiton Style: Water Engulpment: Finisher Eclapse!","chat")
					M.Frozen = 0
					M.overlays -= 'Water Engulpment.dmi'
					M.health -= usr.nin*4
					M.Death(usr)


mob/Karin
	verb
		SmellChakra() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Smell Chakra"
			for(var/mob/M in world)
				if(M.client&&M.z==usr.z)
					usr<<output("Chakra;[M.chakra],[M] location; [M.x],[M.y]","chat")
					usr<<output("[M] Chakra;[M.chakra]","chat")
					usr<<output("[M] location; [M.x],[M.y]","chat")


mob/Karin
	verb
		Sence() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Sence"
			for(var/mob/M in world)
				if(M.client&&M.z==usr.z)
					usr<<output("[M] location; [M.x],[M.y]","chat")

mob/Karin
	verb
		ChakraDestruct() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Chakra Destruct"
			view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Could you please die already!","chat")
			for(var/mob/M in oview(3,usr))
				M.health -= usr.chakra*3
				M.Death(usr)

mob/Amachi
	verb
		KaimaForm() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kaima Form"
			view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Kaima Form!","chat")
			usr.inspecialstate = 1
			usr.tai = usr.tai*5
			usr.nin = usr.nin*5
			usr.gen = usr.gen*5
			usr.chakra = usr.chakra*5
			sleep(200)
			usr.inspecialstate = 0
			usr.tai = 0
			usr.nin = 0
			usr.gen = 0
			usr.chakra = 0
			usr.health -= usr.health/2
			usr.Death(usr)


mob/Baki
	verb
		BladeofWind(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Blade of Wind"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 2400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 2400
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Blade of Wind: Wind Sword Strike!","chat")
					var/obj/WavePalm/K = new /obj/WavePalm
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return


mob/Baki
	verb
		BladeHurricane() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Blade Hurricane"
			set desc = "Blade of Wind Hurricane"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Kamaitachiuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Kamaitachiuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Blade of Wind Hurricane</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/KamaitachinoJutsu/K = new /obj/KamaitachinoJutsu
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Kamaitachiuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Blade of Wind Hurricane</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/KamaitachinoJutsu/K = new /obj/KamaitachinoJutsu
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Blade of Wind Hurricane","chat")


mob/Fuka
	verb
		ShikiTenshin(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Shiki Tenshin"
			set desc = "Shiki Tenshin(Kiss of Life)"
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
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Shiki Tenshin(Kiss of Life)!","chat")
				usr.firing = 0
				usr.move = 0
				usr.chakra -= 10
				usr.Transform += 1
				usr.Chakragain()
				usr.firing = 0
				usr.icon = M.icon
				flick("smoke2",usr)
				usr.overlays += M.overlays
				usr.Clan = "[M.Clan]"



obj
	MudIndulgence
		icon = 'Mud Indulgence.dmi'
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
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Mud Indulgence for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/MudIndulgencetrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 MudIndulgencetrail
  icon = 'Mud Indulgence.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Fuka
	verb
		MudIndulgence() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Mud Indulgence"
			set desc = "Earth Release: Mud Indulgence"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(!usr.firing)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.chakra -= 100
					usr.Frozen = 1
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Earth Release: Mud Indulgence</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/MudIndulgence/K = new /obj/MudIndulgence
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(20)
					usr.Frozen = 0
					usr.firing = 0
					sleep(31)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return


mob/Haruno
	verb
		CherryBlossomImpact(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Cherry Blossom Impact"
			set desc = "Cherry Blossom Impact"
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
			if(usr.chakra <= 30000)
				return
			else
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Cherry Blossom Impact!","chat")
				usr.chakra -= 30000
				M.health -= usr.tai*6


mob/Haruno
	verb
		ChakraEnhancedStength()
			set category = "Ninjutsu"
			set name = "Chakra Enhanced Stength"
			set desc = "Chakra Enhanced Stength"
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
			if(usr.chakra <= 80000)
				return
			else
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> HEYAAAAAAAAAAAAA Chakra Enhanced Stength!","chat")
				usr.chakra -= 80000
				usr.tai = usr.tai*6


mob/Sai
	verb
		InkMistTechnique()
			set category = "Ninjutsu"
			set name = "Ink Mist Technique"
			usr.Handseals()
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if(usr.firing)
				return
			if (usr.sphere)
				usr<<output("Not while useing sand of sphere","chat")
				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
				return
			if (usr.inMei)
				usr<<output("You cant use Mei Mei no jutsu right now!","chat")
				return
			if(usr.chakra <= 20)
				usr<<output("Not enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				var/list/O = usr.overlays.Copy()
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Ink Mist Technique!!","chat")
				usr.icon = null
				usr.firing=1
				usr.hasmeimeinojutsu += 1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.inMei = 1
				usr.chakra -= 20
				usr.Chakragain()
				sleep(100)
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				sleep(600)
				usr.inMei = 0
				usr.firing=0


mob/Sai
	verb
		InkBodyStruct(var/mob/M in oview(4))
			set category = "Ninjutsu"
			set name = "Ink Body Struct"
			set desc = "Ink Body Struct"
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
			if(usr.chakra <= 80000)
				return
			else
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Ink Body Struct!","chat")
				usr.chakra -= 80000
				M.overlays += 'Ink Body Struct.dmi'
				M.Frozen = 1
				sleep(100)
				M.Frozen = 0
				M.overlays -= 'Ink Body Struct.dmi'
				M.health = usr.nin*8
				usr.health -= usr.nin*4


mob/hidan
	verb
		SelfHarm()
			set category = "Ninjutsu"
			set name = "Self Harm"
			if(usr.health <= 0&&!usr.immortal)
				usr.Death(usr)
				return
			switch(input("Where would you like to stab yourself?", text) in list ("Left Leg","Left Arm","Right Leg","Right Arm","Vital Point","Cancel"))
				if("Left Arm")
					if(src.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,src))
							if(A.owner==src)
								for(var/mob/L in world)
									if("[L]" in src.JashinRitual)
										L<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our left arms now we can't use it which means no hand seals!","chat")
										usr<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our left arms now we can't use it which means no hand seals!","chat")
										L.firing = 1
										usr.firing = 1
										L.health -= usr.tai*2
										usr.health -= usr.health/2
										sleep(400)
										L.firing = 0
										usr.firing = 0
										usr.Death(usr)
										L.Death(usr)
				if("Right Arm")
					if(src.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,src))
							if(A.owner==src)
								for(var/mob/L in world)
									if("[L]" in src.JashinRitual)
										L<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our right arms now we can't use it which means we can't do seals or punch!","chat")
										usr<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our right arms now we can't use it which means we can't do seals or punch!","chat")
										L.firing = 1
										L.canattack=0
										usr.canattack=0
										usr.firing = 1
										L.health -= usr.tai*2
										usr.health -= usr.health/2
										sleep(400)
										L.firing = 0
										usr.firing = 0
										L.canattack=1
										usr.canattack=1
										usr.Death(usr)
										L.Death(usr)
				if("Right Leg")
					if(src.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,src))
							if(A.owner==src)
								for(var/mob/L in world)
									if("[L]" in src.JashinRitual)
										L<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our right legs now we can't use it which means we both can't move!","chat")
										usr<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our right legs now we can't use it which means we both can't move!","chat")
										L.Frozen = 1
										usr.Frozen = 1
										L.health -= usr.tai*2
										usr.health -= usr.health/2
										sleep(400)
										L.Frozen = 0
										usr.Frozen = 0
										usr.Death(usr)
										L.Death(usr)
				if("Left Leg")
					if(src.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,src))
							if(A.owner==src)
								for(var/mob/L in world)
									if("[L]" in src.JashinRitual)
										L<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our left legs now we can't use it which means we both can't move!","chat")
										usr<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Hehe i stabbed both our left legs now we can't use it which means we both can't move!","chat")
										L.Frozen = 1
										usr.Frozen = 1
										L.health -= usr.tai*2
										usr.health -= usr.health/2
										sleep(400)
										L.Frozen = 0
										usr.Frozen = 0
										usr.Death(usr)
										L.Death(usr)
				if("Vital Point")
					if(src.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,src))
							if(A.owner==src)
								for(var/mob/L in world)
									if("[L]" in src.JashinRitual)
										L<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Time to give your life to Jashin DIE!","chat")
										usr<<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Time to give your life to Jashin DIE!","chat")
										L.health = 0
										usr.health -= usr.health/2
										usr.Death(usr)
										L.Death(usr)
										usr.JashinRitual.Remove("[L]")
										usr.JashinRitual.Remove("[L]")
				if("Cancel")
					return


mob/Pain
	verb
		GegouGekki()
			set category = "Doujutsu"
			set name = "Gegou Gekki(Light)"
			set desc = "Gegou Gekki"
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
			if(usr.chakra <= 80000&&!usr.usedgegougeki)
				return
			else
				if(!usr.usedgegougeki)
					usr.chakra -= 80000
					usr.usedgegougeki = 1
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Gegou Gekki!","chat")
					for(var/area/outside2/O in world)	// Look for outside areas
						spawn() O.daycycle_jutsu()
				else if(usr.usedgegougeki)
					usr.usedgegougeki = 0
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Gegou Gekki!","chat")
					for(var/area/outside2/O in world)	// Look for outside areas
						spawn() O.daycycle_jutsu3()


mob/Pain
	verb
		GegouGekki2()
			set category = "Doujutsu"
			set name = "Gegou Gekki(Heavy)"
			set desc = "Gegou Gekki"
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			if(usr.chakra <= 80000&&!usr.usedgegougeki)
				return
			else
				if(!usr.usedgegougeki)
					usr.chakra -= 80000
					usr.usedgegougeki = 1
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Gegou Gekki!","chat")
					for(var/area/outside2/O in world)	// Look for outside areas
						spawn() O.daycycle_jutsu2()
				else if(usr.usedgegougeki)
					usr.usedgegougeki = 0
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Gegou Gekki!","chat")
					for(var/area/outside2/O in world)	// Look for outside areas
						spawn() O.daycycle_jutsu3()

