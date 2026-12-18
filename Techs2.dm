mob/Orochimaru
	verb
		FushiTensei(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Fushi Tensei"
			set desc = "Fushi Tensei (Living Corpse Reincarnation)"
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
				usr<<"You've already used this jutsu you cant use it more then twice"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			else
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Fushi Tensei (Living Corpse Reincarnation)!","chat")
				usr.firing = 0
				usr.move = 0
				usr.chakra -= 10
				usr.Transform += 2
				usr.Chakragain()
				usr.firing = 0
				usr.icon = M.icon
				flick("smoke2",usr)
				usr.overlays += M.overlays
				usr.Clan = "[M.Clan]"

mob/juugo
	verb
		GroundCrash()
			set category = "Taijutsu"
			set name = "Ground Crash"
			set desc = "Ground Crashing Palm"
			view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Ground Crashing Palm!","chat")
			usr.health -= usr.health/2
			for(var/mob/M in oview(4,usr))
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate +=2000
					return
				if(M.Sarmor)
					M.armorhitrate +=2000
					return
				else
					M.health -= usr.tai*6
					M.Death(usr)
					usr.Death(usr)

mob/juugo
	verb
		PalmRam()
			set category = "Taijutsu"
			set name = "Palm Ram"
			set desc = "Palm Raming Spin"
			view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Palm Raming Spin!","chat")
			usr.health -= usr.health/2
			for(var/mob/M in oview(1,usr))
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate +=2000
					return
				if(M.Sarmor)
					M.armorhitrate +=2000
					return
				else
					M.health -= usr.tai*8
					M.Death(usr)
					usr.Death(usr)

obj
	WindWave
		icon = 'Wind Wave.dmi'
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
					view(M) << output("[M] was hit by Sound Blast for [damage] damage!!","chat")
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
		 var/k = new/obj/WindWavetrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 WindWavetrail
  icon = 'Wind Wave.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/juugo
	verb
		SoundBlast() // Verb used for firing the beam
			set category = "Taijutsu"
			set name = "Sound Blast"
			set desc = "Sound Blast"
			if(!usr.firing)
				if(!usr.firing)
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
						usr.chakra -= 10000
						usr.firing = 1
						usr.health -= usr.health/2
						var/obj/WindWave/K = new /obj/WindWave
						var/obj/WindWave/K2 = new /obj/WindWave
						var/obj/WindWave/K3 = new /obj/WindWave
						var/obj/WindWave/K4 = new /obj/WindWave
						var/obj/WindWave/K5 = new /obj/WindWave
						var/obj/WindWave/K6 = new /obj/WindWave
						var/obj/WindWave/K7 = new /obj/WindWave
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin*6
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						if(K2)
							K2.loc = usr.loc
							if(usr.dir==NORTH)
								K2.x-=1
							if(usr.dir==SOUTH)
								K2.x-=1
							if(usr.dir==WEST)
								K2.y-=1
							if(usr.dir==EAST)
								K2.y-=1
							K2.nin=usr.nin*6
							K2.name="[usr]"
							K2.Move_Delay=1.4
							K2.Gowner=usr
							walk(K2,usr.dir)
						if(K3)
							K3.loc = usr.loc
							if(usr.dir==NORTH)
								K3.x+=1
							if(usr.dir==SOUTH)
								K3.x+=1
							if(usr.dir==WEST)
								K3.y+=1
							if(usr.dir==EAST)
								K3.y+=1
							K3.nin=usr.nin*6
							K3.name="[usr]"
							K3.Move_Delay=1.4
							K3.Gowner=usr
							walk(K3,usr.dir)
						if(K4)
							K4.loc = usr.loc
							if(usr.dir==NORTH)
								K4.x-=2
							if(usr.dir==SOUTH)
								K4.x-=2
							if(usr.dir==WEST)
								K4.y-=2
							if(usr.dir==EAST)
								K4.y-=2
							K4.nin=usr.nin*6
							K4.name="[usr]"
							K4.Move_Delay=1.4
							K4.Gowner=usr
							walk(K4,usr.dir)
						if(K5)
							K5.loc = usr.loc
							if(usr.dir==NORTH)
								K5.x+=2
							if(usr.dir==SOUTH)
								K5.x+=2
							if(usr.dir==WEST)
								K5.y+=2
							if(usr.dir==EAST)
								K5.y+=2
							K5.nin=usr.nin*6
							K5.name="[usr]"
							K5.Move_Delay=1.4
							K5.Gowner=usr
							walk(K5,usr.dir)
						if(K6)
							K6.loc = usr.loc
							if(usr.dir==NORTH)
								K6.x-=3
							if(usr.dir==SOUTH)
								K6.x-=3
							if(usr.dir==WEST)
								K6.y-=3
							if(usr.dir==EAST)
								K6.y-=3
							K6.nin=usr.nin*6
							K6.name="[usr]"
							K6.Move_Delay=1.4
							K6.Gowner=usr
							walk(K6,usr.dir)
						if(K7)
							K7.loc = usr.loc
							if(usr.dir==NORTH)
								K7.x+=3
							if(usr.dir==SOUTH)
								K7.x+=3
							if(usr.dir==WEST)
								K7.y+=3
							if(usr.dir==EAST)
								K7.y+=3
							K7.nin=usr.nin*6
							K7.name="[usr]"
							K7.Move_Delay=1.4
							K7.Gowner=usr
							walk(K7,usr.dir)
						sleep(10)
						usr.firing = 0
						usr.Death(usr)
						sleep(21)
						del(K)
						del(K2)
						del(K3)
						del(K4)
						del(K5)
						del(K6)
						del(K7)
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

mob/juugo
	verb
		ArmSoundWaves()
			set category = "Taijutsu"
			set name = "Arm Sound Waves"
			set desc = "Arm Sound Waves"
			view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Arm Sound Waves!","chat")
			usr.health -= usr.health/2
			for(var/mob/M in oview(5,usr))
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate +=2000
					return
				if(M.Sarmor)
					M.armorhitrate +=2000
					return
				else
					M.health -= usr.gen*14
					M.Death(usr)
					usr.Death(usr)


mob/Orochimaru
	verb
		Daitoppa() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Daitoppa"
			set desc = "Daitoppa (Wind Release: Great Breakthrough)"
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
				if(usr.chakra >= 40001)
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
					usr.chakra -= 40000
					usr.Frozen = 1
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Daitoppa Wind Release: Great Breakthrough</FONT><FONT COLOR=#8b0000>!!!!!!!!!!!!!!!</FONT>","chat")
					var/obj/AirBullet/K = new /obj/AirBullet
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
					usr.Frozen=0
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
					usr<<output("You failed to use Daitoppa","chat")


obj
	MugenSajinDaitoppa
		icon = 'Mugen Sajin Daitoppa.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 5
					return
				if(M.Sarmor)
					M.armorhitrate += 5
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Futon: Mugen Sajin Daitoppa (Wind Release: Infinite Sand Cloud Great Breakthrough) for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/gaara
	verb
		MugenSajinDaitoppa(mob/M in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Mugen Sajin Daitoppa"
			set desc = "Futon: Mugen Sajin Daitoppa (Wind Release: Infinite Sand Cloud Great Breakthrough)"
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
				if(usr.chakra >= 40001)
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
					usr.chakra -= 40000
					usr.Frozen = 1
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Futon: Mugen Sajin Daitoppa (Wind Release: Infinite Sand Cloud Great Breakthrough)</FONT><FONT COLOR=#8b0000>!!!!!!!!!!!!!!!</FONT>","chat")
					var/obj/MugenSajinDaitoppa/K = new /obj/MugenSajinDaitoppa
					usr.Chakragain()
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Move_Delay=1.4
					K.Gowner=usr
					walk_towards(K,M)
					sleep(10)
					usr.firing = 0
					usr.Frozen=0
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
					usr<<output("You failed to use Mugen Sajin Daitoppa","chat")

obj/var/tmp/gokusamaiso=0
obj
	Gokusamaiso
		icon='Gokusamaiso.dmi'
mob/gaara
	verb
		Gokusamaiso()
			set category = "Ninjutsu"
			set name = "Gokusamaiso"
			set desc = "Gokusamaiso (Prison Sand Burial)"
			if(usr.firing) // If the mob's firing var is one...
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
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.firing = 1
				view()<<"[usr]: Gokusamaiso (Prison Sand Burial)!"
				var/obj/Gokusamaiso/F = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/G = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/H = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/I = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/J = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/L = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/A = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/B = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/M2 = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/N = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/O = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/P = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/D = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/E = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/C = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/K = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/Q = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/R = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/S = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/T = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/W = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/X = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/Y = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/Z = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AB = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AC = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AD = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AE = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AF = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AG = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AH = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AI = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AJ = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AK = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AL = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AM = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AN = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AO = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AP = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AQ = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AR = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AS = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AT = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AU = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AV = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AW = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AX= new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AY = new /obj/Gokusamaiso/
				var/obj/Gokusamaiso/AZ = new /obj/Gokusamaiso/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.gokusamaiso=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.gokusamaiso=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.gokusamaiso=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.gokusamaiso=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.gokusamaiso=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.gokusamaiso=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.gokusamaiso=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.gokusamaiso=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.gokusamaiso=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.gokusamaiso=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.gokusamaiso=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.gokusamaiso=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.gokusamaiso=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.gokusamaiso=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.gokusamaiso=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.gokusamaiso=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.gokusamaiso=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.gokusamaiso=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.gokusamaiso=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.gokusamaiso=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.gokusamaiso=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.gokusamaiso=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.gokusamaiso=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.gokusamaiso=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.gokusamaiso=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.gokusamaiso=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.gokusamaiso=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.gokusamaiso=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.gokusamaiso=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.gokusamaiso=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.gokusamaiso=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.gokusamaiso=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.gokusamaiso=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.gokusamaiso=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.gokusamaiso=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.gokusamaiso=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.gokusamaiso=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.gokusamaiso=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.gokusamaiso=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.gokusamaiso=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.gokusamaiso=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.gokusamaiso=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.gokusamaiso=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.gokusamaiso=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.gokusamaiso=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.gokusamaiso=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.gokusamaiso=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.gokusamaiso=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.gokusamaiso=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Parmor)
						M.armorhitrate += 6
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Sarmor)
						M.armorhitrate += 6
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					var/damage = round(usr.nin*6)
					view(M)<<"[M] was caught in [usr]'s Gokusamaiso (Prison Sand Burial)"
					M.Frozen = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(5)
					M.loc = locate(212,30,3)
					sleep(250)
					M.Frozen = 0
					M.loc = locate(M.xco,M.yco,M.zco)
					sleep(15)
					M.health-=damage
					view()<<"[usr]'s Gokusamaiso (Prison Sand Burial) jutsu hurts [M] for [damage] from all the pressure!!!"
					if(M.health<=0)
						M.Death(usr)
				sleep(15)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0


obj/var/tmp/VineField=0
obj
	VineField
		icon='Vine Field.dmi'
		layer = 9999999999999999999999999999999999999
mob/zetsu
	verb
		VineField()
			set category = "Ninjutsu"
			set name = "Vine Field"
			set desc = "Vine Field"
			if(usr.firing) // If the mob's firing var is one...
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
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.firing = 1
				view()<<"[usr]: Vine Field!"
				var/obj/VineField/F = new /obj/VineField/
				var/obj/VineField/G = new /obj/VineField/
				var/obj/VineField/H = new /obj/VineField/
				var/obj/VineField/I = new /obj/VineField/
				var/obj/VineField/J = new /obj/VineField/
				var/obj/VineField/L = new /obj/VineField/
				var/obj/VineField/A = new /obj/VineField/
				var/obj/VineField/B = new /obj/VineField/
				var/obj/VineField/M2 = new /obj/VineField/
				var/obj/VineField/N = new /obj/VineField/
				var/obj/VineField/O = new /obj/VineField/
				var/obj/VineField/P = new /obj/VineField/
				var/obj/VineField/D = new /obj/VineField/
				var/obj/VineField/E = new /obj/VineField/
				var/obj/VineField/C = new /obj/VineField/
				var/obj/VineField/K = new /obj/VineField/
				var/obj/VineField/Q = new /obj/VineField/
				var/obj/VineField/R = new /obj/VineField/
				var/obj/VineField/S = new /obj/VineField/
				var/obj/VineField/T = new /obj/VineField/
				var/obj/VineField/W = new /obj/VineField/
				var/obj/VineField/X = new /obj/VineField/
				var/obj/VineField/Y = new /obj/VineField/
				var/obj/VineField/Z = new /obj/VineField/
				var/obj/VineField/AB = new /obj/VineField/
				var/obj/VineField/AC = new /obj/VineField/
				var/obj/VineField/AD = new /obj/VineField/
				var/obj/VineField/AE = new /obj/VineField/
				var/obj/VineField/AF = new /obj/VineField/
				var/obj/VineField/AG = new /obj/VineField/
				var/obj/VineField/AH = new /obj/VineField/
				var/obj/VineField/AI = new /obj/VineField/
				var/obj/VineField/AJ = new /obj/VineField/
				var/obj/VineField/AK = new /obj/VineField/
				var/obj/VineField/AL = new /obj/VineField/
				var/obj/VineField/AM = new /obj/VineField/
				var/obj/VineField/AN = new /obj/VineField/
				var/obj/VineField/AO = new /obj/VineField/
				var/obj/VineField/AP = new /obj/VineField/
				var/obj/VineField/AQ = new /obj/VineField/
				var/obj/VineField/AR = new /obj/VineField/
				var/obj/VineField/AS = new /obj/VineField/
				var/obj/VineField/AT = new /obj/VineField/
				var/obj/VineField/AU = new /obj/VineField/
				var/obj/VineField/AV = new /obj/VineField/
				var/obj/VineField/AW = new /obj/VineField/
				var/obj/VineField/AX= new /obj/VineField/
				var/obj/VineField/AY = new /obj/VineField/
				var/obj/VineField/AZ = new /obj/VineField/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.VineField=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.VineField=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.VineField=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.VineField=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.VineField=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.VineField=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.VineField=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.VineField=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.VineField=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.VineField=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.VineField=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.VineField=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.VineField=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.VineField=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.VineField=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.VineField=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.VineField=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.VineField=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.VineField=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.VineField=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.VineField=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.VineField=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.VineField=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.VineField=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.VineField=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.VineField=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.VineField=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.VineField=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.VineField=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.VineField=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.VineField=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.VineField=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.VineField=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.VineField=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.VineField=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.VineField=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.VineField=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.VineField=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.VineField=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.VineField=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.VineField=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.VineField=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.VineField=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.VineField=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.VineField=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.VineField=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.VineField=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.VineField=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.VineField=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Parmor)
						M.armorhitrate += 6
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Sarmor)
						M.armorhitrate += 6
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					var/damage = round(usr.nin*6)
					view(M)<<"[M] was caught in [usr]'s Vine Field"
					M.overlays+='vine kyuu.dmi'
					M.Frozen = 1
					sleep(200)
					M.overlays-='vine kyuu.dmi'
					M.health-=damage
					M.Frozen = 0
					view()<<"[usr]'s Vine Field hurts [M] for [damage]!"
					if(M.health<=0)
						M.Death(usr)
				sleep(15)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0


mob/ToadSage
	verb
		HariJizo() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Hari Jizo"
			set desc = "Hari Jizo (Spiked Jizo)"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.Kaiten)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>H</FONT><FONT COLOR=#3a48f7>a</FONT><FONT COLOR=#7491ef>ri</FONT><FONT COLOR=#add8e6> </FONT><FONT COLOR=#83c3cd>J</FONT><FONT COLOR=#57adb4>izo</FONT><FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.Frozen=1
				usr.firing = 1
				usr.overlays += 'Hari Jizo.dmi'
				usr.Kaiten =1
				sleep(pick(80,120,170))
				usr.Frozen=0
				usr.firing = 0
				usr.overlays -= 'Hari Jizo.dmi'
				usr.Kaiten =0
				usr<<output("You release Hari Jizo.","chat")


mob/ToadSage
	verb
		SenninMode() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Sennin Mode"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(usr.innaturalenergymode)
				usr<<output("Revert Natural Energy Mode first!","chat")
				return
			if(usr.SenninModeUses >= 200&&!usr.insenninmode)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>Sennin Mode<FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.insenninmode = 1
				usr.SenninModeUses += 1
				usr.inspecialstate = 1
				usr.verbs += new /mob/ToadSage/verb/NaturalEnergy()
				usr.overlays += 'sennin mode mastered.dmi'
			else if(usr.insenninmode&&!usr.innaturalenergymode)
				usr.inspecialstate = 0
				usr.verbs -= new /mob/ToadSage/verb/NaturalEnergy()
				usr.insenninmode = 0
				usr.icon = usr.Oicon
				usr.overlays -= 'sennin mode.dmi'
				usr.overlays -= 'sennin mode mastered.dmi'
				view()<<"[usr].................."
			else
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>Sennin Mode<FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.insenninmode = 1
				usr.SenninModeUses += 1
				usr.inspecialstate = 1
				usr.verbs += new /mob/ToadSage/verb/NaturalEnergy()
				usr.overlays += 'sennin mode.dmi'

mob/ToadSage
	verb
		NaturalEnergy() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Natural Energy"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.innaturalenergymode&&usr.insenninmode)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>Natural Energy<FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.innaturalenergymode = 1
				usr.inspecialstate = 1
				usr.overlays += 'sennin mode frogs.dmi'
				OMFGNATURALENERGY
					if(usr.innaturalenergymode)
						usr.chakra += pick(usr.Mchakra*2,usr.Mchakra,usr.Mchakra*3,usr.chakra)
						usr<<"You gain more chakra from the natural energy being stored"
						sleep(200)
					goto OMFGNATURALENERGY
			else if(usr.innaturalenergymode)
				usr.inspecialstate = 0
				usr.innaturalenergymode = 0
				usr.chakra = usr.Mchakra
				usr.overlays -= 'sennin mode frogs.dmi'
				view()<<"[usr].................."

mob/jutsu
	verb
		Nemurihane()
			set category = "Ninjutsu"
			set name = "Nemurihane"
			set desc = "Nemurihane freezes enemy for 10 seconds"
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
			if(usr.usinnemuri)
				usr<<"Not Now"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			if(usr.chakra >= 5000)
				usr.chakra-=5000
				view(10)<<output("[usr]: Nemurihane!","chat")
				for(var/mob/M in orange(6))
					M.Frozen = 1
					M.firing = 1
					usr.usinnemuri = 1
					spawn(100)
					M.Frozen = 0
					M.firing = 0
					usr.usinnemuri = 0
			else
				usr<<output("Not enough chakra (YOU NEED 5000!)","chat")

obj
	HyotonHaryuMoko
		icon = 'Hyoton Haryu Moko.dmi'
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
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton: Daibakufu no Jutsu for [damage] damage!!","chat")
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
		 var/k = new/obj/HyotonHaryuMokotrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 HyotonHaryuMokotrail
  icon = 'Hyoton Haryu Moko.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Nadare
	verb
		HyotonHaryuMoko() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Hyoton: Haryu Moko"
			set desc = "Ice Release: Piercing Dragon Fierce Tiger"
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
				if(usr.HaryuMokouses >= 40)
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
					usr.HaryuMokouses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Hyoton: Haryu Moko</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/HyotonHaryuMoko/K = new /obj/HyotonHaryuMoko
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
						usr.HaryuMokouses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Hyoton: Haryu Moko</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/HyotonHaryuMoko/K = new /obj/HyotonHaryuMoko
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
					usr<<output("You failed to use Hyoton: Haryu Moko","chat")


obj
	ChidoriSenbon
		icon = 'Chidori Senbon.dmi'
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
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.Frozen = 1
					M.firing = 1
					view(M) << output("[M] was hit by Chidori Senbon and was temporary paralized!!","chat")
					sleep(100)
					M.Frozen = 0
					M.firing = 0
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/Chidori
	verb
		ChidoriSenbon() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Chidori Senbon"
			set desc = "Chidori Senbon"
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
				if(usr.Chidorisenbonuses >= 40)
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
					usr.Chidorisenbonuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Chidori Senbon</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/ChidoriSenbon/K = new /obj/ChidoriSenbon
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
						usr.Chidorisenbonuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Chidori Senbon</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/ChidoriSenbon/K = new /obj/ChidoriSenbon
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
					usr<<output("You failed to use Chidori Senbon","chat")


mob/ChakraArmor
	verb
		ChargeChakra() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Charge Chakra"
			set desc = "Charge Chakra"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.chakracharge)
				usr<<"You begin to Charge up more Chakra!"
				usr.chakra += usr.Mchakra*4
				usr.chakracharge = 1
				sleep(150)
				usr.chakracharge = 0
			else
				usr<<"Wait before using this again!"


mob/ChakraArmor
	verb
		ChargeChakra2() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Ultimate Charge Chakra"
			set desc = "Ultimate Charge Chakra"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.chakracharge)
				usr<<"You begin to Charge up alot more Chakra!"
				usr.chakra += usr.Mchakra*12
				usr.chakracharge = 1
				sleep(250)
				usr.chakracharge = 0
			else
				usr<<"Wait before using this again!"



mob/Deidara
	verb
		Check_Clay()
			set category = "Ninjutsu"
			set name = "Check Clay"
			set desc = "Check Clay"
			if(!usr.firing)
				usr<<"You have [usr.clayamountheld] Clay Formed."



obj
	PuppetArms
		icon = 'Puppet Arms.dmi'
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
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Puppet Arms for [damage] damage!!","chat")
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
		 var/k = new/obj/PuppetArmstrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 PuppetArmstrail
  icon = 'Puppet Arms.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/marionet
	verb
		PuppetArms() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Puppet Arms"
			set desc = "Puppet Arms: Strike"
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
				if(usr.PuppetArmsuses >= 40)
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
					usr.PuppetArmsuses += 1
					usr.chakra -= 100
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/PuppetArms/K = new /obj/PuppetArms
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
						usr.PuppetArmsuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/PuppetArms/K = new /obj/PuppetArms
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
					usr<<output("You failed to use Puppet Arms: Strike","chat")


mob/marionet
	verb
		MultiplePuppetArms() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Multiple Puppet Arms"
			set desc = "Multiple Puppet Arms: Strike"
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
				if(usr.PuppetArmsuses >= 40)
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
					usr.PuppetArmsuses += 1
					usr.chakra -= 100
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Multiple Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/PuppetArms/K = new /obj/PuppetArms
					var/obj/PuppetArms/E = new /obj/PuppetArms
					var/obj/PuppetArms/R = new /obj/PuppetArms
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="Puppet Arms"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					if(E)
						E.loc = src.loc
						if(src.dir==NORTH)
							E.x-=1
						if(src.dir==SOUTH)
							E.x+=1
						if(src.dir==WEST)
							E.y+=1
						if(src.dir==EAST)
							E.y-=1
						E.nin=src.nin
						E.name="Puppet Arms"
						E.Move_Delay=1.4
						E.Gowner=src
						walk(E,usr.dir)
					if(R)
						R.loc = src.loc
						if(src.dir==NORTH)
							R.x+=1
						if(src.dir==SOUTH)
							R.x-=1
						if(src.dir==WEST)
							R.y-=1
						if(src.dir==EAST)
							R.y+=1
						R.nin=src.nin
						R.name="Puppet Arms"
						R.Move_Delay=1.4
						R.Gowner=src
						walk(R,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(41)
					del(K)
					del(E)
					del(R)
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
						usr.PuppetArmsuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Multiple Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/PuppetArms/K = new /obj/PuppetArms
						var/obj/PuppetArms/E = new /obj/PuppetArms
						var/obj/PuppetArms/R = new /obj/PuppetArms
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="Puppet Arms"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						if(E)
							E.loc = src.loc
							if(src.dir==NORTH)
								E.x-=1
							if(src.dir==SOUTH)
								E.x+=1
							if(src.dir==WEST)
								E.y+=1
							if(src.dir==EAST)
								E.y-=1
							E.nin=src.nin
							E.name="Puppet Arms"
							E.Move_Delay=1.4
							E.Gowner=src
							walk(E,usr.dir)
						if(R)
							R.loc = src.loc
							if(src.dir==NORTH)
								R.x+=1
							if(src.dir==SOUTH)
								R.x-=1
							if(src.dir==WEST)
								R.y-=1
							if(src.dir==EAST)
								R.y+=1
							R.nin=src.nin
							R.name="Puppet Arms"
							R.Move_Delay=1.4
							R.Gowner=src
							walk(R,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(41)
						del(K)
						del(E)
						del(R)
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
					usr<<output("You failed to use Multiple Puppet Arms: Strike","chat")

mob/marionet
	verb
		UltimatePuppetArms() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Ultimate Puppet Arms"
			set desc = "Ultimate Puppet Arms: Strike"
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
				if(usr.PuppetArmsuses >= 40)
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
					usr.PuppetArmsuses += 1
					usr.chakra -= 100
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Ultimate Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/PuppetArms/K = new /obj/PuppetArms
					var/obj/PuppetArms/E = new /obj/PuppetArms
					var/obj/PuppetArms/R = new /obj/PuppetArms
					var/obj/PuppetArms/U = new /obj/PuppetArms
					var/obj/PuppetArms/Y = new /obj/PuppetArms
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="Puppet Arms"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					if(E)
						E.loc = src.loc
						if(src.dir==NORTH)
							E.x-=1
						if(src.dir==SOUTH)
							E.x+=1
						if(src.dir==WEST)
							E.y+=1
						if(src.dir==EAST)
							E.y-=1
						E.nin=src.nin
						E.name="Puppet Arms"
						E.Move_Delay=1.4
						E.Gowner=src
						walk(E,usr.dir)
					if(R)
						R.loc = src.loc
						if(src.dir==NORTH)
							R.x+=1
						if(src.dir==SOUTH)
							R.x-=1
						if(src.dir==WEST)
							R.y-=1
						if(src.dir==EAST)
							R.y+=1
						R.nin=src.nin
						R.name="Puppet Arms"
						R.Move_Delay=1.4
						R.Gowner=src
						walk(R,usr.dir)
					if(U)
						U.loc = src.loc
						if(src.dir==NORTH)
							U.x-=2
						if(src.dir==SOUTH)
							U.x+=2
						if(src.dir==WEST)
							U.y+=2
						if(src.dir==EAST)
							U.y-=2
						U.nin=src.nin
						U.name="Puppet Arms"
						U.Move_Delay=1.4
						U.Gowner=src
						walk(U,usr.dir)
					if(Y)
						Y.loc = src.loc
						if(src.dir==NORTH)
							Y.x+=2
						if(src.dir==SOUTH)
							Y.x-=2
						if(src.dir==WEST)
							Y.y-=2
						if(src.dir==EAST)
							Y.y+=2
						Y.nin=src.nin
						Y.name="Puppet Arms"
						Y.Move_Delay=1.4
						Y.Gowner=src
						walk(Y,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(81)
					del(K)
					del(E)
					del(R)
					del(U)
					del(Y)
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
						usr.PuppetArmsuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Ultimate Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/PuppetArms/K = new /obj/PuppetArms
						var/obj/PuppetArms/E = new /obj/PuppetArms
						var/obj/PuppetArms/R = new /obj/PuppetArms
						var/obj/PuppetArms/U = new /obj/PuppetArms
						var/obj/PuppetArms/Y = new /obj/PuppetArms
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="Puppet Arms"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						if(E)
							E.loc = src.loc
							if(src.dir==NORTH)
								E.x-=1
							if(src.dir==SOUTH)
								E.x+=1
							if(src.dir==WEST)
								E.y+=1
							if(src.dir==EAST)
								E.y-=1
							E.nin=src.nin
							E.name="Puppet Arms"
							E.Move_Delay=1.4
							E.Gowner=src
							walk(E,usr.dir)
						if(R)
							R.loc = src.loc
							if(src.dir==NORTH)
								R.x+=1
							if(src.dir==SOUTH)
								R.x-=1
							if(src.dir==WEST)
								R.y-=1
							if(src.dir==EAST)
								R.y+=1
							R.nin=src.nin
							R.name="Puppet Arms"
							R.Move_Delay=1.4
							R.Gowner=src
							walk(R,usr.dir)
						if(U)
							U.loc = src.loc
							if(src.dir==NORTH)
								U.x-=2
							if(src.dir==SOUTH)
								U.x+=2
							if(src.dir==WEST)
								U.y+=2
							if(src.dir==EAST)
								U.y-=2
							U.nin=src.nin
							U.name="Puppet Arms"
							U.Move_Delay=1.4
							U.Gowner=src
							walk(U,usr.dir)
						if(Y)
							Y.loc = src.loc
							if(src.dir==NORTH)
								Y.x+=2
							if(src.dir==SOUTH)
								Y.x-=2
							if(src.dir==WEST)
								Y.y-=2
							if(src.dir==EAST)
								Y.y+=2
							Y.nin=src.nin
							Y.name="Puppet Arms"
							Y.Move_Delay=1.4
							Y.Gowner=src
							walk(Y,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(81)
						del(K)
						del(E)
						del(R)
						del(U)
						del(Y)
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
					usr<<output("You failed to use Ultimate Puppet Arms: Strike","chat")

obj
	ShadowWeb1
		icon = 'shadow web.dmi'
		icon_state = "0,0"
		density = 0
obj
	ShadowWeb2
		icon = 'shadow web.dmi'
		icon_state = "1,0"
		density = 0
obj
	ShadowWeb3
		icon = 'shadow web.dmi'
		icon_state = "2,0"
		density = 0
obj
	ShadowWeb4
		icon = 'shadow web.dmi'
		icon_state = "0,1"
		density = 0
obj
	ShadowWeb6
		icon = 'shadow web.dmi'
		icon_state = "2,1"
		density = 0
obj
	ShadowWeb7
		icon = 'shadow web.dmi'
		icon_state = "0,2"
		density = 0
obj
	ShadowWeb8
		icon = 'shadow web.dmi'
		icon_state = "1,2"
		density = 0
obj
	ShadowWeb9
		icon = 'shadow web.dmi'
		icon_state = "2,2"
		density = 0

mob/nara
	verb
		KageShibariWeb(mob/M in oview(1)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kage Shibari Shadow Web"
			set desc = "Kage Shibari Shadow Web"
			if(usr.firing)
				return
			if(M.froze)
				return
			if(!usr.meditatemode)
				usr<<output("You must be in Meditate mode!","chat")
				return
			if(M.immortal)
				if(!usr.firing)
					usr.underlays += 'shadow web.dmi'
					var/obj/ShadowWeb1/A = new /obj/ShadowWeb1/
					var/obj/ShadowWeb2/B = new /obj/ShadowWeb2/
					var/obj/ShadowWeb3/C = new /obj/ShadowWeb3/
					var/obj/ShadowWeb4/D = new /obj/ShadowWeb4/
					var/obj/ShadowWeb6/F = new /obj/ShadowWeb6/
					var/obj/ShadowWeb7/G = new /obj/ShadowWeb7/
					var/obj/ShadowWeb8/H = new /obj/ShadowWeb8/
					var/obj/ShadowWeb9/I = new /obj/ShadowWeb9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Kage Shibari Shadow Web!!!!!","chat")
					M.overlays += 'kagekubi.dmi'
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					usr.Frozen = 1
					M.froze = 1
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					sleep(20)
					M.firing=0
					usr.Frozen = 0
					M.overlays -= 'kagekubi.dmi'
					sleep(8)
					usr.underlays -= 'shadow web.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					return
			if(M.Parmor)
				if(!usr.firing)
					M.armorhitrate += 3
					usr.underlays += 'shadow web.dmi'
					var/obj/ShadowWeb1/A = new /obj/ShadowWeb1/
					var/obj/ShadowWeb2/B = new /obj/ShadowWeb2/
					var/obj/ShadowWeb3/C = new /obj/ShadowWeb3/
					var/obj/ShadowWeb4/D = new /obj/ShadowWeb4/
					var/obj/ShadowWeb6/F = new /obj/ShadowWeb6/
					var/obj/ShadowWeb7/G = new /obj/ShadowWeb7/
					var/obj/ShadowWeb8/H = new /obj/ShadowWeb8/
					var/obj/ShadowWeb9/I = new /obj/ShadowWeb9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Kage Shibari Shadow Web!!!!!","chat")
					M.overlays += 'kagekubi.dmi'
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					usr.Frozen = 1
					M.froze = 1
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					sleep(20)
					M.firing=0
					usr.Frozen = 0
					M.overlays -= 'kagekubi.dmi'
					sleep(8)
					usr.underlays -= 'shadow web.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					return
			if(M.Sarmor)
				if(!usr.firing)
					M.armorhitrate += 3
					usr.underlays += 'shadow web.dmi'
					var/obj/ShadowWeb1/A = new /obj/ShadowWeb1/
					var/obj/ShadowWeb2/B = new /obj/ShadowWeb2/
					var/obj/ShadowWeb3/C = new /obj/ShadowWeb3/
					var/obj/ShadowWeb4/D = new /obj/ShadowWeb4/
					var/obj/ShadowWeb6/F = new /obj/ShadowWeb6/
					var/obj/ShadowWeb7/G = new /obj/ShadowWeb7/
					var/obj/ShadowWeb8/H = new /obj/ShadowWeb8/
					var/obj/ShadowWeb9/I = new /obj/ShadowWeb9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Kage Shibari Shadow Web!!!!!","chat")
					M.overlays += 'kagekubi.dmi'
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					usr.Frozen = 1
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					sleep(20)
					M.firing=0
					usr.Frozen = 0
					M.overlays -= 'kagekubi.dmi'
					sleep(8)
					usr.underlays -= 'shadow web.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					return
			if(usr.froze)
				return
			else
				if(!usr.firing)
					usr.underlays += 'shadow web.dmi'
					var/obj/ShadowWeb1/A = new /obj/ShadowWeb1/
					var/obj/ShadowWeb2/B = new /obj/ShadowWeb2/
					var/obj/ShadowWeb3/C = new /obj/ShadowWeb3/
					var/obj/ShadowWeb4/D = new /obj/ShadowWeb4/
					var/obj/ShadowWeb6/F = new /obj/ShadowWeb6/
					var/obj/ShadowWeb7/G = new /obj/ShadowWeb7/
					var/obj/ShadowWeb8/H = new /obj/ShadowWeb8/
					var/obj/ShadowWeb9/I = new /obj/ShadowWeb9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Kage Shibari Shadow Web!!!!!","chat")
					M.overlays += 'kagekubi.dmi'
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					usr.Frozen = 1
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					sleep(20)
					var/damage = round(usr.nin*14)
					M.health -= damage
					view(usr)<<output("[M] has recieved [damage] damage from Kage Shibari Shadow Web","chat")
					M.firing=0
					usr.Frozen = 0
					M.overlays -= 'kagekubi.dmi'
					sleep(8)
					usr.underlays -= 'shadow web.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					if(M.health <=0)
						M.Death(usr)
				else if(usr.firing)
					usr<<output("Not now!","chat")

mob/Tayuya
	verb
		MugenOnsaSoulSwipe(mob/M in oview(1)) // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Mugen Onsa Demon Flute"
			set desc = "Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal"
			if(usr.firing)
				return
			if(M.froze)
				return
			if(M.immortal)
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					usr.firing = 1
					sleep(4)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(30)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					return
			if(M.Parmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					usr.firing = 1
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(30)
					M.move=1
					M.froze = 0
					M.Frozen=0
					usr.firing = 0
					M.firing=0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					return
			if(M.Sarmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(30)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					return
			if(usr.froze)
				return
			else
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(30)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					sleep(20)
					var/damage = round(usr.gen*14)
					M.health -= damage
					view(usr)<<output("[M] has recieved [damage] damage from Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal","chat")
					M.firing=0
					if(M.health <=0)
						M.Death(usr)
				else if(!usr.wearingtayuyaflute)
					usr<<output("Equip your Flute","chat")

mob/Tayuya
	verb
		MugenOnsaSoulSwipeTone2(mob/M in oview(2)) // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Mugen Onsa Illusion Tone 2"
			set desc = "Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal"
			if(usr.firing)
				return
			if(M.froze)
				return
			if(M.immortal)
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					usr.firing = 1
					sleep(4)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					return
			if(M.Parmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					usr.firing = 1
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					return
			if(M.Sarmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					return
			if(usr.froze)
				return
			else
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					usr.firing = 1
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.overlays += 'Mugen Onsa Soul Swipe.dmi'
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
					sleep(20)
					var/damage = round(usr.gen*18)
					M.health -= damage
					view(usr)<<output("[M] has recieved [damage] damage from Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal","chat")
					M.firing=0
					if(M.health <=0)
						M.Death(usr)
				else if(!usr.wearingtayuyaflute)
					usr<<output("Equip your Flute","chat")

mob/Tayuya
	verb
		MatekiTone2(mob/M in oview(4)) // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Mugen Onsa Tone2"
			set desc = "Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains"
			if(usr.firing)
				return
			if(M.froze)
				return
			if(M.immortal)
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(2)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					usr.firing = 0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					return
			if(M.Parmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					usr.firing = 0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					return
			if(M.Sarmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					M.firing=0
					usr.firing = 0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					return
			if(usr.froze)
				return
			else
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					usr.firing = 0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					sleep(20)
					var/damage = round(usr.gen*4)
					M.health -= damage
					view(usr)<<output("[M] has recieved [damage] damage from Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains","chat")
					M.firing=0
					if(M.health <=0)
						M.Death(usr)
				else if(!usr.wearingtayuyaflute)
					usr<<output("Equip your Flute","chat")

mob/Tayuya
	verb
		Mateki2Tone2(mob/M in oview(8)) // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Mugen Onsa Melody Tone2"
			set desc = "Mateki - Mugen Onsa - Demon Flute - Paralisis Melody"
			if(usr.firing)
				return
			else
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Paralisis Melody!!!!!","chat")
					M.Frozen=1
					M.firing=1
					usr.firing = 1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					usr.firing = 0
					M.firing=0
				else if(!usr.wearingtayuyaflute)
					usr<<output("Equip your Flute","chat")

mob/pein
	verb
		FormBlade()
			set category = "Taijutsu"
			set name = "Form Blade"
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
			if(!usr.inblackblade)
				usr.overlays += 'black blade.dmi'
				usr.inblackblade = 1
				usr.inspecialstate = 1
				usr.tai = usr.tai*5
			else if(usr.inblackblade)
				usr.overlays -= 'black blade.dmi'
				usr.inblackblade = 0
				usr.inspecialstate = 0
				usr.tai = usr.Mtai

mob/pein
	verb
		BanshouTenin(mob/M in oview(11)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Banshou Ten'in"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 10000)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)
				return
			if(usr.usingbanshoutenin)
				usr<<output("You've already used this wait to use it again!","chat")
				return
			else // If the firing var isn't 1...
				switch(input("Which you wish to do?", text) in list ("Pull","Push","Freeze","Cancel"))
					if("Pull")
						view()<<output("[usr]: Banshou Ten'in!","chat")
						usr.chakra -= 10000
						usr.Chakragain()
						usr.usingbanshoutenin = 1
						M.loc = usr.loc
						if(usr.dir==NORTH)
							M.y+=1
						if(usr.dir==SOUTH)
							M.y-=1
						if(usr.dir==WEST)
							M.x-=1
						if(usr.dir==EAST)
							M.x+=1
						sleep(250)
						usr.usingbanshoutenin = 0
						return
					if("Push")
						view()<<output("[usr]: Banshou Ten'in!","chat")
						usr.chakra -= 10000
						usr.Chakragain()
						usr.usingbanshoutenin = 1
						if(usr.dir==NORTH)
							step(M,NORTH)
							step(M,NORTH)
							step(M,NORTH)
							step(M,NORTH)
							step(M,NORTH)
						if(usr.dir==SOUTH)
							step(M,SOUTH)
							step(M,SOUTH)
							step(M,SOUTH)
							step(M,SOUTH)
							step(M,SOUTH)
						if(usr.dir==WEST)
							step(M,WEST)
							step(M,WEST)
							step(M,WEST)
							step(M,WEST)
							step(M,WEST)
						if(usr.dir==EAST)
							step(M,EAST)
							step(M,EAST)
							step(M,EAST)
							step(M,EAST)
							step(M,EAST)
						sleep(250)
						usr.usingbanshoutenin = 0
						return
					if("Freeze")
						view()<<output("[usr]: Banshou Ten'in!","chat")
						usr.chakra -= 10000
						M.Frozen = 1
						usr.usingbanshoutenin = 1
						sleep(100)
						M.Frozen = 0
						sleep(150)
						usr.usingbanshoutenin = 0
						return
					if("Cancel")
						return


mob/Deidara
	verb
		ClayMine()
			set category = "Ninjutsu"
			set name = "Clay Mine"
			set desc = "Form and Place a Clay Mine"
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
			if(usr.clayamountheld <= 5000)
				usr<<"Don't got enough clay(need 5000)!"
				return
			if(usr.inso)
				return
			else
				usr<<output("You begin to form a clay mine!","chat")
				usr.clayamountheld -= 5000
				sleep(7)
				usr<<output("You set down a clay mine!","chat")
				var/obj/claymine/S = new /obj/claymine
				S.loc = src.loc
				S.Gowner=usr
				usr.ClayMineDamage = usr.nin*2
				return

turf/Entered(O)
	for(var/obj/claymine/Obj in src.contents)
		Obj.Trigger(O)
	..()

obj/claymine
	icon = 'clay mine.dmi'
	proc/Trigger(mob/M)
		if(istype(M,/obj/)) del(M)
		else
			if(M.immortal)
				M << "BOOM!"
				view(4)<<"[M] stepped on a clay mine!"
				overlays += 'mine explosion.dmi'
				sleep(15)
				overlays -= 'mine explosion.dmi'
				del src
				return
			if(M.Parmor)
				M.armorhitrate += 10
				M << "BOOM!"
				view(4)<<"[M] stepped on a clay mine!"
				overlays += 'mine explosion.dmi'
				sleep(15)
				overlays -= 'mine explosion.dmi'
				del src
				return
			if(M.Sarmor)
				M.armorhitrate += 10
				M << "BOOM!"
				view(4)<<"[M] stepped on a clay mine!"
				overlays += 'mine explosion.dmi'
				sleep(15)
				overlays -= 'mine explosion.dmi'
				del src
				return
			if(M.health>=1)
				M << "BOOM!"
				view(4)<<"[M] stepped on a clay mine!"
				overlays += 'mine explosion.dmi'
				sleep(15)
				overlays -= 'mine explosion.dmi'
				var/mob/O = src.Gowner
				M.health -= O.ClayMineDamage
				M.Death(O)
			del src


obj
	puppetwall
		icon = 'puppet wall.dmi'
		layer = 999999999999
		density = 1
obj
	puppetwall2
		icon = 'puppet wall2.dmi'
		layer = 999999999999
		density = 1

mob/marionet
	verb
		PuppetWall() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Puppet Wall"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 4000)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.chakra -= 3900
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#deb887>P</FONT><FONT COLOR=#d8b78b>u</FONT><FONT COLOR=#d2b590>p</FONT><FONT COLOR=#cbb394>p</FONT><FONT COLOR=#c4b199>e</FONT><FONT COLOR=#bdaf9d>t</FONT><FONT COLOR=#b7ada1> </FONT><FONT COLOR=#b0aba6>W</FONT><FONT COLOR=#a9a9a9>a</FONT><FONT COLOR=#a69595>l</FONT><FONT COLOR=#a28080>l</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
				sleep(10)
				usr.Chakragain()
				if(usr.dir == NORTH)
					var/obj/puppetwall2/A = new /obj/puppetwall2/
					var/obj/puppetwall2/B = new /obj/puppetwall2/
					var/obj/puppetwall2/C = new /obj/puppetwall2/
					var/obj/puppetwall2/D = new /obj/puppetwall2/
					var/obj/puppetwall/E = new /obj/puppetwall/
					A.loc = locate(usr.x, usr.y+1, usr.z)
					C.loc = locate(usr.x+1, usr.y+1, usr.z)
					B.loc = locate(usr.x-1, usr.y+1, usr.z)
					D.loc = locate(usr.x-2, usr.y+1, usr.z)
					E.loc = locate(usr.x+2, usr.y+1, usr.z)
					A.dir = EAST
					B.dir = EAST
					C.dir = EAST
					D.dir = EAST
					E.dir = EAST
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == SOUTH)
					var/obj/puppetwall2/A = new /obj/puppetwall2/
					var/obj/puppetwall2/B = new /obj/puppetwall2/
					var/obj/puppetwall2/C = new /obj/puppetwall2/
					var/obj/puppetwall/D = new /obj/puppetwall/
					var/obj/puppetwall2/E = new /obj/puppetwall2/
					A.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-1, usr.z)
					D.loc = locate(usr.x-2, usr.y-1, usr.z)
					E.loc = locate(usr.x+2, usr.y-1, usr.z)
					A.dir = WEST
					B.dir = WEST
					C.dir = WEST
					D.dir = WEST
					E.dir = WEST
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == WEST)
					var/obj/puppetwall2/A = new /obj/puppetwall2/
					var/obj/puppetwall2/B = new /obj/puppetwall2/
					var/obj/puppetwall2/C = new /obj/puppetwall2/
					var/obj/puppetwall2/D = new /obj/puppetwall2/
					var/obj/puppetwall/E = new /obj/puppetwall/
					A.loc = locate(usr.x-1, usr.y, usr.z)
					C.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-2, usr.z)
					D.loc = locate(usr.x-1, usr.y+1, usr.z)
					E.loc = locate(usr.x-1, usr.y+2, usr.z)
					A.dir = NORTH
					B.dir = NORTH
					C.dir = NORTH
					D.dir = NORTH
					E.dir = NORTH
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == EAST)
					var/obj/puppetwall2/A = new /obj/puppetwall2/
					var/obj/puppetwall/B = new /obj/puppetwall/
					var/obj/puppetwall2/C = new /obj/puppetwall2/
					var/obj/puppetwall2/D = new /obj/puppetwall2/
					var/obj/puppetwall2/E = new /obj/puppetwall2/
					A.loc = locate(usr.x+1, usr.y, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x+1, usr.y-2, usr.z)
					D.loc = locate(usr.x+1, usr.y+1, usr.z)
					E.loc = locate(usr.x+1, usr.y+2, usr.z)
					A.dir = SOUTH
					B.dir = SOUTH
					C.dir = SOUTH
					D.dir = SOUTH
					E.dir = SOUTH
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
					return
				return

obj/var/tmp/Crystals=0
obj
	Crystals
		icon='Crystals.dmi'
		layer = 9999999999999999999999999999999999999
mob/Gurin
	verb
		CrystalSummoning()
			set category = "Ninjutsu"
			set name = "Crystal Summoning"
			set desc = "Crystal Summoning"
			if(usr.firing) // If the mob's firing var is one...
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
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.firing = 1
				view()<<"[usr]: Crystal Summoning!"
				var/obj/Crystals/F = new /obj/Crystals/
				var/obj/Crystals/G = new /obj/Crystals/
				var/obj/Crystals/H = new /obj/Crystals/
				var/obj/Crystals/I = new /obj/Crystals/
				var/obj/Crystals/J = new /obj/Crystals/
				var/obj/Crystals/L = new /obj/Crystals/
				var/obj/Crystals/A = new /obj/Crystals/
				var/obj/Crystals/B = new /obj/Crystals/
				var/obj/Crystals/M2 = new /obj/Crystals/
				var/obj/Crystals/N = new /obj/Crystals/
				var/obj/Crystals/O = new /obj/Crystals/
				var/obj/Crystals/P = new /obj/Crystals/
				var/obj/Crystals/D = new /obj/Crystals/
				var/obj/Crystals/E = new /obj/Crystals/
				var/obj/Crystals/C = new /obj/Crystals/
				var/obj/Crystals/K = new /obj/Crystals/
				var/obj/Crystals/Q = new /obj/Crystals/
				var/obj/Crystals/R = new /obj/Crystals/
				var/obj/Crystals/S = new /obj/Crystals/
				var/obj/Crystals/T = new /obj/Crystals/
				var/obj/Crystals/W = new /obj/Crystals/
				var/obj/Crystals/X = new /obj/Crystals/
				var/obj/Crystals/Y = new /obj/Crystals/
				var/obj/Crystals/Z = new /obj/Crystals/
				var/obj/Crystals/AB = new /obj/Crystals/
				var/obj/Crystals/AC = new /obj/Crystals/
				var/obj/Crystals/AD = new /obj/Crystals/
				var/obj/Crystals/AE = new /obj/Crystals/
				var/obj/Crystals/AF = new /obj/Crystals/
				var/obj/Crystals/AG = new /obj/Crystals/
				var/obj/Crystals/AH = new /obj/Crystals/
				var/obj/Crystals/AI = new /obj/Crystals/
				var/obj/Crystals/AJ = new /obj/Crystals/
				var/obj/Crystals/AK = new /obj/Crystals/
				var/obj/Crystals/AL = new /obj/Crystals/
				var/obj/Crystals/AM = new /obj/Crystals/
				var/obj/Crystals/AN = new /obj/Crystals/
				var/obj/Crystals/AO = new /obj/Crystals/
				var/obj/Crystals/AP = new /obj/Crystals/
				var/obj/Crystals/AQ = new /obj/Crystals/
				var/obj/Crystals/AR = new /obj/Crystals/
				var/obj/Crystals/AS = new /obj/Crystals/
				var/obj/Crystals/AT = new /obj/Crystals/
				var/obj/Crystals/AU = new /obj/Crystals/
				var/obj/Crystals/AV = new /obj/Crystals/
				var/obj/Crystals/AW = new /obj/Crystals/
				var/obj/Crystals/AX= new /obj/Crystals/
				var/obj/Crystals/AY = new /obj/Crystals/
				var/obj/Crystals/AZ = new /obj/Crystals/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.Crystals=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.Crystals=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.Crystals=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.Crystals=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.Crystals=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.Crystals=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.Crystals=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.Crystals=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.Crystals=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.Crystals=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.Crystals=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.Crystals=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.Crystals=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.Crystals=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.Crystals=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.Crystals=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.Crystals=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.Crystals=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.Crystals=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.Crystals=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.Crystals=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.Crystals=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.Crystals=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.Crystals=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.Crystals=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.Crystals=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.Crystals=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.Crystals=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.Crystals=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.Crystals=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.Crystals=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.Crystals=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.Crystals=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.Crystals=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.Crystals=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.Crystals=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.Crystals=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.Crystals=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.Crystals=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.Crystals=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.Crystals=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.Crystals=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.Crystals=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.Crystals=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.Crystals=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.Crystals=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.Crystals=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.Crystals=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.Crystals=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						view(M)<<"[M] was caught in [usr]'s Crystals"
						M.overlays+='Crystals.dmi'
						M.Frozen = 1
						sleep(200)
						M.overlays-='Crystals.dmi'
						M.Frozen = 0
						if(M.health<=0)
							M.Death(usr)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Parmor)
						M.armorhitrate += 6
						view(M)<<"[M] was caught in [usr]'s Crystals"
						M.overlays+='Crystals.dmi'
						M.Frozen = 1
						sleep(200)
						M.overlays-='Crystals.dmi'
						M.Frozen = 0
						if(M.health<=0)
							M.Death(usr)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Sarmor)
						M.armorhitrate += 6
						view(M)<<"[M] was caught in [usr]'s Crystals"
						M.overlays+='Crystals.dmi'
						M.Frozen = 1
						sleep(200)
						M.overlays-='Crystals.dmi'
						M.Frozen = 0
						if(M.health<=0)
							M.Death(usr)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					var/damage = round(usr.nin*6)
					view(M)<<"[M] was caught in [usr]'s Crystals"
					M.overlays+='Crystals.dmi'
					M.Frozen = 1
					sleep(200)
					M.overlays-='Crystals.dmi'
					M.health-=damage
					M.Frozen = 0
					view()<<"[usr]'s Crystals hurts [M] for [damage]!"
					if(M.health<=0)
						M.Death(usr)
				sleep(15)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0

mob/Gurin
	verb
		CrystalBlade()
			set category = "Ninjutsu"
			set name = "Crystal Blade"
			set desc = "Crystal Blade"

			if(usr.chakra <= 500000)
				usr<<"You dont have enough chakra!"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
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
			else
				view()<<"<font color=silver><b><font face=verdana>[usr]: Crystal Blade!!"
				usr.chakra -= 500000
				usr.overlays += 'crystal blade.dmi'
				usr.tai = usr.tai*2
				usr.inspecialstate = 1
				sleep(300)
				usr.inspecialstate = 0
				usr.overlays -= 'crystal blade.dmi'
				usr.tai = usr.Mtai

obj
	CrystalStrike
		icon = 'crystal strike.dmi'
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
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Crystal for [damage] damage!!","chat")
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
		 var/k = new/obj/CrystalStriketrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 CrystalStriketrail
  icon = 'crystal strike.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Gurin
	verb
		CrystalStrike() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Crystal Strike"
			set desc = "Crystal: Strike"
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
				if(usr.BambooStrikeuses >= 40)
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
					usr.BambooStrikeuses += 1
					usr.chakra -= 100
					usr.Frozen = 1
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Crystal: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/CrystalStrike/K = new /obj/CrystalStrike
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
						usr.BambooStrikeuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Crystal: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/CrystalStrike/K = new /obj/CrystalStrike
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(20)
						usr.firing = 0
						sleep(11)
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
					usr<<output("You failed to use Crystal: Strike","chat")

mob/Gurin
	verb
		CrystalKyuu(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Crystal Kyuu"
			usr.Handseals()
			if(!usr.handseals)
				return
			if(usr.firing)
				return
			if(usr.sphere)
				return
			if(usr.Kaiten)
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
			if(M.captured)
				usr<<"He is already caught!"
				return
			else
				if(!usr.firing)
					usr.chakra -= 10000
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.KyuuN += 1
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Crystal Kyuu!"
					M.overlays+='Crystals.dmi'
					M.captured=1
					usr.Chakragain()
					M.Frozen=1
					sleep(100)
					if(M)
						M.captured=0
						M.Frozen=0
						M.overlays-='Crystals.dmi'
						M.overlays-='Crystals.dmi'
						M.overlays-='Crystals.dmi'
						M.overlays-='Crystals.dmi'
						usr.firing=0
					return

obj
	bamboowall
		icon = 'bamboo wall.dmi'
		layer = 999999999999
		density = 1
obj
	bamboowall2
		icon = 'bamboo wall2.dmi'
		layer = 999999999999
		density = 1

mob/zetsu
	verb
		BambooWall() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Bamboo Wall"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 4000)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.chakra -= 3900
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#deb887>B</FONT><FONT COLOR=#d8b78b>a</FONT><FONT COLOR=#d2b590>m</FONT><FONT COLOR=#cbb394>b</FONT><FONT COLOR=#c4b199>o</FONT><FONT COLOR=#bdaf9d>o</FONT><FONT COLOR=#b7ada1> </FONT><FONT COLOR=#b0aba6>W</FONT><FONT COLOR=#a9a9a9>a</FONT><FONT COLOR=#a69595>l</FONT><FONT COLOR=#a28080>l</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
				sleep(10)
				usr.Chakragain()
				if(usr.dir == NORTH)
					var/obj/bamboowall2/A = new /obj/bamboowall2/
					var/obj/bamboowall2/B = new /obj/bamboowall2/
					var/obj/bamboowall2/C = new /obj/bamboowall2/
					var/obj/bamboowall2/D = new /obj/bamboowall2/
					var/obj/bamboowall/E = new /obj/bamboowall/
					A.loc = locate(usr.x, usr.y+1, usr.z)
					C.loc = locate(usr.x+1, usr.y+1, usr.z)
					B.loc = locate(usr.x-1, usr.y+1, usr.z)
					D.loc = locate(usr.x-2, usr.y+1, usr.z)
					E.loc = locate(usr.x+2, usr.y+1, usr.z)
					A.dir = EAST
					B.dir = EAST
					C.dir = EAST
					D.dir = EAST
					E.dir = EAST
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == SOUTH)
					var/obj/bamboowall2/A = new /obj/bamboowall2/
					var/obj/bamboowall2/B = new /obj/bamboowall2/
					var/obj/bamboowall2/C = new /obj/bamboowall2/
					var/obj/bamboowall/D = new /obj/bamboowall/
					var/obj/bamboowall2/E = new /obj/bamboowall2/
					A.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-1, usr.z)
					D.loc = locate(usr.x-2, usr.y-1, usr.z)
					E.loc = locate(usr.x+2, usr.y-1, usr.z)
					A.dir = WEST
					B.dir = WEST
					C.dir = WEST
					D.dir = WEST
					E.dir = WEST
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == WEST)
					var/obj/bamboowall2/A = new /obj/bamboowall2/
					var/obj/bamboowall2/B = new /obj/bamboowall2/
					var/obj/bamboowall2/C = new /obj/bamboowall2/
					var/obj/bamboowall2/D = new /obj/bamboowall2/
					var/obj/bamboowall/E = new /obj/bamboowall/
					A.loc = locate(usr.x-1, usr.y, usr.z)
					C.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-2, usr.z)
					D.loc = locate(usr.x-1, usr.y+1, usr.z)
					E.loc = locate(usr.x-1, usr.y+2, usr.z)
					A.dir = NORTH
					B.dir = NORTH
					C.dir = NORTH
					D.dir = NORTH
					E.dir = NORTH
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == EAST)
					var/obj/bamboowall2/A = new /obj/bamboowall2/
					var/obj/bamboowall/B = new /obj/bamboowall/
					var/obj/bamboowall2/C = new /obj/bamboowall2/
					var/obj/bamboowall2/D = new /obj/bamboowall2/
					var/obj/bamboowall2/E = new /obj/bamboowall2/
					A.loc = locate(usr.x+1, usr.y, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x+1, usr.y-2, usr.z)
					D.loc = locate(usr.x+1, usr.y+1, usr.z)
					E.loc = locate(usr.x+1, usr.y+2, usr.z)
					A.dir = SOUTH
					B.dir = SOUTH
					C.dir = SOUTH
					D.dir = SOUTH
					E.dir = SOUTH
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
					return
				return


obj
	BambooStrike
		icon = 'bamboo strike.dmi'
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
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Bamboo for [damage] damage!!","chat")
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
		 var/k = new/obj/BambooStriketrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 BambooStriketrail
  icon = 'bamboo strike.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/zetsu
	verb
		BambooStrike() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Bamboo Strike"
			set desc = "Bamboo: Strike"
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
				if(usr.BambooStrikeuses >= 40)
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
					usr.BambooStrikeuses += 1
					usr.chakra -= 100
					usr.Frozen = 1
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Bamboo: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/BambooStrike/K = new /obj/BambooStrike
					usr.underlays += 'bamboo strike start.dmi'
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
					usr.underlays -= 'bamboo strike start.dmi'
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
						usr.BambooStrikeuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Bamboo: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/BambooStrike/K = new /obj/BambooStrike
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(20)
						usr.firing = 0
						sleep(11)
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
					usr<<output("You failed to use Bamboo: Strike","chat")


mob/zetsu
	verb
		VineSousou()
			set category = "Ninjutsu"
			set name = "Vine Sousou"
			for(var/mob/M in oview(10,usr))
				if(usr.sphere)
					return
				if(usr.chakra<=10000)
					usr<<output("Not Enough Chakra","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 10
					return
				if(M.Sarmor)
					M.armorhitrate += 10
					return
				if(M.captured)
					usr.random=rand(1,3)
					if(usr.random==2)
						usr.firing=1
						var/damage=usr.nin*20
						view(usr)<<output("Vine Sousou!","chat")
						flick("vine sousou",M)
						M.overlays-='vine kyuu.dmi'
						M.overlays-='vine kyuu.dmi'
						usr.Chakragain()
						M.overlays-='vine kyuu.dmi'
						M.health-=damage
						M.captured=0
						usr.firing=0
						if(M.health<=0)
							M.Death(usr)
					else
						usr<<output("You fail to use Vine Sousou","chat")
						usr.firing=1
						sleep(10)
						usr.firing=0
						return
				else
					return

mob/zetsu
	verb
		VineKyuu(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Vine Kyuu"
			usr.Handseals()
			if(!usr.handseals)
				return
			if(usr.firing)
				return
			if(usr.sphere)
				return
			if(usr.Kaiten)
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
			if(M.captured)
				usr<<"He is already caught!"
				return
			else
				if(usr.KyuuN>=100)
					usr.chakra -= 10000
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.KyuuN += 1
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Vine Kyuu!"
					M.overlays+='vine kyuu.dmi'
					M.captured=1
					usr.Chakragain()
					M.Frozen=1
					sleep(100)
					if(M)
						M.captured=0
						M.Frozen=0
						M.overlays-='vine kyuu.dmi'
						M.overlays-='vine kyuu.dmi'
						M.overlays-='vine kyuu.dmi'
						M.overlays-='vine kyuu.dmi'
						usr.firing=0
					return
				else
					usr.random=rand(1,5)
					if(usr.random==1)
						usr.chakra -= 10000
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.KyuuN += 1
						view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Vine Kyuu!"
						M.overlays+='vine kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(100)
						if(M)
							M.captured=0
							M.Frozen=0
							M.overlays-='vine kyuu.dmi'
							M.overlays-='vine kyuu.dmi'
							M.overlays-='vine kyuu.dmi'
							M.overlays-='vine kyuu.dmi'
							usr.firing=0
						return
					if(usr.random==2)
						usr.chakra -= 10000
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.KyuuN += 1
						view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Vine Kyuu!"
						M.overlays+='vine kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(100)
						if(M)
							M.captured=0
							M.Frozen=0
							M.overlays-='vine kyuu.dmi'
							M.overlays-='vine kyuu.dmi'
							M.overlays-='vine kyuu.dmi'
							M.overlays-='vine kyuu.dmi'
						usr.firing=0
						return
					if(usr.random==3)
						usr<<"You fail to use Vine Kyuu"
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					if(usr.random==4)
						usr<<"You fail to use Vine Kyuu"
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					if(usr.random==5)
						usr<<"You fail to use Vine Kyuu"
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					sleep(100)
					usr.firing=0
					if(M)
						M.captured=0



mob/zetsu
	verb
		VineTrap() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Vine Trap"
			set desc = "Vine Trap"
			if(usr.usingvinetrap)
				usr<<output("You must wait to use this again!","chat")
				return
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
				usr<<output("You begin to put your vines in the ground!","chat")
				usr.usingvinetrap = 1
				sleep(7)
				usr<<output("You set a vine trap!","chat")
				var/obj/vinetrap/S = new /obj/vinetrap
				S.loc = src.loc
				S.Gowner=usr
				sleep(250)
				usr.usingvinetrap = 0

turf/Entered(O)
	for(var/obj/vinetrap/Obj in src.contents)
		Obj.Trigger(O)
	..()

obj/vinetrap
	icon = 'vine trap set.dmi'
	proc/Trigger(mob/M)
		if(istype(M,/obj/)) del(M)
		else
			if(M.immortal)
				view(4)<<"[M] stepped on a vine trap!"
				M.overlays += 'vine trap.dmi'
				M.Frozen = 1
				sleep(15)
				M.overlays -= 'vine trap.dmi'
				M.Frozen = 0
				del src
				return
			if(M.Parmor)
				M.armorhitrate += 10
				view(4)<<"[M] stepped on a vine trap!"
				M.overlays += 'vine trap.dmi'
				M.Frozen = 1
				sleep(15)
				M.overlays -= 'vine trap.dmi'
				M.Frozen = 0
				del src
				return
			if(M.Sarmor)
				M.armorhitrate += 10
				view(4)<<"[M] stepped on a vine trap!"
				M.overlays += 'vine trap.dmi'
				M.Frozen = 1
				sleep(15)
				M.overlays -= 'vine trap.dmi'
				M.Frozen = 0
				del src
				return
			if(M.health>=1)
				view(4)<<"[M] stepped on a vine trap!"
				M.overlays += 'vine trap.dmi'
				M.Frozen = 1
				sleep(45)
				M.overlays -= 'vine trap.dmi'
				M.Frozen = 0
				var/mob/O = src.Gowner
				M.health -= O.nin*2
				M.Death(O)
			del src

mob/pein
	verb
		ChakraBarrier()
			set category = "Doujutsu"
			set name = "Chakra Barrier"
			set desc = "Chakra Barrier"
			if(usr.chakra <= 5000)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(!usr.Sarmor)
				usr.Frozen=1
				usr.firing = 1
				usr.overlays += 'chakra barrier.dmi'
				usr.Sarmor = 1
				INGYROSHIELD
				if(usr.Sarmor)
					if(usr.armorhitrate >= 60)
						view()<<"[usr]'s chakra barrier was over power'd and is destroyed"
						usr.overlays -= 'chakra barrier.dmi'
						usr.Frozen=0
						usr.firing = 0
						usr.armorhitrate = 0
						usr.overlays -= 'gyro shield.dmi'
						usr.Sarmor = 0
					else
						sleep(10)
						goto INGYROSHIELD
			else if(usr.Sarmor)
				usr.Frozen=0
				usr.firing = 0
				usr.armorhitrate = 0
				usr.overlays -= 'chakra barrier.dmi'
				usr.Sarmor = 0


mob/Orochimaru
	verb
		LegendaryKusangi()
			set category = "Ninjutsu"
			set name = "Legendary Kusangi"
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
			if(!usr.inlegendarykusangi)
				view()<<"<font color = red>[usr] pulls the Legendary Kusangi out of there mouth!"
				usr.overlays += 'legendary kusangi.dmi'
				usr.inlegendarykusangi = 1
				usr.inspecialstate = 1
				usr.tai = usr.tai*8
			else if(usr.inlegendarykusangi)
				view()<<"<font color = red>[usr] stuffs the Legendary Kusangi back in there mouth!"
				usr.overlays -= 'legendary kusangi.dmi'
				usr.inlegendarykusangi = 0
				usr.inspecialstate = 0
				usr.tai = usr.Mtai

mob/Yuuhi
	verb
		JubakuSatsu(var/mob/M in oview(6))
			set category = "Ninjutsu"
			set name = "Jubaku Satsu"
			set desc = "Jubaku Satsu-Tree Binding Death"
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
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Jubaku Satsu-Tree Binding Death!","chat")
				M.Frozen = 1
				M.firing = 1
				M.underlays += 'Jubaku Satsu.dmi'
				M.overlays += 'Jubaku Satsu Bind.dmi'
				sleep(100)
				M.Frozen = 0
				M.firing = 0
				M.underlays -= 'Jubaku Satsu.dmi'
				M.overlays -= 'Jubaku Satsu Bind.dmi'
				M.health -= usr.gen*2
				M.Death(usr)

mob/Yuuhi
	verb
		PetalEscape()
			set category = "Ninjutsu"
			set name = "Petal Escape"
			if(usr.chakra <= 100000)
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
			if(!usr.scatterOUT&&!usr.firing)
				usr.scatterOUT=1
				var/list/O = usr.overlays.Copy()
				usr.icon = 'petal.dmi'
				usr.immortal = 1
				usr.density = 0
				usr.cansave = 0
				usr.overlays = usr.overlays.Remove(usr.overlays)
				sleep(200)
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.scatterOUT =0
				usr.cansave = 1
				usr.immortal = 0
				usr.density = 1

mob/Yuuhi
	verb
		PetalDissolve(var/mob/M in oview(6))
			set category = "Ninjutsu"
			set name = "Petal Dissolve"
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
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Flower Petal Dissolve!","chat")
				M.Frozen = 1
				M.firing = 1
				M.overlays += 'Petal Dissolve.dmi'
				sleep(100)
				M.Frozen = 0
				M.firing = 0
				M.overlays -= 'Petal Dissolve.dmi'
				M.health -= usr.gen*2
				M.Death(usr)

mob/zetsu
	verb
		GoUnderground()
			set category = "Ninjutsu"
			set name = "Go Underground"
			if(usr.chakra <= 100000)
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
			if(!usr.scatterOUT&&!usr.firing)
				usr.scatterOUT=1
				var/list/O = usr.overlays.Copy()
				usr.icon = 'underground.dmi'
				usr.immortal = 1
				usr.density = 0
				usr.cansave = 0
				usr.overlays = usr.overlays.Remove(usr.overlays)
				sleep(200)
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.scatterOUT =0
				usr.cansave = 1
				usr.immortal = 0
				usr.density = 1

mob/marionet
	verb
		HirukoShield()
			set category = "Marionet"
			set name = "Hiruko Shield"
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
			if(!usr.Parmor&&usr.Village=="Akatsuki")
				view()<<"<font color = red>[usr]: Hiruko Shield!"
				usr.overlays += 'hiruko shield.dmi'
				usr.Parmor = 1
				INHIRUKOSHIELD
				if(usr.Parmor)
					if(usr.armorhitrate >= 26)
						view()<<"[usr]'s hiruko shield shatters"
						usr.armorhitrate=0
						usr.overlays -= 'hiruko shield.dmi'
						usr.Parmor = 0
					else
						sleep(10)
						goto INHIRUKOSHIELD
			else if(usr.Parmor)
				view()<<"[usr]'s hiruko shield is removed"
				usr.armorhitrate=0
				usr.overlays -= 'hiruko shield.dmi'
				usr.Parmor = 0

mob/Temari
	verb
		FanFlight()
			set category = "Ninjutsu"
			set name = "Fan Flight"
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
			if(!usr.UsingFanFlight)
				view()<<"<font color = red>[usr]: Fan Flight!"
				view()<<"<font color = red>[usr] Takes off into the air!"
				usr.underlays += 'temari flight.dmi'
				usr.UsingFanFlight = 1
				usr.density = 0
				sleep(250)
				usr.density = 1
				view()<<"<font color = red>[usr] lands on the ground!"
				usr.underlays -= 'temari flight.dmi'
				usr.UsingFanFlight = 0

mob
	FluteSummonings
		TayuyaSummonings
			human = 1
			NPC = 1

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
						flick("attack",src)
						P.health -= Damage
						view() << "The [src] attacks [M] for [Damage]!"
						P.Death(src)
						sleep(5)
						src.firing=0
mob
	var
		tmp/TayuyaSummoningsOut = 0

mob/Tayuya
	verb
		SummoningOne()
			set category = "Ninjutsu"
			set name = "Mugan Summoning One"
			if(usr.chakra <= 50000)
				usr<<"Not enough chakra(need 50000)"
				return
			if(!usr.wearingtayuyaflute)
				usr<<"Must equip your flute!"
				return
			if(!usr.TayuyaSummoningsOut)
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Mugan Summoning One!","chat")
				usr.TayuyaSummoningsOut = 1
				var/mob/FluteSummonings/TayuyaSummonings/M = new(locate(usr.x+1,usr.y,usr.z))
				usr.controlled = M
				usr.client.eye = M
				usr.client.perspective = 255
				usr.inspecialstate = 1
				M.owner=usr
				M.name="Mugen Summoning"
				M.icon='Mugen Summonings1.dmi'
				M.Oicon='Mugen Summonings1.dmi'
				M.tai=usr.tai*6
				M.nin=usr.nin*6
				M.gen=usr.gen*6
				M.health = usr.health*6
				M.chakra = usr.chakra*6
				M.Village = usr.Village
				M.level = usr.level*6
				M.waterwalk = 1
			else if(usr.TayuyaSummoningsOut)
				usr.TayuyaSummoningsOut = 0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/FluteSummonings/TayuyaSummonings/M)
					if(M.owner==usr)
						del(M)
mob/Tayuya
	verb
		SummoningTwo()
			set category = "Ninjutsu"
			set name = "Mugan Summoning Two"
			if(usr.chakra <= 50000)
				usr<<"Not enough chakra(need 50000)"
				return
			if(!usr.wearingtayuyaflute)
				usr<<"Must equip your flute!"
				return
			if(!usr.TayuyaSummoningsOut)
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Mugan Summoning Two!","chat")
				usr.TayuyaSummoningsOut = 1
				var/mob/FluteSummonings/TayuyaSummonings/M = new(locate(usr.x+1,usr.y,usr.z))
				usr.controlled = M
				usr.client.eye = M
				usr.client.perspective = 255
				usr.inspecialstate = 1
				M.owner=usr
				M.name="Mugen Summoning"
				M.icon='Mugen Summonings2.dmi'
				M.Oicon='Mugen Summonings2.dmi'
				M.tai=usr.tai*6
				M.nin=usr.nin*6
				M.gen=usr.gen*6
				M.health = usr.health*6
				M.chakra = usr.chakra*6
				M.Village = usr.Village
				M.level = usr.level*6
				M.waterwalk = 1
			else if(usr.TayuyaSummoningsOut)
				usr.TayuyaSummoningsOut = 0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/FluteSummonings/TayuyaSummonings/M)
					if(M.owner==usr)
						del(M)
mob/Tayuya
	verb
		SummoningThree()
			set category = "Ninjutsu"
			set name = "Mugan Summoning Three"
			if(usr.chakra <= 50000)
				usr<<"Not enough chakra(need 50000)"
				return
			if(!usr.wearingtayuyaflute)
				usr<<"Must equip your flute!"
				return
			if(!usr.TayuyaSummoningsOut)
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Mugan Summoning Three!","chat")
				usr.TayuyaSummoningsOut = 1
				var/mob/FluteSummonings/TayuyaSummonings/M = new(locate(usr.x+1,usr.y,usr.z))
				usr.controlled = M
				usr.client.eye = M
				usr.client.perspective = 255
				usr.inspecialstate = 1
				M.owner=usr
				M.name="Mugen Summoning"
				M.icon='Mugen Summonings3.dmi'
				M.Oicon='Mugen Summonings3.dmi'
				M.tai=usr.tai*6
				M.nin=usr.nin*6
				M.gen=usr.gen*6
				M.health = usr.health*6
				M.chakra = usr.chakra*6
				M.Village = usr.Village
				M.level = usr.level*6
				M.waterwalk = 1
			else if(usr.TayuyaSummoningsOut)
				usr.TayuyaSummoningsOut = 0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/FluteSummonings/TayuyaSummonings/M)
					if(M.owner==usr)
						del(M)

mob/Aburame
	verb
		BugShield() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Bug Shield"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.Sarmor)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>B</FONT><FONT COLOR=#3a48f7>u</FONT><FONT COLOR=#7491ef>g</FONT><FONT COLOR=#add8e6> </FONT><FONT COLOR=#83c3cd>S</FONT><FONT COLOR=#57adb4>hield</FONT><FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.Frozen=1
				usr.firing = 1
				usr.overlays += 'bug shield.dmi'
				usr.Sarmor = 1
				INBUGSHIELD
				if(usr.Sarmor)
					if(usr.armorhitrate >= 13)
						view()<<"[usr]'s bug shield is destroyed"
						usr.overlays -= 'bug shield.dmi'
						usr.Frozen=0
						usr.firing = 0
						usr.armorhitrate = 0
						usr.overlays -= 'bug shield.dmi'
						usr.Sarmor = 0
					else
						sleep(10)
						goto INBUGSHIELD
			else if(usr.Sarmor)
				usr.Frozen=0
				usr.firing = 0
				usr.armorhitrate = 0
				usr.overlays -= 'bug shield.dmi'
				usr.Sarmor = 0
				usr<<output("You release Bug Shield.","chat")

mob/Nara
	verb
		Meditate() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Meditate"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(usr.firing)
				usr<<"Not now!"
				return
			if(usr.Kshibari)
				usr<<"Must revert shadow!"
				return
			if(!usr.meditatemode)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>.................<FONT COLOR=#2c969a>..........</FONT><FONT COLOR=#008080>........</FONT>","chat")
				usr.meditatemode = 1
				usr.inspecialstate = 1
			else if(usr.meditatemode)
				usr.inspecialstate = 0
				usr.meditatemode = 0
				view()<<"[usr].................."


/////////////////////////////////////////////////////////////////////////////////////////

mob/Akatsuki
	verb
		GenryuKyuFujinKyuubi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Kyuubi)"
			set desc = "Steals a Kyuubi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Kyuubi)
				usr<<output("They do not have Kyuubi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("<font size=5>RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("<font size=5>RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Kyuubi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Kyuubi=0
					M.verbs -= /mob/Demon/verb/DKyuubi
					usr.Kyuubi=1
					usr.verbs += /mob/Demon/verb/DKyuubi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinKyuubi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinSanbi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Sanbi)"
			set desc = "Steals a Sanbi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Sanbi)
				usr<<output("They do not have Sanbi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Sanbi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Sanbi=0
					M.verbs -= /mob/Demon/verb/DSanbi
					usr.Sanbi=1
					usr.verbs += /mob/Demon/verb/DSanbi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinSanbi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinNibi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Nibi)"
			set desc = "Steals a Nibi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Nibi)
				usr<<output("They do not have Nibi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Nibi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Nibi=0
					M.verbs -= /mob/Demon/verb/DNibi
					usr.Nibi=1
					usr.verbs += /mob/Demon/verb/DNibi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinNibi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinShukkaku(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Shukaku)"
			set desc = "Steals a Shukaku Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Shukaku)
				usr<<output("They do not have Shukaku!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Shukaku)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Shukaku=0
					M.verbs -= /mob/Demon/verb/DShukaku
					usr.Shukaku=1
					usr.verbs += /mob/Demon/verb/DShukaku
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinShukkaku()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinYonbi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Yonbi)"
			set desc = "Steals a Yonbi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Yonbi)
				usr<<output("They do not have Yonbi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Yonbi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Yonbi=0
					M.verbs -= /mob/Demon/verb/DYonbi
					usr.Yonbi=1
					usr.verbs += /mob/Demon/verb/DYonbi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinYonbi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinRokubi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Rokubi)"
			set desc = "Steals a Rokubi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Rokubi)
				usr<<output("They do not have Rokubi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Rokubi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Rokubi=0
					M.verbs -= /mob/Demon/verb/DRokubi
					usr.Rokubi=1
					usr.verbs += /mob/Demon/verb/DRokubi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinRokubi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinGobi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Gobi)"
			set desc = "Steals a Gobi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Gobi)
				usr<<output("They do not have Gobi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Gobi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Gobi=0
					M.verbs -= /mob/Demon/verb/DGobi
					usr.Gobi=1
					usr.verbs += /mob/Demon/verb/DGobi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinGobi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinHachibi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Hachibi)"
			set desc = "Steals a Hachibi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Hachibi)
				usr<<output("They do not have Hachibi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Hachibi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Hachibi=0
					M.verbs -= /mob/Demon/verb/DHachibi
					usr.Hachibi=1
					usr.verbs += /mob/Demon/verb/DHachibi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinHachibi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")
mob/Akatsuki
	verb
		GenryuKyuFujinShichibi(mob/M in get_step(src,SOUTH))
			set category = "Ninjutsu"
			set name = "Genryu Kyu Fujin(Shichibi)"
			set desc = "Steals a Shichibi Demon"
			if(global.roleplay)
				usr<<"You cannot during the attack on a village..."
				return
			if(usr.chakra <= 50000)
				usr<<"You dont have enough chakra(need 50000)!"
				return
			if(usr.stoledemon)
				usr<<"You can only steal one demon........."
				return
			if(M.indemon)
				usr<<"You can not take there demon while it is active......"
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
			if(!M.Shichibi)
				usr<<output("They do not have Shichibi!","chat")
				return
			if(M.Village=="Akatsuki")
				usr<<"You can not steal another Akatsuki members demon"
				return
			if(!usr.stoledemon&&usr.Village=="Akatsuki")
				M<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				usr<<output("RELOG DURING THIS PROCESS AND YOU WILL BE BANNED!","chat")
				view(usr)<<output("Deidara: Lets bring this Jinchuuriki back to the statue!","chat")
				M.Frozen = 1
				M.firing=1
				usr.firing=1
				usr.Frozen = 1
				M.inspecialstate=1
				usr.inspecialstate=1
				sleep(10)
				M.loc = locate(171,150,3)
				usr.loc = locate(171,153,3)
				view(usr)<<output("Itachi: Time to seal this Bijuu begin performing the seal!","chat")
				if(M.Shichibi)
					view(usr)<<output("Pain: Now concentrate we almost have the demon!","chat")
					sleep(40)
					view(usr)<<output("Tobi: Weeeeeeee i was so good at catching this Jinchuuriki!","chat")
					view(usr)<<output("Zetsu: You didn't catch him you idiot!","chat")
					sleep(25)
					view(usr)<<output("Hidan: After this may i destroy his body for Jashin!","chat")
					view(usr)<<output("Kakuzu: You and killing hehe!","chat")
					sleep(20)
					view(usr)<<output("Pain: Quiet and put all you've got into this we are about to finish the seal!","chat")
					sleep(15)
					usr.stoledemon=1
					M.Shichibi=0
					M.verbs -= /mob/Demon/verb/DShichibi
					usr.Shichibi=1
					usr.verbs += /mob/Demon/verb/DShichibi
					view(usr)<<output("Pain: Finally the seal is complete!","chat")
					sleep(5)
					usr.loc = locate(166,152,3)
					usr.verbs -= new /mob/Akatsuki/verb/GenryuKyuFujinShichibi()
					M.Frozen=0
					M.firing=0
					usr.Frozen=0
					usr.firing=0
					M.inspecialstate=0
					usr.inspecialstate=0
					M.SaveK()
					usr.SaveK()
					M.health=0
					M.Death(usr)
			else
				usr<<output("You failed to take the bijuu!","chat")

mob
	GedouJutsu
		GedouBody
			human = 1

			proc/Die()
				del(src)
mob/GedouJutsu
	verb
		GedouBodyPunch()
			set category="Gedou Rinne Tensei"
			set name="Gedou Attack"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.usinggedourinne)
							var/damage = round(E.tai/1.5 + E.swordD)
							damage+=rand(1,damage)
							M.blood()
							view() << "<font size=1>[E] attacks [M] for [damage]!"
							M.health -= damage
							M.Death(usr)
		GedouBodyChakraBarrier()
			set category = "Gedou Rinne Tensei"
			set name = "Gedou Chakra Barrier"
			set desc = "Gedou Chakra Barrier"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					if(!E.chakrabarrier)
						E.chakrabarrier = 1
						E.Frozen = 1
						E.immortal = 1
						E.overlays += 'chakra barrier.dmi'
					else if(E.chakrabarrier)
						E.Frozen = 0
						E.chakrabarrier = 0
						E.immortal = 0
						E.overlays -= 'chakra barrier.dmi'
		GedouBodyDoubleChakraBarrier()
			set category = "Gedou Rinne Tensei"
			set name = "Gedou Double Chakra Barrier"
			set desc = "Gedou Double Chakra Barrier"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					if(!E.chakrabarrier)
						E.chakrabarrier = 1
						E.Frozen = 1
						E.immortal = 1
						E.overlays += 'chakra barrier.dmi'
						usr.Frozen = 1
						usr.immortal = 1
						usr.overlays += 'chakra barrier.dmi'
					else if(E.chakrabarrier)
						E.Frozen = 0
						E.chakrabarrier = 0
						E.immortal = 0
						E.overlays -= 'chakra barrier.dmi'
						usr.Frozen = 0
						usr.immortal = 0
						usr.overlays -= 'chakra barrier.dmi'
/*		GedouBodyBanshouTenin() // Verb used for firing the beam
			set category = "Gedou Rinne Tensei"
			set name = "Gedou Banshou Ten'in"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					for(var/mob/M in oview(E))
						if(E.usingbanshoutenin)
							usr<<output("You've already used this wait to use it again!","chat")
							return
						switch(input("Which you wish to do?", text) in list ("Pull","Push","Freeze","Cancel"))
							if("Pull")
								view()<<output("[usr]: Banshou Ten'in!","chat")
								E.usingbanshoutenin = 1
								M.loc = usr.loc
								if(E.dir==NORTH)
									M.y+=1
								if(E.dir==SOUTH)
									M.y-=1
								if(E.dir==WEST)
									M.x-=1
								if(E.dir==EAST)
									M.x+=1
								sleep(250)
								E.usingbanshoutenin = 0
								return
							if("Push")
								view()<<output("[usr]: Banshou Ten'in!","chat")
								E.chakra -= 10000
								E.Chakragain()
								E.usingbanshoutenin = 1
								if(E.dir==NORTH)
									step(M,NORTH)
									step(M,NORTH)
									step(M,NORTH)
									step(M,NORTH)
									step(M,NORTH)
								if(E.dir==SOUTH)
									step(M,SOUTH)
									step(M,SOUTH)
									step(M,SOUTH)
									step(M,SOUTH)
									step(M,SOUTH)
								if(E.dir==WEST)
									step(M,WEST)
									step(M,WEST)
									step(M,WEST)
									step(M,WEST)
									step(M,WEST)
								if(E.dir==EAST)
									step(M,EAST)
									step(M,EAST)
									step(M,EAST)
									step(M,EAST)
									step(M,EAST)
								sleep(250)
								E.usingbanshoutenin = 0
								return
							if("Freeze")
								view()<<output("[usr]: Banshou Ten'in!","chat")
								M.Frozen = 1
								E.usingbanshoutenin = 1
								sleep(100)
								M.Frozen = 0
								sleep(150)
								E.usingbanshoutenin = 0
								return
							if("Cancel")
								return	*/
		GedouBodyFormBlade()
			set category = "Gedou Rinne Tensei"
			set name = "Gedou Form Blade"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					if(!E.inblackblade)
						E.overlays += 'black blade.dmi'
						E.inblackblade = 1
					else if(E.inblackblade)
						E.overlays -= 'black blade.dmi'
						E.inblackblade = 0
		GedouBodyDeathGodsStrike() // Verb used for firing the beam
			set category = "Gedou Rinne Tensei"
			set name = "Gedou Death Gods Strike"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					for(var/mob/M in oview(E))
						if(E.usringdeathgodsstrike)
							usr<<output("You've already used this wait to use it again!","chat")
							return
						if(!E.usringdeathgodsstrike)
							E.usringdeathgodsstrike = 1
							usr.usringdeathgodsstrike = 1
							M.health = 0
							M.chakra = 0
							M.Death(usr)
							usr.health -= usr.health/2
							usr.chakra -= usr.chakra/2
							E.health -= E.health/2
							E.chakra -= E.chakra/2
							E.Death(usr)
							sleep(700)
							E.usringdeathgodsstrike = 0
							usr.usringdeathgodsstrike = 0
		GedouBodyKuchiyoseNoJutsu()
			set category = "Gedou Rinne Tensei"
			set name = "Gedou Kuchiyose No Jutsu(Dog)"
			for(var/mob/GedouJutsu/GedouBody/E)
				if(E.owner==usr)
					if(E.chakra <= 50000)
						usr<<"Not enough chakra(need 50000)"
						return
					if(!E.paindogsummoningsout)
						view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Kuchiyose No Jutsu(Dog)!","chat")
						E.paindogsummoningsout = 1
						usr.paindogsummoningsout = 1
						var/mob/PainSummonings/SummoningDog/M = new(locate(E.x+1,E.y,E.z))
						usr.controlled = M
						usr.client.eye = M
						usr.client.perspective = 255
						usr.inspecialstate = 1
						M.owner=usr
						M.name="[usr.name]'s Two-Headed Dog"
						M.tai=usr.tai*6
						M.nin=usr.nin*6
						M.gen=usr.gen*6
						M.health = usr.health*6
						M.chakra = usr.chakra*6
						M.Village = usr.Village
						M.level = usr.level*6
						M.waterwalk = 1
					else if(E.paindogsummoningsout)
						E.paindogsummoningsout = 0
						usr.paindogsummoningsout = 0
						usr.controlled = null
						usr.client.eye = src
						usr.inspecialstate = 0
						for(var/mob/PainSummonings/SummoningDog/M)
							if(M.owner==usr)
								del(M)
						for(var/mob/GedouJutsu/GedouBody/G)
							if(G.owner==usr)
								usr.controlled = G
								usr.client.eye = G
								usr.client.perspective = 255

mob/Pain
	verb
		GedouRinneTensei()
			set category = "Doujutsu"
			set name = "Gedou Rinne Tensei"
			set desc = "Gedou Rinne Tensei: Life and Death"
			for(var/obj/corpse/C in oview(1))
				if(usr.gedoucooldown)
					usr<<"You must wait for the side effects to were off!"
					return
				if(!usr.usinggedourinne)
					view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Gedou Rinne Tensei!.................Gedou!","chat")
					usr.usinggedourinne = 1
					usr.cantrest = 0
					usr.inspecialstate = 1
					usr.Frozen = 1
					usr.random = rand(1,5)
					switch(input("Which one do you wish to reborn?", text) in list ("Body One","Body Two","Body Three","Body Four","Body Five"))
						if("Body One")
							var/mob/GedouJutsu/GedouBody/M = new(locate(C.x+1,C.y,C.z))
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyPunch()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyFormBlade()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyDeathGodsStrike()
							usr.controlled = M
							usr.client.eye = M
							usr.client.perspective = 255
							M.isGedouRinneTensei=1
							M.owner=usr
							M.name="[usr.name]"
							M.tai=usr.tai*6
							M.nin=usr.nin*6
							M.gen=usr.gen*6
							M.icon = 'rinnegan eyes base1.dmi'
							M.Oicon = 'rinnegan eyes base1.dmi'
							M.overlays += usr.overlays
							M.health = usr.health*6
							M.chakra = usr.chakra*6
							M.Village = usr.Village
							M.level = usr.level*6
							M.client = 1
							M.waterwalk = 1
							usr.overlays += 'rokudou base gedou.dmi'
							usr.underlays += 'rokudou base gedou2.dmi'
						if("Body Two")
							var/mob/GedouJutsu/GedouBody/M = new(locate(C.x+1,C.y,C.z))
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyPunch()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyChakraBarrier()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyDoubleChakraBarrier()
							usr.controlled = M
							usr.client.eye = M
							usr.client.perspective = 255
							M.owner=usr
							M.name="[usr.name]"
							M.tai=usr.tai*6
							M.isGedouRinneTensei=1
							M.nin=usr.nin*6
							M.gen=usr.gen*6
							M.icon = 'rinnegan eyes base2.dmi'
							M.Oicon = 'rinnegan eyes base2.dmi'
							M.overlays += usr.overlays
							M.health = usr.health*6
							M.chakra = usr.chakra*6
							M.Village = usr.Village
							M.level = usr.level*6
							M.client = 1
							M.waterwalk = 1
							usr.overlays += 'rokudou base gedou.dmi'
							usr.underlays += 'rokudou base gedou2.dmi'
						if("Body Three")
							var/mob/GedouJutsu/GedouBody/M = new(locate(C.x+1,C.y,C.z))
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyPunch()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyKuchiyoseNoJutsu()
							usr.controlled = M
							usr.client.eye = M
							usr.client.perspective = 255
							M.owner=usr
							M.isGedouRinneTensei=1
							M.name="[usr.name]"
							M.tai=usr.tai*6
							M.nin=usr.nin*6
							M.gen=usr.gen*6
							M.icon = 'rinnegan eyes base3.dmi'
							M.Oicon = 'rinnegan eyes base3.dmi'
							M.overlays += usr.overlays
							M.health = usr.health*6
							M.chakra = usr.chakra*6
							M.Village = usr.Village
							M.level = usr.level*6
							M.client = 1
							M.waterwalk = 1
							usr.overlays += 'rokudou base gedou.dmi'
							usr.underlays += 'rokudou base gedou2.dmi'
						if("Body Four")
							var/mob/GedouJutsu/GedouBody/M = new(locate(C.x+1,C.y,C.z))
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyPunch()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyDeathGodsStrike()
							usr.controlled = M
							usr.client.eye = M
							usr.client.perspective = 255
							M.owner=usr
							M.isGedouRinneTensei=1
							M.name="[usr.name]"
							M.tai=usr.tai*6
							M.nin=usr.nin*6
							M.gen=usr.gen*6
							M.icon = 'rinnegan eyes base4.dmi'
							M.Oicon = 'rinnegan eyes base4.dmi'
							M.overlays += usr.overlays
							M.health = usr.health*6
							M.chakra = usr.chakra*6
							M.Village = usr.Village
							M.level = usr.level*6
							M.client = 1
							M.waterwalk = 1
							usr.overlays += 'rokudou base gedou.dmi'
							usr.underlays += 'rokudou base gedou2.dmi'
						if("Body Five")
							var/mob/GedouJutsu/GedouBody/M = new(locate(C.x+1,C.y,C.z))
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyPunch()
							usr.verbs += new /mob/GedouJutsu/verb/GedouBodyDoubleChakraBarrier()
							usr.controlled = M
							usr.client.eye = M
							M.isGedouRinneTensei=1
							usr.client.perspective = 255
							M.owner=usr
							M.name="[usr.name]"
							M.tai=usr.tai*6
							M.nin=usr.nin*6
							M.gen=usr.gen*6
							M.icon = 'rinnegan eyes base5.dmi'
							M.Oicon = 'rinnegan eyes base5.dmi'
							M.overlays += usr.overlays
							M.health = usr.health*6
							M.chakra = usr.chakra*6
							M.Village = usr.Village
							M.level = usr.level*6
							M.client = 1
							M.waterwalk = 1
							usr.overlays += 'rokudou base gedou.dmi'
							usr.underlays += 'rokudou base gedou2.dmi'
				else if(usr.usinggedourinne)
					usr<<output("<font color = red>You revert Gedou Rinne Tensei!","chat")
					usr.verbs -= new /mob/GedouJutsu/verb/GedouBodyPunch()
					usr.verbs -= new /mob/GedouJutsu/verb/GedouBodyChakraBarrier()
					usr.verbs -= new /mob/GedouJutsu/verb/GedouBodyFormBlade()
					usr.verbs -= new /mob/GedouJutsu/verb/GedouBodyDoubleChakraBarrier()
					usr.verbs -= new /mob/GedouJutsu/verb/GedouBodyDeathGodsStrike()
					usr.verbs -= new /mob/GedouJutsu/verb/GedouBodyKuchiyoseNoJutsu()
					usr.gedoucooldown = 1
					usr.usinggedourinne = 0
					usr.inspecialstate = 0
					usr.cantrest = 1
					usr.health = 1
					usr.chakra = 1
					usr.controlled = null
					usr.client.eye = src
					usr.inspecialstate = 0
					usr.Frozen = 0
					del(C)
					for(var/mob/GedouJutsu/GedouBody/M)
						if(M.owner==usr)
							del(M)
					sleep(400)
					usr.icon = usr.Oicon
					usr.overlays -= 'rokudou base gedou.dmi'
					usr.underlays -= 'rokudou base gedou2.dmi'
					usr.gedoucooldown = 0
					usr.cantrest = 0

mob/Pain
	verb
		DeathGodsStrike(mob/M in oview(11)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Death Gods Strike"
			if(usr.usringdeathgodsstrike)
				usr<<output("You've already used this wait to use it again!","chat")
				return
			if(!usr.usringdeathgodsstrike)
				usr.usringdeathgodsstrike = 1
				M.health = 0
				M.chakra = 0
				M.Death(usr)
				usr.health -= usr.health/2
				usr.chakra -= usr.chakra/2
				usr.Death(usr)
				sleep(700)
				usr.usringdeathgodsstrike = 0

mob
	PainSummonings
		SummoningDog
			human = 1
			NPC = 1
			New()
				..()
				bigicon(list(icon,'pain dog summon.dmi'))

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
mob
	var
		tmp/paindogsummoningsout = 0

mob/Pain
	verb
		KuchiyoseNoJutsu()
			set category = "Doujutsu"
			set name = "Kuchiyose No Jutsu(Dog)"
			if(usr.chakra <= 50000)
				usr<<"Not enough chakra(need 50000)"
				return
			if(!usr.paindogsummoningsout)
				view() <<output( "<font size=1><font face=verdana><b><font color=white>[usr]:<font color=green> Kuchiyose No Jutsu(Dog)!","chat")
				usr.paindogsummoningsout = 1
				var/mob/PainSummonings/SummoningDog/M = new(locate(usr.x+1,usr.y,usr.z))
				usr.controlled = M
				usr.client.eye = M
				usr.client.perspective = 255
				usr.inspecialstate = 1
				M.owner=usr
				M.name="[usr.name]'s Two-Headed Dog"
				M.tai=usr.tai*6
				M.nin=usr.nin*6
				M.gen=usr.gen*6
				M.health = usr.health*6
				M.chakra = usr.chakra*6
				M.Village = usr.Village
				M.level = usr.level*6
				M.waterwalk = 1
			else if(usr.paindogsummoningsout)
				usr.paindogsummoningsout = 0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				for(var/mob/PainSummonings/SummoningDog/M)
					if(M.owner==usr)
						del(M)



