client
	script = "<STYLE>BODY {background: black; font-family: Verdana; font-size: 8px;color: white}</STYLE>"

mob/Login()
	random=rand(1,4)
	if(random==1)
		src.loc=locate(7,374,3)
	if(random==2)
		src.loc=locate(31,374,3)
	if(random==3)
		src.loc=locate(52,374,3)
	if(random==4)
		src.loc=locate(73,374,3)
	src.client.view=6
	src.player = 1
	src <<'New Song.MP3'
	src.Admingive()
	usr.PlayerRulesSpawn()
	alert("Your Destiny Starts")


mob/var/tmp/GM=0
mob/player/uchiha
	Uchiha=1
	Realplayer = 1
	human = 1
	Clan = "Uchiha"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	Nara=0
	NonClan=0
	Aburame=0
	Akimichi = 0
mob/player/nonclan
	NonClan=1
	Realplayer = 1
	human = 1
	Clan = "Non-Clan"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	Nara=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
mob/player/nara
	Nara=1
	Realplayer = 1
	human = 1
	Clan = "Nara"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
mob/player/Hyuga
	Hyuga=1
	Realplayer = 1
	human = 1
	Clan = "Hyuuga"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
mob/player/kaguya
	Kaguya=1
	Realplayer = 1
	human = 1
	Clan = "Kaguya"
	Inuzuka=0
	Gaaraclan=0
	Hyuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
mob/player/Gaara
	Gaaraclan=1
	Realplayer = 1
	human = 1
	Clan = "Gaara"
	Inuzuka=0
	Kaguya=0
	Hyuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
mob/player/Inuzuka
	Inuzuka=1
	Realplayer = 1
	human = 1
	Clan = "Inuzuka"
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
mob/player/Akimichi
	Akimichi=1
	Realplayer = 1
	human = 1
	Clan = "Akimichi"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
mob/player/Haku
	Haku=1
	Realplayer = 1
	human = 1
	Clan = "Haku"
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
mob/player/Aburame
	Aburame=1
	Realplayer = 1
	Konchuu = 10
	human = 1
	Clan = "Aburame"
	Haku = 0
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuga=0
	Nara=0
	NonClan=0
	Uchiha=0
mob
	Logout()
		world<<output("<font size=1><font color =red><B>Info: <font color = white>[src] Logged out","Chat")
		src.overlays -= 'meattank.dmi'
		src.overlays -= 'hakkeshou.dmi'
		src.overlays -= 'gatsuuga.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.overlays -= 'lotus.dmi'
		src.icon = src.Oicon
		src.icon_state = ""
		if(src.tai >= src.Mtai)
			src.tai = src.Mtai
		if(src.nin >= src.Mnin)
			src.nin = src.Mnin
		if(src.gen >= src.Mgen)
			src.gen = src.Mgen


world
	New()
		..()
		spawn(30000) world.Repop()
		spawn(120000) world.Repop()
		spawn(360000) world.Repop()
		spawn(100) world.AutoReminder()
		spawn(500000) world.AutoReboot()
		spawn(11000) DeleteObjects()
		spawn(15000) AutoChuunin()
world/map_format = TILED_ICON_MAP
world
	hub = "Killop.NarutoNextDestiny"
	name = "NND"
	status = "Naruto Next Destiny<font size=1><font face=verdana><font color=red><font color=blue>(Sever)"
	view = 10
	loop_checks=0

client

	Del()
//		if(istype(src.mob, /mob/Guest))
		return ..()

		world << output("<font color = #B22222>NDC News: <font color = white>[src] has left the server.","chat")
//		status()
		sleep(5)
		return ..()
		.=..()

obj
	Log
		icon = 'Landscapes.dmi'
		icon_state = "tree stump"
		density = 1
		var/HIT=0
		verb
			Punch()
				set name = "Log Train"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"You cant train while your resting"
					return
				if (usr.meditating)
					usr<<"You cant train while your meditating"
					return
				if(usr.health<5)
					usr<<"You can no longer train your too tired - Rest."
					return
				if(src.HIT>=650000)
					view(3)<<"CRACK, CRUNCH! The log fell apart from being hit to many times."
					del(src)
				if(!usr.doing&&usr.health >= 1)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(80000,900000)
							usr<<"You kick the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(80000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							src.HIT++
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(400000,900000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(70000,900000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(70000,900000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,17)
						if(usr.random == 5)
							usr.taiexp += rand(70000,900000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(100000,600000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(500000,900000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(500000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
				if(!usr.doing&&usr.health >= 5&&usr.Weights&&usr.Mtai>=500)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(500000,900000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,900000)
							usr.Levelup()
							src.HIT++
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(400000,1000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,2000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(400000,1000000)
							usr<<"You've kicked the log."
							usr.taiup()
						else
							usr.exp += rand(400000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(400000,1000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,15)
						if(usr.random == 5)
							usr.taiexp += rand(500000,1000000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(100000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(100000,600000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(500000,1000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(1000000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(1100000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0

obj
	Stump
		icon = 'Landscapes.dmi'
		icon_state = "stump"
		density = 1
		var/HIT=0
		verb
			Punch()
				set name = "Hit"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"You cant train while your resting"
					return
				if (usr.meditating)
					usr<<"You cant train while your meditating"
					return
				if(usr.health<5)
					usr<<"You can no longer train your too tired - Rest."
					return
				if(src.HIT>=9500)
					view(3)<<"CRACK, CRUNCH! The log fell apart from being hit to many times."
					del(src)
				if(!usr.doing&&usr.health >= 1)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(8000,90000)
							usr<<"You kick the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(8000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							src.HIT++
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(40000,90000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(40000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(7000,90000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(7000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(7000,90000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(7000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,17)
						if(usr.random == 5)
							usr.taiexp += rand(7000,90000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(7000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(10000,60000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(50000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(50000,90000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(50000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(50000,90000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
				if(!usr.doing&&usr.health >= 5&&usr.Weights&&usr.Mtai>=500)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(50000,90000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(50000,90000)
							usr.Levelup()
							src.HIT++
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(40000,100000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(50000,200000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(40000,100000)
							usr<<"You've kicked the log."
							usr.taiup()
						else
							usr.exp += rand(40000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(40000,100000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(40000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,15)
						if(usr.random == 5)
							usr.taiexp += rand(50000,100000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(10000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(10000,60000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(50000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(50000,100000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(100000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(110000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0

obj
	Stump2
		icon = 'Landscapes.dmi'
		icon_state = "tree stump2"
		density = 1
		var/HIT=0
		verb
			Punch()
				set name = "Throw Kunai"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"You cant train while your resting"
					return
				if (usr.meditating)
					usr<<"You cant train while your meditating"
					return
				if(usr.health<5)
					usr<<"You can no longer train your too tired - Rest."
					return
				if(src.HIT>=93000)
					view(3)<<"CRACK, CRUNCH! The log fell apart from being hit to many times."
					del(src)
				if(!usr.doing&&usr.health >= 1)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiexp += rand(80000,900000)
							usr<<"You kick the log."
							usr.taiup()
							src.HIT++
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(80000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							src.HIT++
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr<<"You're kunai missed the log."
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(400000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr<<"You're kunai missed the log."
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(700000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiexp += rand(70000,900000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(70000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,17)
						if(usr.random == 5)
							usr.taiexp += rand(700000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(100000,600000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(500000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(500000,900000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
				if(!usr.doing&&usr.health >= 5&&usr.Weights&&usr.Mtai>=500)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(500000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000,900000)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.Levelup()
							src.HIT++
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr<<"You're kunai missed the log."
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(500000,2000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiexp += rand(400000,1000000)
							usr<<"You've kicked the log."
							usr.taiup()
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(400000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiexp += rand(400000,1000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(400000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,15)
						if(usr.random == 5)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiexp += rand(500000,1000000)
							usr.taiup()
							src.HIT++
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(100000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.taiexp += rand(100000,600000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(500000,1000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr<<"You're kunai missed the log."
						else
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr.exp += rand(10000000,10000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							var/obj/projc/Kunai/K = new (usr.loc)
							walk(K,src.dir,src)
							sleep(5)
							del(K)
							usr<<"You've kicked the log."
							usr.exp += rand(110000,100000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0

obj
	Dummy
		icon = 'Landscapes.dmi'
		icon_state = "dummy"
		density = 1
		var/HIT=0
		verb
			Punch()
				set name = "Slash"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"You cant train while your resting"
					return
				if (usr.meditating)
					usr<<"You cant train while your meditating"
					return
				if(usr.health<5)
					usr<<"You can no longer train your too tired - Rest."
					return
				if(!usr.swordequipped)
					usr<<"Equip a sword to train here."
					return
				if(src.HIT>=1950)
					view(3)<<"SLICE,SLASH! The dummy was cut in half!"
					del(src)
				if(!usr.doing&&usr.health >= 1)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,2)
						if(usr.random == 1)
							usr.taiexp += rand(100,1500)
							usr<<"You slash the dummy."
							usr.swordskill += pick(10000,1000,20000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(100,500)
							usr<<"You slash the dummy."
							usr.swordskill += pick(10000,1000,20000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(00,1300)
							usr<<"You slash the dummy."
							usr.swordskill += pick(10000,1000,20000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(1000,1100)
							usr<<"You slash the dummy."
							usr.swordskill += pick(10000,1000,20000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
				if(!usr.doing&&usr.health >= 5&&usr.Weights&&usr.Mtai>=500)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,2)
						if(usr.random == 1)
							usr.taiexp += rand(100,2000)
							usr<<"You slash the dummy."
							usr.swordskill += pick(10000,1000,20000)
							usr.taiup()
						else
							usr.exp += rand(100,2000)
							usr.swordskill += pick(10000,1000,20000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(500,2000)
							usr<<"You slash the dummy."
							usr.swordskill += pick(10000,1000,20000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500,3000)
							usr.swordskill += pick(10000,1000,20000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return

/*obj
	Owner_Log
		icon = 'Landscapes.dmi'
		icon_state = "Owner Log"
		density = 1
		var/HIT=0
		verb
			Punch()
				set name = "Log Train"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"You cant train while your resting"
					return
				if (usr.meditating)
					usr<<"You cant train while your meditating"
					return
				if(usr.health<5)
					usr<<"You can no longer train your too tired - Rest."
					return
				if(!usr.doing&&usr.health >= 1)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(40000000000000,900000000000000)
							usr<<"You kick the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000000000,900000000000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							src.HIT++
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(400000000000000,9000000000000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000000000,900000000000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,17)
						if(usr.random == 5)
							usr.taiexp += rand(400000000,900000000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
				if(!usr.doing&&usr.health >= 5&&usr.Weights&&usr.Mtai>=500)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							src.HIT++
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,15)
						if(usr.random == 5)
							usr.taiexp += rand(400000000,900000000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0*/




mob
	Move()
		if(src.Moveing || src.Frozen )
			return
		if(src.C2Monster)
			if(src.NPC)
				var/K = new/obj/claytrail(src.loc)
				K:dir = src.dir
				src.Moveing = 1
				..()
				if(src.onwater)
					src.WATER()
				sleep(src.Move_Delay)
				src.Moveing = 0
				if(!src.Mountain)
					if(src.Weights)
						usr.Move_Delay=10
						if(src.health<2)
							src<<"You cannot move you are too tired... Please Rest!!!"
							src.Frozen=1
							return
						src.health -= 2
						var/random = rand(1,4)
						if(random==1&&random==4)
							if(src.Mtai>=5&&src.Mtai<=500)
								src.taiexp += rand(1,15)
							if(src.taiexp==src.mtaiexp)
								src<<"Your taijutsu has increased!"
								src.taiexp=0
								src.Mtai+=rand(1,3)
								src.tai=src.Mtai
							src.Skills()
							src<<"Your stamina has increased!"
							src.maxhealth += rand(5,50)
						if(src.health <= 0)
							src.Death(src)
							src.dead=1
		else
			src.Moveing = 1
			..()
			if(src.onwater)
				src.WATER()
			sleep(src.Move_Delay)
			src.Moveing = 0
			if(!src.Mountain)
				if(src.Weights)
					usr.Move_Delay=10
					if(src.health<2)
						src<<"You cannot move you are too tired... Please Rest!!!"
						src.Frozen=1
						return
					src.health -= 2
					var/random = rand(1,4)
					if(random==1&&random==4)
						if(src.Mtai>=5&&src.Mtai<=500)
							src.taiexp += rand(1,15)
						if(src.taiexp==src.mtaiexp)
							src<<"Your taijutsu has increased!"
							src.taiexp=0
							src.Mtai+=rand(1,3)
							src.tai=src.Mtai
						src.Skills()
						src<<"Your stamina has increased!"
						src.maxhealth += rand(5,50)
					if(src.health <= 0)
						src.Death(src)
						src.dead=1

mob/var/Kyuubiget=0

mob
	var{L2=0;L3=0;L4=0;L5=0;L6=0;L7=0;L8=0;L9=0;L10=0;L11=0;L12=0;L13=0;L14=0;L15=0;L16=0;L17=0;L18=0;L19=0;L20=0;L21=0;L22=0;L23=0;L24=0;L25=0;L26=0;L27=0;L28=0;L29=0;L30=0;L31=0;L32=0;L33=0;L34=0;L35=0;L36=0;L37=0;L38=0;L39=0;L40=0;L41=0;L42=0;L43=0;L44=0;L45=0;L46=0;L47=0;L48=0;L49=0;L50=0;L51=0;L52=0;L53=0;L54=0;L55=0;L56=0;L57=0;L58=0;L59=0;L60=0;L61=0;L62=0;L63=0;L64=0;L65=0;L66=0;L67=0;L68=0;L69=0;L70=0;L71=0;L72=0;L73=0}
	proc
		Skills()
/*			src.SE()
			src.HK()
			src.SH()
			src.GA()
			src.SY()
			src.KG()
			src.SD()
			src.NS()
			src.KG()
			src.KH()
			src.KK()
			src.KR()
			src.JU()
			src.SO()
			src.GAR()
			src.Bya()
			src.LOT()
			src.SEN()
			src.REP()
			src.OMO()
			src.URA()
			src.SHUS()
			src.SBONE()
			src.WBONE()
			src.YANAG()
			src.TSUBA()
			src.KARAMA()
			src.TESSEN()
			src.BULLETS()
			src.KEKKAI()
			src.SUNASHR()
			src.SUNASHU()
			src.SPHERE()
			src.SUNABUN()
			src.BAIKA()
			src.HARISEN()
			src.DANGO()
			src.HEKI()
			src.DORYDAN()
			src.HEAL()
			src.SCALPEL()
			src.RAIK()
			src.RAIR()
			src.FUU1()
			src.FUU2()
			src.FUU3()
			src.SUIKO()
			src.KIBA()
			src.SOUND1()
			src.SOUND2()
			src.SOUND3()
			src.CHI()
			src.RAS()
			src.SENSAT()
			src.KIRI()
			src.KONCHUU()
			src.KONCHEX()
			src.NARA1()
			src.NARA2()
			src.SAWA()
			src.KYUU()
			src.GATSUUGA()
			src.MAKYOU()
			src.SOUSOU()
			src.BABUN()
			src.GENURIKI()
			src.TAMEDOG()
			src.KAGESHURIKEN()
			src.SHURIKENMELEE()
			src.MEI()*/
/////////////////////////////////////////

			src.KYUUBIGET()
		KYUUBIGET()
			if(!src.L72)
				if(src.Mtai>=400&&src.Mnin>=400&&src.Mgen>=400&&src.Kyuubiget)
					src.Kyuubi=1
					src.L72 = 1
			else ..()
mob/var/list
	V
mob
	proc
		AutoSave()
			if(src.inspecialstate)
				src<<"Revert from what ever state your in first!!!"
				return
			if(src.cansave)
				src.SaveK()
				src.NOKILL=0
				spawn(1500)
					src.AutoSave()

world
	proc
		AutoChuunin()
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 5 minutes - Go to the Chuunin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Chuunin exam has now started, you have 5 minutes on part one...","Exam")
			Chuunintime=1
			sleep(2500)
			world<<"Chuunin Exam Part one is over next exam will begin in 1 hour"
			Chuunintime=0
			spawn(30000) AutoChuunin()

world
	proc
		DeleteObjects()
			for(var/obj/corpse/C in world) del(C)
			for(var/obj/Religion/jashinsymbol1/JS in world) del(JS)
			for(var/obj/Religion/jashinsymbol2/JS2 in world) del(JS2)
			for(var/obj/Sawarabi/K in world) del(K)
			for(var/obj/Sawarabi2/K2 in world) del(K2)
			for(var/obj/Sawarabi3/K3 in world) del(K3)
			for(var/obj/Sawarabi4/K4 in world) del(K4)
			for(var/obj/Sawarabi5/K5 in world) del(K5)
			for(var/obj/Sawarabi6/K6 in world) del(K6)
			for(var/obj/Sawarabi7/K7 in world) del(K7)
			for(var/obj/Sawarabi8/K8 in world) del(K8)
			for(var/obj/SandSawarabi/SS in world) del(SS)
			for(var/obj/Kirin/KI in world) del(KI)
			for(var/obj/SunaShower/SU in world) del(SU)
			for(var/obj/Swamp/SW in world) del(SW)
			for(var/obj/ChakraBeam/CBA in world) del(CBA)
			for(var/obj/chakrabeam2top/CBT in world) del(CBT)
			for(var/obj/chakrabeam2bottom/CBM in world) del(CBM)
			for(var/obj/chakrabeam2middle/CBB in world) del(CBB)
			for(var/obj/chakrabeam/CB in world) del(CB)
			for(var/obj/KyuubiRoar/KR in world) del(KR)
			for(var/obj/windgust/WG in world) del(WG)
			for(var/obj/AirBullet/AB in world) del(AB)
			for(var/obj/VineField/VF in world) del(VF)
			for(var/obj/Gokusamaiso/GS in world) del(GS)
			for(var/obj/BambooStrike/BS in world) del(BS)
			for(var/obj/puppetwall/PW in world) del(PW)
			for(var/obj/puppetwall2/PW2 in world) del(PW2)
			for(var/obj/PuppetArms/PA in world) del(PA)
			spawn(12000) DeleteObjects()

world
	proc
		AutoReminder()
			world << "For latest news, updates, or anything else check out the hub http://www.byond.com/games/GokuDeath/NarutoBlindSpotofSoulsTribute and or the Forum http://bnarutoblindspotofthesoulstribute.runboard.com/"
			spawn(15000) AutoReminder()

mob
	proc
		SaveK()
			if(src.inspecialstate)
				src<<"Revert from what ever state your in first!!!"
				return
			if(src.cansave)
				var/savefile/F = new("NBSOTS players/[src.key].sav")
				src.V = src.verbs
				src.xco = src.x
				src.yco = src.y
				src.zco = src.z
				Write(F)
				src << output("<font color=red><b>Your game has been saved!","Chat")

mob
	verb
		Savenow()
			set name ="Save"
			if(usr.inspecialstate)
				usr<<"Revert from what ever state your in first!!!"
				return
			if(usr.cansave)
				var/savefile/F = new("NBSOTS players/[usr.key].sav")
				usr.V = usr.verbs
				usr.xco = usr.x
				usr.yco = usr.y
				usr.zco = usr.z
				Write(F)
				spawn(10) usr <<output("<font color=Blue><b>Your game has been saved!","Chat")
mob
	proc
		LoadPlayer()
			if(fexists("NBSOTS players/[src.key].sav"))
				var/savefile/F = new("NBSOTS players/[src.key].sav")
				Read(F)
				for(var/stuff in src.V)
					src.verbs += stuff
				world<<output("<font size=1><font color=red><B>World News: <font color=red>[src.key] <font color=green>has logged in...","Chat")
				src.loc = locate(xco,yco,zco)
				client.view = src.view
				src.OOC = 1
				src.cansave=1
				src.Frozen = 0
				src.AutoSave()
				src.logincrap()

mob
	proc
		KageCheck()
			if(src.kageorleader)
				Kages.Add(src.key)


mob
	proc
		logincrap()
			if(src.hasdog)
				for(var/mob/pet/P in src.contents)
					if(P)
						P.owner=src
						if(P.owner==src)
							P.owned=1
							P.name=src.dogname
							P.tai=src.dogtai
							P.maxhealth=src.dogmaxhealth
							P.health=P.maxhealth
							P.named=1
			for(var/obj/shibari/K in world)
				if(K.owner==src)
					del(K)
			for(var/obj/shibaritrail/T in world)
				if(T.owner==src)
					del(T)
			if(src.tai>src.Mtai)
				src.tai = src.Mtai
			if(src.nin>src.Mnin)
				src.nin = src.Mnin
			if(src.gen>src.Mgen)
				src.gen = src.Mgen
			if(src.ChakraC>=100)
				src.ChakraC=100
			return
mob/var/tmp
	controling=0


client
	North()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,NORTH)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain&&!usr.Weights)
					step(usr,NORTH)
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,NORTH)
					if(usr.random == 2)
						step(usr,NORTH)
					if(usr.random == 4)
						step(usr,NORTH)
					if(usr.random == 3)
						step(usr,NORTHWEST)
				else
					step(usr,NORTH)
			else
				..()

		else
			return 0
	South()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,SOUTH)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain&&!usr.Weights)
					step(usr,SOUTH)
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,WEST)
					if(usr.random == 2)
						step(usr,SOUTHEAST)
					if(usr.random == 3)
						step(usr,NORTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,SOUTH)
					if(usr.random == 2)
						step(usr,SOUTH)
					if(usr.random == 4)
						step(usr,SOUTH)
					if(usr.random == 3)
						step(usr,SOUTHEAST)
				else
					step(usr,SOUTH)
			else
				..()

		else
			return 0
	East()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,EAST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,WEST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,EAST)
					if(usr.random == 4)
						step(usr,EAST)
					if(usr.random == 3)
						step(usr,NORTHEAST)
				else
					step(usr,EAST)
			else
				..()

		else
			return 0
	West()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,WEST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain&&!usr.Weights)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,NORTH)
					if(usr.random == 2)
						step(usr,SOUTHEAST)
					if(usr.random == 3)
						step(usr,NORTHEAST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,WEST)
					if(usr.random == 2)
						step(usr,WEST)
					if(usr.random == 4)
						step(usr,WEST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				else
					step(usr,WEST)
			else
				..()

		else
			return 0
	Northeast()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,NORTHEAST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTH)
					if(usr.random == 3)
						step(usr,SOUTH)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,NORTHEAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,NORTH)
					if(usr.random == 4)
						step(usr,NORTHEAST)
				else
					step(usr,NORTHEAST)
			else
				..()

		else
			return 0
	Northwest()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,NORTHWEST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,WEST)
					if(usr.random == 3)
						step(usr,NORTH)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,NORTHWEST)
					if(usr.random == 2)
						step(usr,NORTHWEST)
					if(usr.random == 4)
						step(usr,NORTHWEST)
					if(usr.random == 3)
						step(usr,WEST)
				else
					step(usr,NORTHWEST)
			else
				..()

		else
			return 0
	Southeast()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,SOUTHEAST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,SOUTHEAST)
					if(usr.random == 2)
						step(usr,SOUTHEAST)
					if(usr.random == 4)
						step(usr,SOUTHEAST)
					if(usr.random == 3)
						step(usr,SOUTH)
				else
					step(usr,SOUTHEAST)
			else
				..()

		else
			return 0
	Southwest()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,SOUTHWEST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,WEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,SOUTHWEST)
					if(usr.random == 2)
						step(usr,SOUTHWEST)
					if(usr.random == 4)
						step(usr,SOUTHWEST)
					if(usr.random == 3)
						step(usr,WEST)
				else
					step(usr,SOUTHWEST)
			else
				..()

		else
			return 0
world/proc
	AutoReboot()
		set background=1
		spawn(400000)
			world << "<center><b><font size=3><font color=blue>World Auto Rebooting in 30 seconds. Save!"
			sleep(250)
			world << "<center><b><font size=3><font color=blue>Reboot in 5"
			sleep(10)
			world << "<center><b><font size=3><font color=blue>4"
			sleep(10)
			world << "<center><b><font size=3><font color=blue>3"
			sleep(10)
			world << "<center><b><font size=3><font color=blue>2"
			sleep(10)
			world << "<center><b><font size=3><font color=blue>1"
			sleep(10)
			world.Reboot()