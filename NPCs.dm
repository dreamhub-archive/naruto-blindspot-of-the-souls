mob/Leaf_Village
	name = "Leaf Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Leaf Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Leaf Village entrance or close to it."
				if("No")
					return
mob/Sand_Village
	name = "Sand Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Sand Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Sand Village entrance or close to it."
				if("No")
					return
mob/Rain_Village
	name = "Rain Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Rain Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Rain Village entrance or close to it."
				if("No")
					return
mob/Rock_Village
	name = "Rock Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Rock Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Rock Village entrance or close to it."
				if("No")
					return
mob/Cloud_Village
	name = "Cloud Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Cloud Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Cloud Village entrance or close to it."
				if("No")
					return
mob/Mist_Village
	name = "Mist Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Mist Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Mist Village entrance or close to it."
				if("No")
					return

mob/Sound_Village
	name = "Sound Village"
	icon = 'village person.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Mist Village"
			switch(input("You wana know where you are at?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Your at the Sound Village entrance or close to it."
				if("No")
					return

mob/Akatsuki_NPCs
	name = "Akatsuki"
	icon = 'akatsuki npcs.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Akatsuki ???"
			if(usr.rank=="Akatsuki Member"||usr.rank=="Akatsuki Leader")
				usr<<output("Uchiha, Itachi: Leave now!!","chat")
				return
			else
				usr<<output("Leave now!","chat")
				usr.health=0
				usr.Death(usr)

mob/Banker//the new banker!
	name = "Banker"
	icon = 'Banker.dmi'
	health = 9.99999e+999
	verb
		Deposit()
			set src in oview(3)
			set category = "Bank"
			var/heh = input("You have [usr.Ryo] ryo. How much do you wish to deposit?","Deposit") as num
			if (heh < 0)
				alert("Don't try cheating me!","Bank Keeper")
				return
			if (heh > usr.Ryo)
				alert("You don't have that much Ryo!", "Deposit")
				return

			usr << "You deposit [heh] gold."
			usr.Ryo -= heh
			usr.goldinbank += heh
			return

		Withdraw()
			set src in oview(3)
			set category = "Bank"
			var/heh = input("You have [usr.goldinbank] gold in the bank. How much do you wish to withdraw?","Withdraw") as num
			if (heh < 0)
				alert("You can't withdraw less then 1 ryo!","Bank Keeper")
				return
			if (heh > usr.goldinbank)
				alert("You don't have that much Ryo in the bank!", "Bank Keeper")
				return

			usr << "You withdraw [heh] gold."
			usr.Ryo += heh
			usr.goldinbank -= heh
			return

		CheckBalance()
			set src in oview(3)
			set category = "Bank"
			set name = "Check Balance"
			usr << "You have [usr.goldinbank] ryo in the bank."
mob/Vet
	name = "Vet"
	icon = 'APCs.dmi'
	icon_state="Vet"
	health = 9.99999e+999
	verb
		Heal()
			set src in oview(3)
			set category = "Dog"
			if(usr.Ryo <= 1999)
				usr<<"You need 2000 Ryo to heal your dog!"
			else
				for(var/mob/pet/P in usr.contents)
					if(P.owner==usr&&usr.hasdog)
						usr.Ryo-=2000
						P.health = P.maxhealth
						P.overlays=null
						usr<<"All done"
						return
					else
						usr<<"You don't own a dog OR It needs to be picked up."
						return
		DogRanAway()
			set src in oview(3)
			set category = "Dog"
			for(var/mob/pet/P in world)
				if(P.owner==usr)
					del(P)
			usr.hasdog=0
			usr<<"Go get a new pet."

mob/Anko
	name = "Anko"
	icon = 'anko.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Anko"
			usr<<"Anko (NPC): Must...eat...Pocky!"

mob/Uchiha_Sasuke
	name = "Sasuke"
	icon = 'Uchiha Sasuke.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Uchiha, Sasuke"
			usr<<"Uchiha, Sasuke (NPC): Welcome to the Uchiha House!"

mob
	var/tmp
		NPC = 0
		original
		moving=0
		getingready=0
		bowner
		hairPrefix
		enemy
		statePrefix
		lowner
		sowner
		wowner
mob
	npcs
		KBunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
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
		DBunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bOwner||M == src.original||M.name==src.name)
						return
					else
						if(src.firing)
							return
						var/mob/P = M
						var/Damage = src.tai
						src.firing=1
						if(P.Kaiten)
							return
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
		KKBunshin
			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == lowner||M == src.original||M.name==src.name)
						return
					else
						if(!src.firing)
							src.firing=1
							var/mob/P = M
							var/Damage = src.tai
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
							P.health -= Damage // Takes the players health
							view() << "<font size=1>The [src] attacks [M] for [Damage]!"
							P.Death(src)
						sleep(5)
						src.firing=0
		SBunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == sowner||M == src.original||M.name==src.name)
						return
					else
						if(!src.firing)
							src.firing=1
							var/mob/P = M
							var/Damage = src.tai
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
							P.health -= Damage // Takes the players health
							view() << "<font size=1>The [src] attacks [M] for [Damage]!"
							P.Death(src)
						sleep(5)
						src.firing=0
		KatonHeartDemon
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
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
		DotonHeartDemon
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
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
		FuutonHeartDemon
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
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
		RaitonHeartDemon
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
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
		Bunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)


mob
	twin
		TwinBrother
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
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
	thirdeye
		DaisannoMe
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)



mob
	proc/CheckAction()
		return

proc/Name2Mob(var/mName as text)
	for(var/mob/i in world)
		if("[lowertext(i.name)]" == "[lowertext(mName)]")
			return i

obj
	var/tmp
		price
mob
	Merchant2
		name = "Weapon Sales Person"
		icon = 'APCs.dmi'
		icon_state="Sales Person"
		health = 9.99999e+999
		verb/Buy()
			set src in oview(3)
			switch(input("What would you like to buy today??")in list("Shuriken - 50","Kunai - 100","Senbon - 40","Exploding Tag - 1000","Nothing"))
				if("Shuriken - 50")
					var/give = input("How many Shuriken do you wish to buy?")as num
					if(give >= 1000000)
						for(var/obj/Shuriken/A in usr.contents)
							del(A)
						usr<<"You cannot purchase more than 1000000 Shuriken at a time"
						return
					if(usr.Ryo >= give*50&&give>0)
						usr.Ryo -= give*50
						var/counter=0
						for(var/obj/Shuriken/O in usr.contents)
							counter+=1
						if(counter<=0)
							var/obj/Shuriken/B = new/obj/Shuriken
							B.loc = usr
							B.ammount+=give
							B.name= "[B.name] ([B.ammount])"
						else
							for(var/obj/Shuriken/O in usr.contents)
								O.ammount+=give
								O.name= "[O.name] ([O.ammount])"
					else
						usr<<"Not enough money!"
				if("Senbon - 40")
					var/give = input("How many Senbon do you wish to buy?")as num
					if(give >= 1000000)
						for(var/obj/Senbon/A in usr.contents)
							del(A)
						usr<<"You cannot purchase more than 1000000 Senbon at a time"
						return
					if(usr.Ryo >= give*40&&give>0)
						usr.Ryo -= give*40
						var/counter=0
						for(var/obj/Senbon/O in usr.contents)
							counter+=1
						if(counter<=0)
							var/obj/Senbon/B = new/obj/Senbon
							B.loc = usr
							B.ammount+=give
							B.name= "[B.name] ([B.ammount])"
						else
							for(var/obj/Senbon/O in usr.contents)
								O.ammount+=give
								O.name= "[O.name] ([O.ammount])"
					else
						usr<<"Not enough money!"
				if("Kunai - 100")
					var/give = input("How many Kunai do you wish to buy?")as num
					if(give >= 1000000)
						for(var/obj/kunai/A in usr.contents)
							del(A)
						usr<<"You cannot purchase more than 10000000 Kunai at a time"
						return
					if(usr.Ryo >= give*100&&give>0)
						usr.Ryo -= give*100
						var/counter=0
						for(var/obj/kunai/O in usr.contents)
							counter+=1
						if(counter<=0)
							var/obj/kunai/B = new/obj/kunai
							B.loc = usr
							B.ammount+=give
							B.name= "[B.name] ([B.ammount])"
						else
							for(var/obj/kunai/O in usr.contents)
								O.ammount+=give
								O.name= "[O.name] ([O.ammount])"
					else
						usr<<"Not enough money!"
				if("Exploding Tag - 1000")
					var/give = input("How many Exploding Tags do you wish to buy?")as num
					if(give >= 1000000)
						for(var/obj/Shuriken/A in usr.contents)
							del(A)
						usr<<"You cannot purchase more than 1000000 Exploding tags at a time"
						return
					if(usr.Ryo >= give*1000&&give>0)
						usr.Ryo -= give*1000
						var/counter=0
						for(var/obj/ExplodingTag/O in usr.contents)
							counter+=1
						if(counter<=0)
							var/obj/ExplodingTag/B = new/obj/ExplodingTag
							B.loc = usr
							B.ammount+=give
							B.name= "[B.name] ([B.ammount])"
						else
							for(var/obj/ExplodingTag/O in usr.contents)
								O.ammount+=give
								O.name= "[O.name] ([O.ammount])"
					else
						usr<<"Not enough money!"
				if("Nothing")
					return

mob
	MissingNinja5
		name = "Missing Ninja Person"
		icon = 'APCs.dmi'
		icon_state="Bounty Man"
		health = 9.99999e+999
		verb/Talk()
			set src in oview(3)
			switch(input("You want to become a missing ninja??")in list("Make me a missing ninja","Cancel"))
				if("Make me a missing ninja")
					usr.Village="None"
					usr.rank="Missing Rank-E"
					for(var/obj/AKAH/H in usr.contents)
						del(H)
					for(var/obj/AKAS/S in usr.contents)
						del(S)
					for(var/obj/SpawnFourS/Y in usr.contents)
						del(Y)
					for(var/obj/SoundS/Q in usr.contents)
						del(Q)
					usr.akatsukileader=0
					usr.akatsukimember=0
					usr.leafS=0
					usr.missingninjaS=1
					usr.rainS=0
					usr.BountyNinja=1
					usr.mistS=0
					usr.sandS=0
					usr.soundS=0
					usr.earthS=0
					usr.rainS=0
					usr.grassS=0
					usr.akatsukiS=0
					usr.spawnfourS=0
					usr.soundorgS=0
					usr.waterfallS=0
					usr.lightningS=0
				if("Cancel")
					return

mob
	Merchant
		name = "Sales person"
		icon = 'APCs.dmi'
		icon_state= "Sales Person"
		health = 9.99999e+999
		verb/Buy()
			set src in oview(3)
			switch(input("What would you like to buy today??")in list("Flower Cloak","","","","Chakra Card - 9000","Gas Mask - 4000","Weights - 7000","Shino Coat - 1000","Pants - 600","Shirt - 1000","Shoes - 150","Shades - 390","Gloves - 100","Ninja Mask - 300","Weak Sword - 60000000","Nothing"))
				if("Weights - 7000")
					if(usr.Ryo >= 7000)
						usr.Ryo -= 7000
						var/obj/Weights/B = new/obj/Weights
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Gas Mask - 4000")
					if(usr.Ryo >= 4000)
						usr.Ryo -= 4000
						var/obj/GasMask/B = new/obj/GasMask
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Weak Sword - 60000000")
					if(usr.Ryo >= 60000000)
						usr.Ryo -= 60000000
						var/obj/WeakSword/B = new/obj/WeakSword
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Chakra Card - 9000")
					if(usr.Ryo >= 9000&&!usr.boughtchakracard)
						usr.Ryo -= 9000
						usr.boughtchakracard = 1
						var/obj/ChakraCard/B = new/obj/ChakraCard
						B.loc = usr
					else
						usr<<"Not enough money(Or you already bought one)!"
				if("Pants - 600")
					if(usr.Ryo >= 600)
						usr.Ryo -= 600
						var/obj/Pants/B = new/obj/Pants
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shirt - 1000")
					if(usr.Ryo >= 1000)
						usr.Ryo -= 1000
						var/obj/Shirt/B = new/obj/Shirt
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shades - 390")
					if(usr.Ryo >= 390)
						usr.Ryo -= 390
						var/obj/Shades/B = new/obj/Shades
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shino Coat - 1000")
					if(usr.Ryo >= 1000)
						usr.Ryo -= 1000
						var/obj/ShinoS/B = new/obj/ShinoS
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shoes - 150")
					if(usr.Ryo >= 150)
						usr.Ryo -= 150
						var/obj/Shoes/B = new/obj/Shoes
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Gloves - 100")
					if(usr.Ryo >= 100)
						usr.Ryo -= 100
						var/obj/Gloves/B = new/obj/Gloves
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Ninja Mask - 300")
					if(usr.Ryo >= 100)
						usr.Ryo -= 100
						var/obj/Ninjamask/B = new/obj/Ninjamask
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Nothing")
					return

mob/Nagato
	name = "Pain"
	icon = 'Nagato.dmi'
	icon_state = "m"
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Pain"
			switch(input("Pain: What *cough* do you want with me *cough*?",text) in list ("Who are you?","Nothing"))
				if("Who are you?")
					usr<<"Pain: I'm the true surviver of the Rokudou clan *cough*."
				if("Nothing")
					return

mob/Akatsuki_Itachi
	name = "Itachi"
	icon = 'npcs.dmi'
	icon_state = "Itachi"
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Itachi"
			switch(input("Itachi: Which stealing jutsu do you wish to learn?",text) in list ("Kyuubi","Shichibi","Hachibi","Gobi","Rokubi","Shukkaku","Sanbi","Nibi","Yonbi","Nevermind"))
				if("Kyuubi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinKyuubi()
						usr<<output("Itachi: I've taught you how to steal the kyuubi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
						return
				if("Shichibi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinShichibi()
						usr<<output("Itachi: I've taught you how to steal the Shichibi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Hachibi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinHachibi()
						usr<<output("Itachi: I've taught you how to steal the Hachibi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Gobi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinGobi()
						usr<<output("Itachi: I've taught you how to steal the Gobi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Rokubi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinRokubi()
						usr<<output("Itachi: I've taught you how to steal the Rokubi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Shukkaku")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinShukkaku()
						usr<<output("Itachi: I've taught you how to steal the Shukkaku!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Sanbi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinSanbi()
						usr<<output("Itachi: I've taught you how to steal the Sanbi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Nibi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinNibi()
						usr<<output("Itachi: I've taught you how to steal the Nibi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Yonbi")
					if(usr.Village=="Akatsuki"&&!usr.learneddemonsteal&&usr.level >=3200)
						usr.learneddemonsteal = 1
						usr.verbs += new /mob/Akatsuki/verb/GenryuKyuFujinYonbi()
						usr<<output("Itachi: I've taught you how to steal the Yonbi!.","chat")
					else
						usr<<output("Itachi: You either already learned one or your not in akatsuki or you need level requirments.......","chat")
				if("Nevermind")
					return

mob/Nara_Shikimaru
	name = "Shikimaru"
	icon = 'shikimaru.dmi'
	health = 9.99999e+999
	verb
		Talk()
			set src in oview(3)
			set category = "Shikimaru"
			usr<<"Shikimaru: This is Nara land be gone!"

mob/akatsuki_enemys//..attack
	density=1
	proc/move()
		for(var/mob/M in oview())
			if(get_step_away(src,M,5))
				if(!M.client)

				else
					walk_to(src,M,1,3)
			else
				continue
		spawn(20) src.move()

	proc/attackplayer()
		for(var/mob/M in oview(1))
			if(get_step_away(src,M,3))
				if(!M.client)
					continue
				else
					if(src.name=="Konan (NPC)")
						if(prob(45))
							if(src.chakra >= 5000)
								view(2)<<"[src.name]: Paper Wings!"
								src.overlays += 'paper wings.dmi'
								src.overlays += /obj/paperwing1
								src.overlays += /obj/paperwing2
								src.nin = src.nin*2
								src.chakra -= 5000
								sleep(300)
								src.nin = src.Mnin
								src.overlays -= 'paper wings.dmi'
								src.overlays -= /obj/paperwing1
								src.overlays -= /obj/paperwing2
						if(prob(60))
							view()<<"<font color = red>[src.name]: Paper Shrowd!"
							src.overlays += 'paper shrowd.dmi'
							src.Parmor = 1
							INPAPERARMOR
							if(src.Parmor)
								if(src.armorhitrate >= 18)
									view()<<"[usr]'s paper vanishes"
									src.armorhitrate=0
									src.overlays -= 'paper shrowd.dmi'
									src.Parmor = 0
								else
									sleep(10)
									goto INPAPERARMOR
						if(prob(55))
							view()<<output("[src.name] Paper Feathers!!!","chat")
							var/obj/Paperfeather/K = new /obj/Paperfeather
							K.loc = usr.loc
							K.nin=usr.nin
							src.Chakragain()
							K.dir = usr.dir
							K.name="[usr]"
							K.Gowner=usr
							walk(K,src.dir)
							sleep(50)
							del(K)
					if(src.name=="Hidan (NPC)")
						if(prob(50))
							if(!src.immortal&&!src.immortalcooldown)
								view()<<"<font color = red>[src.name]: I drew a Jashin Symbol on the ground from my own blood!"
								src.icon = 'hidan immortal.dmi'
								src.immortal = 1
								src.immortalcooldown = 1
								src.inspecialstate = 1
								src.Frozen = 1
								var/obj/Religion/jashinsymbol1/A=new(usr.loc)
								var/obj/Religion/jashinsymbol2/B=new(usr.loc)
								A.owner=usr
								B.owner=usr
								sleep(450)
								del(A)
								del(B)
								src.Frozen = 0
								src.icon = 'hidan.dmi'
								src.immortal = 0
								src.inspecialstate = 0
								sleep(600)
								src.immortalcooldown = 0
						if(prob(65))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#8b0000>Dodge</FONT> <FONT COLOR=#980000>this</FONT> <FONT COLOR=#a50000>Scy</FONT><FONT COLOR=#b20000>th</FONT><FONT COLOR=#bf0000>e</FONT> <FONT COLOR=#cc0000>He</FONT><FONT COLOR=#d90000></FONT><FONT COLOR=#e60000>ra</FONT><FONT COLOR=#f30000>l</FONT><FONT COLOR=#dc143c>!</FONT>","chat")
							var/obj/scytheheral/K = new /obj/scytheheral
							usr.target=M
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Gowner=usr
							usr.Chakragain()
							K.Move_Delay=2
							walk_towards(K,M)
							sleep(1)
							usr.move = 1
							sleep(10)
							usr.firing = 0
							sleep(21)
							del(K)
					if(src.name=="Sasori (NPC)")
						if(prob(40))
							if(!src.Sarmor)
								view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#0000ff>G</FONT><FONT COLOR=#3a48f7>y</FONT><FONT COLOR=#7491ef>ro</FONT><FONT COLOR=#add8e6> </FONT><FONT COLOR=#83c3cd>S</FONT><FONT COLOR=#57adb4>hield</FONT><FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
								src.Frozen=1
								src.firing = 1
								src.overlays += 'gyro shield.dmi'
								src.Sarmor = 1
								INGYROSHIELD
								if(src.Sarmor)
									if(src.armorhitrate >= 13)
										view()<<"[src.name]'s gyro shield is destroyed"
										src.overlays -= 'gyro shield.dmi'
										flick('gyro shield shatter.dmi',usr)
										src.Frozen=0
										src.firing = 0
										src.armorhitrate = 0
										src.overlays -= 'gyro shield.dmi'
										src.Sarmor = 0
									else
										sleep(10)
										goto INGYROSHIELD
							else if(src.Sarmor)
								src.Frozen=0
								src.firing = 0
								src.armorhitrate = 0
								src.overlays -= 'gyro shield.dmi'
								src.Sarmor = 0
						if(prob(65))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Ultimate Puppet Arms: Strike</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/PuppetArms/K = new /obj/PuppetArms
							var/obj/PuppetArms/E = new /obj/PuppetArms
							var/obj/PuppetArms/R = new /obj/PuppetArms
							var/obj/PuppetArms/U = new /obj/PuppetArms
							var/obj/PuppetArms/Y = new /obj/PuppetArms
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="Puppet Arms"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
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
							sleep(81)
							del(K)
							del(E)
							del(R)
							del(U)
							del(Y)
					if(src.name=="Kisame (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Bakusui Shoha</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/BakusuiShoha/K = new /obj/BakusuiShoha
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src.name]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(31)
							del(K)
						if(prob(45))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Suikodan no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/SuikodannoJutsu/K = new /obj/SuikodannoJutsu
							usr.Chakragain()
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src.name]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(31)
							del(K)
					if(src.name=="Tobi (NPC)")
						if(prob(45))
							view()<<output("<font size=1><font face=verdana><b><font color=white>Madara:<FONT COLOR=#ff4500> Look into my eyes</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							M<<"You try not to but you can't resist and you look into Madara's eyes!"
							sleep(15)
							view()<<output("[M]: AHHHH!!!!!!!!!!!!!!!!!","chat")
							sleep(10)
							M.health -= src.nin*4
							M.Death(src)
							return
						if(prob(65))
							if(M.immortal&&!src.inamause)
								src.inamause = 1
								view()<<"<font color = red>[src]: Amateratsu Shining Heaven!"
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
								A.Gowner=src
								B.Gowner=src
								C.Gowner=src
								D.Gowner=src
								E.Gowner=src
								F.Gowner=src
								G.Gowner=src
								H.Gowner=src
								I.Gowner=src
								src.blindnessing += 1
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
								src.inamause = 0
							if(M.Parmor&&!src.inamause)
								src.inamause = 1
								M.armorhitrate += 7
								view()<<"<font color = red>[src]: Amateratsu Shining Heaven!"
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
								A.Gowner=src
								B.Gowner=src
								C.Gowner=src
								D.Gowner=src
								E.Gowner=src
								F.Gowner=src
								G.Gowner=src
								H.Gowner=src
								I.Gowner=src
								src.blindnessing += 1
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
								src.inamause = 0
							if(M.Sarmor&&!src.inamause)
								src.inamause = 1
								M.armorhitrate += 7
								view()<<"<font color = red>[src]: Amateratsu Shining Heaven!"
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
								A.Gowner=src
								B.Gowner=src
								C.Gowner=src
								D.Gowner=src
								E.Gowner=src
								F.Gowner=src
								G.Gowner=src
								H.Gowner=src
								I.Gowner=src
								src.blindnessing += 1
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
								src.inamause = 0
							if(!src.firing&&!src.inamause)
								src.inamause = 1
								view()<<"<font color = red>[src]: Amateratsu Shining Heaven!"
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
								A.Gowner=src
								B.Gowner=src
								C.Gowner=src
								D.Gowner=src
								E.Gowner=src
								F.Gowner=src
								G.Gowner=src
								H.Gowner=src
								I.Gowner=src
								M.health -= src.nin*6
								M.Death(src)
								src.blindnessing += 1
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
								src.inamause = 0
						if(prob(15))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Suikodan no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/SuikodannoJutsu/K = new /obj/SuikodannoJutsu
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src.name]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(31)
							del(K)
						else
							src.Attack()
					else
						src.Attack()

					src.Attack(M)
			else
				return..()
		spawn(15) src.attackplayer()

	New()
		src.attackplayer()
		src.move()
//FINISH ADDING JUTSUS FOR THE AKATSUKI NPCs AND ADD MORE AKATSUKI NPCs
	Konan
		name= "Konan (NPC)"
		icon = 'konan.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000000000000000
		health = 18000000000000000000
		Mchakra=18000000000000000000
		chakra = 18000000000000000000
		tai = 1000000000000000000
		nin = 7000000000000000000
		gen = 4000000000000000000
		Mtai = 1000000000000000000
		Mnin = 7000000000000000000
		Mgen = 4000000000000000000
		Village="Akatsuki"
		waterwalk = 1
		NPC=1
	Hidan
		name= "Hidan (NPC)"
		icon = 'hidan.dmi'
		Jyuken = 0
		Tekken = 0
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000000000000000
		health = 18000000000000000000
		Mchakra=18000000000000000000
		chakra = 18000000000000000000
		tai = 1000000000000000000
		nin = 7000000000000000000
		gen = 4000000000000000000
		Mtai = 1000000000000000000
		Mnin = 7000000000000000000
		Mgen = 4000000000000000000
		Village="Akatsuki"
		wearingscythe = 1
		waterwalk = 1
		NPC=1
	Sasori
		name= "Sasori (NPC)"
		icon = 'sasori.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000000000000000
		health = 18000000000000000000
		Mchakra=18000000000000000000
		chakra = 18000000000000000000
		tai = 1000000000000000000
		nin = 7000000000000000000
		gen = 4000000000000000000
		Mtai = 1000000000000000000
		Mnin = 7000000000000000000
		Mgen = 4000000000000000000
		Village="Akatsuki"
		waterwalk = 1
		NPC=1
	Kisame
		name= "Kisame (NPC)"
		icon = 'kisame.dmi'
		Jyuken = 0
		Tekken = 0
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000000000000000
		health = 18000000000000000000
		Mchakra=18000000000000000000
		chakra = 18000000000000000000
		tai = 1000000000000000000
		nin = 7000000000000000000
		gen = 4000000000000000000
		Mtai = 1000000000000000000
		Mnin = 7000000000000000000
		Mgen = 4000000000000000000
		Village="Akatsuki"
		swordskill = 1000000000000
		waterwalk = 1
		NPC=1
	Tobi
		name= "Tobi (NPC)"
		icon = 'tobi.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000000000000
		health = 1800000000000000000000
		Mchakra=1800000000000000000000
		chakra = 1800000000000000000000
		tai = 100000000000000000000
		nin = 700000000000000000000
		gen = 400000000000000000000
		Mtai = 100000000000000000000
		Mnin = 700000000000000000000
		Mgen = 400000000000000000000
		Village="Akatsuki"
		waterwalk = 1
		NPC=1

mob/sound_organization_enemys//..attack
	density=1
	proc/move()
		for(var/mob/M in oview())
			if(get_step_away(src,M,5))
				if(!M.client)

				else
					walk_to(src,M,1,3)
			else
				continue
		spawn(20) src.move()

	proc/attackplayer()
		for(var/mob/M in oview(1))
			if(get_step_away(src,M,3))
				if(!M.client)
					continue
				else
					if(src.name=="Tayuya (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>AHHHHHHHHHHH!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'tayuya cs2.dmi'
							src.health += 1000000000000000000
							src.chakra += 1000000000000000000
							src.gen += 10000000000
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>No my power!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'tayuya.dmi'
							src.health = src.maxhealth
							src.chakra = src.Mchakra
							src.gen = src.Mgen
						if(prob(35))
							if(M.immortal)
								src.overlays += 'SoundWave.dmi'
								var/obj/SoundWave1/A = new /obj/SoundWave1/
								var/obj/SoundWave2/B = new /obj/SoundWave2/
								var/obj/SoundWave3/C = new /obj/SoundWave3/
								var/obj/SoundWave4/D = new /obj/SoundWave4/
								var/obj/SoundWave6/F = new /obj/SoundWave6/
								var/obj/SoundWave7/G = new /obj/SoundWave7/
								var/obj/SoundWave8/H = new /obj/SoundWave8/
								var/obj/SoundWave9/I = new /obj/SoundWave9/
								A.loc = locate(src.x-1, src.y-1, src.z)
								B.loc = locate(src.x, src.y-1, src.z)
								C.loc = locate(src.x+1, src.y-1, src.z)
								D.loc = locate(src.x-1, src.y, src.z)
								F.loc = locate(src.x+1, src.y, src.z)
								G.loc = locate(src.x-1, src.y+1, src.z)
								H.loc = locate(src.x, src.y+1, src.z)
								I.loc = locate(src.x+1, src.y+1, src.z)
								view()<<output("[src]: Mateki - Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
								M.Frozen=1
								M.firing=1
								src.firing = 1
								M.froze = 1
								sleep(8)
								src.overlays -= 'SoundWave.dmi'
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
								src.firing = 0
								M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
								sleep(20)
								M.firing=0
							if(!src.firing)
								src.overlays += 'SoundWave.dmi'
								var/obj/SoundWave1/A = new /obj/SoundWave1/
								var/obj/SoundWave2/B = new /obj/SoundWave2/
								var/obj/SoundWave3/C = new /obj/SoundWave3/
								var/obj/SoundWave4/D = new /obj/SoundWave4/
								var/obj/SoundWave6/F = new /obj/SoundWave6/
								var/obj/SoundWave7/G = new /obj/SoundWave7/
								var/obj/SoundWave8/H = new /obj/SoundWave8/
								var/obj/SoundWave9/I = new /obj/SoundWave9/
								A.loc = locate(src.x-1, src.y-1, src.z)
								B.loc = locate(src.x, src.y-1, src.z)
								C.loc = locate(src.x+1, src.y-1, src.z)
								D.loc = locate(src.x-1, src.y, src.z)
								F.loc = locate(src.x+1, src.y, src.z)
								G.loc = locate(src.x-1, src.y+1, src.z)
								H.loc = locate(src.x, src.y+1, src.z)
								I.loc = locate(src.x+1, src.y+1, src.z)
								view()<<output("[src]: Mateki - Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal!!!!!","chat")
								M.Frozen=1
								M.firing=1
								src.firing = 1
								M.froze = 1
								sleep(8)
								src.overlays -= 'SoundWave.dmi'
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
								src.firing = 0
								M.overlays -= 'Mugen Onsa Soul Swipe.dmi'
								sleep(20)
								var/damage = round(src.gen*14)
								M.health -= damage
								view(src)<<output("[M] has recieved [damage] damage from Mateki - Mugen Onsa - Demon Flute - Illusion Tune Soul Steal","chat")
								M.firing=0
								if(M.health <=0)
									M.Death(src)
							if(prob(65))
								if(M.immortal)
									src.overlays += 'SoundWave.dmi'
									var/obj/SoundWave1/A = new /obj/SoundWave1/
									var/obj/SoundWave2/B = new /obj/SoundWave2/
									var/obj/SoundWave3/C = new /obj/SoundWave3/
									var/obj/SoundWave4/D = new /obj/SoundWave4/
									var/obj/SoundWave6/F = new /obj/SoundWave6/
									var/obj/SoundWave7/G = new /obj/SoundWave7/
									var/obj/SoundWave8/H = new /obj/SoundWave8/
									var/obj/SoundWave9/I = new /obj/SoundWave9/
									A.loc = locate(src.x-1, src.y-1, src.z)
									B.loc = locate(src.x, src.y-1, src.z)
									C.loc = locate(src.x+1, src.y-1, src.z)
									D.loc = locate(src.x-1, src.y, src.z)
									F.loc = locate(src.x+1, src.y, src.z)
									G.loc = locate(src.x-1, src.y+1, src.z)
									H.loc = locate(src.x, src.y+1, src.z)
									I.loc = locate(src.x+1, src.y+1, src.z)
									view()<<output("[src]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
									M.Frozen=1
									M.firing=1
									src.firing = 1
									M.froze = 1
									M.xco = M.x
									M.yco = M.y
									M.zco = M.z
									sleep(8)
									src.overlays -= 'SoundWave.dmi'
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
									src.firing = 0
									M.firing=0
									M.overlays -= 'tayuya_gen_jutsu.dmi'
									sleep(20)
									M.firing=0
									return
								if(!firing)
									src.overlays += 'SoundWave.dmi'
									var/obj/SoundWave1/A = new /obj/SoundWave1/
									var/obj/SoundWave2/B = new /obj/SoundWave2/
									var/obj/SoundWave3/C = new /obj/SoundWave3/
									var/obj/SoundWave4/D = new /obj/SoundWave4/
									var/obj/SoundWave6/F = new /obj/SoundWave6/
									var/obj/SoundWave7/G = new /obj/SoundWave7/
									var/obj/SoundWave8/H = new /obj/SoundWave8/
									var/obj/SoundWave9/I = new /obj/SoundWave9/
									A.loc = locate(src.x-1, src.y-1, src.z)
									B.loc = locate(src.x, src.y-1, src.z)
									C.loc = locate(src.x+1, src.y-1, src.z)
									D.loc = locate(src.x-1, src.y, src.z)
									F.loc = locate(src.x+1, src.y, src.z)
									G.loc = locate(src.x-1, src.y+1, src.z)
									H.loc = locate(src.x, src.y+1, src.z)
									I.loc = locate(src.x+1, src.y+1, src.z)
									view()<<output("[src]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
									M.Frozen=1
									M.firing=1
									src.firing = 1
									M.froze = 1
									M.xco = M.x
									M.yco = M.y
									M.zco = M.z
									sleep(8)
									src.overlays -= 'SoundWave.dmi'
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
									src.firing = 0
									M.firing=0
									M.overlays -= 'tayuya_gen_jutsu.dmi'
									sleep(20)
									var/damage = round(src.gen*4)
									M.health -= damage
									view(src)<<output("[M] has recieved [damage] damage from Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains","chat")
									M.firing=0
									if(M.health <=0)
										M.Death(src)
					if(src.name=="Jiroubou (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>AHHHHHHHHHHH!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'jiroubou cs2.dmi'
							src.health += 1000000000000000000
							src.chakra += 1000000000000000000
							src.tai += 10000000000
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>No my power!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'jiroubou.dmi'
							src.health = src.maxhealth
							src.chakra = src.Mchakra
							src.tai = src.Mtai
						if(prob(45))
							src.firing=1
							var/damage = round(src.tai*20)
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#90ee90>HouShou</FONT><FONT COLOR=#9ae69a> </FONT><FONT COLOR=#b2b2b2>Demolishing Palm</FONT><FONT COLOR=#696969>!</FONT>","chat")
							src.health -= src.health/3
							if(M)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								sleep(5)
								step(M,NORTH)
								M.health -= damage
							view()<<output("[usr] does [damage] to [M] with HouShou Demolishing Palm!","chat")
							M.Death(src)
							src.firing=0
						if(prob(35))
							src.firing=1
							var/damage = round(src.tai*5)
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#90ee90>ShouGekiShou</FONT><FONT COLOR=#9ae69a> </FONT><FONT COLOR=#b2b2b2>Rising Palm Attack</FONT><FONT COLOR=#696969>!</FONT>","chat")
							src.health -= src.health/3
							if(M)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								sleep(5)
								step(M,SOUTH)
								M.health -= damage
							view()<<output("[src] does [damage] to [M] with ShouGekiShou Rising Palm Attack!","chat")
							M.Death(src)
							src.firing=0
					if(src.name=="Kidomaru (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>AHHHHHHHHHHH!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'kidomaru cs2.dmi'
							src.health += 1000000000000000000
							src.chakra += 1000000000000000000
							src.nin += 10000000000
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>No my power!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'kidomaru.dmi'
							src.health = src.maxhealth
							src.chakra = src.Mchakra
							src.nin = src.Mnin
						if(prob(47))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Eat web!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/KumoNento/K = new /obj/KumoNento
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(10)
							src.firing  = 0
							sleep(21)
							del(K)
						if(prob(35))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Die Die Die!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/KumoNenkin2/K = new /obj/KumoNenkin2
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(10)
							src.firing  = 0
							sleep(21)
							del(K)
					if(src.name=="Sakon (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>AHHHHHHHHHHH!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'sakon cs2.dmi'
							src.health += 1000000000000000000
							src.chakra += 1000000000000000000
							src.nin += 10000000000
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>No my power!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'sakon.dmi'
							src.health = src.maxhealth
							src.chakra = src.Mchakra
							src.nin = src.Mnin
						if(prob(35))
							if(M.immortal)
								src.firing=0
								src.health -= src.health/7
								var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
								view()<<output("<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
								M.Death(src)
								sleep(5)
								K.loc = M.loc
								step(M,SOUTH)
								sleep(5)
								K.loc = M.loc
								step(M,NORTH)
								sleep(5)
								K.loc = M.loc
								step(M,WEST)
								sleep(5)
								K.loc = M.loc
								step(M,EAST)
								del(K)
								src.firing=0
							if(!src.firing)
								src.firing=0
								src.health -= src.health/7
								var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
								view()<<output("<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
								var/damage = round(usr.tai*14)
								M.health -= damage
								view()<<output("[src] does [damage] to [M] with Multi Fist Barrage!","chat")
								if(M.health <= 0)
									M.Death(src)
									return
								M.Death(src)
								sleep(5)
								K.loc = M.loc
								step(M,SOUTH)
								sleep(5)
								K.loc = M.loc
								step(M,NORTH)
								sleep(5)
								K.loc = M.loc
								step(M,WEST)
								sleep(5)
								K.loc = M.loc
								step(M,EAST)
								del(K)
								if(M)
									M.health -= damage
									view()<<output("[src] does [damage] to [M] with Multi Fist Barrage!","chat")
									M.Death(src)
								src.Move_Delay = 5
								src.firing=0
					if(src.name=="Ukon (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>AHHHHHHHHHHH!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'ukon cs2.dmi'
							src.health += 1000000000000000000
							src.chakra += 1000000000000000000
							src.nin += 10000000000
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>No my power!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							src.icon = 'ukon.dmi'
							src.health = src.maxhealth
							src.chakra = src.Mchakra
							src.nin = src.Mnin
						if(prob(35))
							if(M.immortal)
								src.firing=0
								src.health -= src.health/7
								var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
								view()<<output("<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
								M.Death(src)
								sleep(5)
								K.loc = M.loc
								step(M,SOUTH)
								sleep(5)
								K.loc = M.loc
								step(M,NORTH)
								sleep(5)
								K.loc = M.loc
								step(M,WEST)
								sleep(5)
								K.loc = M.loc
								step(M,EAST)
								del(K)
								src.firing=0
							if(!src.firing)
								src.firing=0
								src.health -= src.health/7
								var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
								view()<<output("<font size=1><font face=verdana><b><font color=white>[src]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
								var/damage = round(usr.tai*14)
								M.health -= damage
								view()<<output("[src] does [damage] to [M] with Multi Fist Barrage!","chat")
								if(M.health <= 0)
									M.Death(src)
									return
								M.Death(src)
								sleep(5)
								K.loc = M.loc
								step(M,SOUTH)
								sleep(5)
								K.loc = M.loc
								step(M,NORTH)
								sleep(5)
								K.loc = M.loc
								step(M,WEST)
								sleep(5)
								K.loc = M.loc
								step(M,EAST)
								del(K)
								if(M)
									M.health -= damage
									view()<<output("[src] does [damage] to [M] with Multi Fist Barrage!","chat")
									M.Death(src)
								src.Move_Delay = 5
								src.firing=0
					if(src.name=="Curse Seal Sasuke (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Die Lighting Strike!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							M.health -= src.nin*3
						if(prob(65))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Chidori!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							M.health -= src.nin*6
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Dark Chidori!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							M.health -= src.nin*14
					if(src.name=="Kimmimaro (NPC)")
						if(prob(55))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Die!</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							M.health -= src.tai*3
						if(prob(25))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>*cough* no i'm not finished yet DIE!</FONT>","chat")
							src.health -= src.health/2
						if(prob(2))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> *coughs up blood and dies*</FONT>","chat")
							del(src)
						if(prob(45))
							view()<<output("[src]: Sawarabi No Mai!","chat")
							var/obj/Sawarabi/F = new /obj/Sawarabi/
							var/obj/Sawarabi2/G = new /obj/Sawarabi2/
							var/obj/Sawarabi3/H = new /obj/Sawarabi3/
							var/obj/Sawarabi4/I = new /obj/Sawarabi4/
							var/obj/Sawarabi5/J = new /obj/Sawarabi5/
							var/obj/Sawarabi6/L = new /obj/Sawarabi6/
							var/obj/Sawarabi7/A = new /obj/Sawarabi7/
							var/obj/Sawarabi8/B = new /obj/Sawarabi8/
							var/obj/Sawarabi/M2 = new /obj/Sawarabi/
							var/obj/Sawarabi2/N = new /obj/Sawarabi2/
							var/obj/Sawarabi3/O = new /obj/Sawarabi3/
							var/obj/Sawarabi4/P = new /obj/Sawarabi4/
							var/obj/Sawarabi5/D = new /obj/Sawarabi5/
							var/obj/Sawarabi6/E = new /obj/Sawarabi6/
							var/obj/Sawarabi7/C = new /obj/Sawarabi7/
							var/obj/Sawarabi8/K = new /obj/Sawarabi8/
							var/obj/Sawarabi/Q = new /obj/Sawarabi/
							var/obj/Sawarabi2/R = new /obj/Sawarabi2/
							var/obj/Sawarabi3/S = new /obj/Sawarabi3/
							var/obj/Sawarabi4/T = new /obj/Sawarabi4/
							var/obj/Sawarabi5/W = new /obj/Sawarabi5/
							var/obj/Sawarabi6/X = new /obj/Sawarabi6/
							var/obj/Sawarabi7/Y = new /obj/Sawarabi7/
							var/obj/Sawarabi8/Z = new /obj/Sawarabi8/
							var/obj/Sawarabi/AB = new /obj/Sawarabi/
							var/obj/Sawarabi2/AC = new /obj/Sawarabi2/
							var/obj/Sawarabi3/AD = new /obj/Sawarabi3/
							var/obj/Sawarabi4/AE = new /obj/Sawarabi4/
							var/obj/Sawarabi5/AF = new /obj/Sawarabi5/
							var/obj/Sawarabi6/AG = new /obj/Sawarabi6/
							var/obj/Sawarabi7/AH = new /obj/Sawarabi7/
							var/obj/Sawarabi8/AI = new /obj/Sawarabi8/
							var/obj/Sawarabi/AJ = new /obj/Sawarabi/
							var/obj/Sawarabi2/AK = new /obj/Sawarabi2/
							var/obj/Sawarabi3/AL = new /obj/Sawarabi3/
							var/obj/Sawarabi4/AM = new /obj/Sawarabi4/
							var/obj/Sawarabi5/AN = new /obj/Sawarabi5/
							var/obj/Sawarabi6/AO = new /obj/Sawarabi6/
							var/obj/Sawarabi7/AP = new /obj/Sawarabi7/
							var/obj/Sawarabi8/AQ = new /obj/Sawarabi8/
							var/obj/Sawarabi/AR = new /obj/Sawarabi/
							var/obj/Sawarabi2/AS = new /obj/Sawarabi2/
							var/obj/Sawarabi3/AT = new /obj/Sawarabi3/
							var/obj/Sawarabi4/AU = new /obj/Sawarabi4/
							var/obj/Sawarabi5/AV = new /obj/Sawarabi5/
							var/obj/Sawarabi6/AW = new /obj/Sawarabi6/
							var/obj/Sawarabi7/AX= new /obj/Sawarabi7/
							var/obj/Sawarabi8/AY = new /obj/Sawarabi8/
							var/obj/Sawarabi/AZ = new /obj/Sawarabi/
							src.chakra -= 10000
							A.owner=src
							B.owner=src
							C.owner=src
							D.owner=src
							E.owner=src
							F.owner=src
							G.owner=src
							H.owner=src
							I.owner=src
							J.owner=src
							K.owner=src
							L.owner=src
							M2.owner=src
							N.owner=src
							O.owner=src
							P.owner=src
							Q.owner=src
							R.owner=src
							S.owner=src
							T.owner=src
							W.owner=src
							X.owner=src
							Y.owner=src
							Z.owner=src
							AB.owner=src
							AC.owner=src
							AD.owner=src
							AE.owner=src
							AF.owner=src
							AG.owner=src
							AH.owner=src
							AI.owner=src
							AJ.owner=src
							AK.owner=src
							AL.owner=src
							AM.owner=src
							AN.owner=src
							AO.owner=src
							AP.owner=src
							AQ.owner=src
							AR.owner=src
							AS.owner=src
							AV.owner=src
							AW.owner=src
							AX.owner=src
							AY.owner=src
							AZ.owner=src
							AU.owner=src
							AV.owner=src
							A.tai=src.tai
							B.tai=src.tai
							C.tai=src.tai
							D.tai=src.tai
							E.tai=src.tai
							F.tai=src.tai
							G.tai=src.tai
							H.tai=src.tai
							I.tai=src.tai
							J.tai=src.tai
							K.tai=src.tai
							L.tai=src.tai
							M2.tai=src.tai
							N.tai=src.tai
							O.tai=src.tai
							P.tai=src.tai
							Q.tai=src.tai
							R.tai=src.tai
							S.tai=src.tai
							T.tai=src.tai
							W.tai=src.tai
							X.tai=src.tai
							Y.tai=src.tai
							Z.tai=src.tai
							AB.tai=src.tai
							AC.tai=src.tai
							AD.tai=src.tai
							AE.tai=src.tai
							AF.tai=src.tai
							AG.tai=src.tai
							AH.tai=src.tai
							AI.tai=src.tai
							AJ.tai=src.tai
							AK.tai=src.tai
							AL.tai=src.tai
							AM.tai=src.tai
							AN.tai=src.tai
							AO.tai=src.tai
							AP.tai=src.tai
							AQ.tai=src.tai
							AR.tai=src.tai
							AS.tai=src.tai
							AV.tai=src.tai
							AW.tai=src.tai
							AX.tai=src.tai
							AY.tai=src.tai
							AZ.tai=src.tai
							AU.tai=src.tai
							AV.tai=src.tai
							K.loc = locate(src.x,src.y,src.z)
							K.sawarabi=1
							A.loc = locate(src.x+1,src.y,src.z)
							A.sawarabi=1
							C.loc = locate(src.x-1,src.y,src.z)
							C.sawarabi=1
							B.loc = locate(src.x,src.y+1,src.z)
							B.sawarabi=1
							D.loc = locate(src.x,src.y-1,src.z)
							D.sawarabi=1
							E.loc = locate(src.x+1,src.y+1,src.z)
							E.sawarabi=1
							F.loc = locate(src.x-1,src.y-1,src.z)
							F.sawarabi=1
							G.loc = locate(src.x-1,src.y+1,src.z)
							G.sawarabi=1
							H.loc = locate(src.x+1,src.y-1,src.z)
							H.sawarabi=1
							I.loc = locate(src.x+2,src.y,src.z)
							I.sawarabi=1
							J.loc = locate(src.x-2,src.y,src.z)
							J.sawarabi=1
							L.loc = locate(src.x,src.y+2,src.z)
							L.sawarabi=1
							M2.loc = locate(src.x,src.y-2,src.z)
							M2.sawarabi=1
							N.loc = locate(src.x+2,src.y+2,src.z)
							N.sawarabi=1
							O.loc = locate(src.x-2,src.y-2,src.z)
							O.sawarabi=1
							P.loc = locate(src.x-2,src.y+2,src.z)
							P.sawarabi=1
							Q.loc = locate(src.x+2,src.y-2,src.z)
							Q.sawarabi=1
							R.loc = locate(src.x+3,src.y,src.z)
							R.sawarabi=1
							S.loc = locate(src.x-3,src.y,src.z)
							S.sawarabi=1
							T.loc = locate(src.x,src.y+3,src.z)
							T.sawarabi=1
							W.loc = locate(src.x,src.y-3,src.z)
							W.sawarabi=1
							X.loc = locate(src.x+3,src.y+3,src.z)
							X.sawarabi=1
							Y.loc = locate(src.x-3,src.y-3,src.z)
							Y.sawarabi=1
							Z.loc = locate(src.x-3,src.y+3,src.z)
							Z.sawarabi=1
							AB.loc = locate(src.x-3,src.y-2,src.z)
							AB.sawarabi=1
							AC.loc = locate(src.x+3,src.y+2,src.z)
							AC.sawarabi=1
							AD.loc = locate(src.x+3,src.y-2,src.z)
							AD.sawarabi=1
							AE.loc = locate(src.x-3,src.y+2,src.z)
							AE.sawarabi=1
							AF.loc = locate(src.x+2,src.y+3,src.z)
							AF.sawarabi=1
							AG.loc = locate(src.x-2,src.y-3,src.z)
							AG.sawarabi=1
							AH.loc = locate(src.x-2,src.y+3,src.z)
							AH.sawarabi=1
							AI.loc = locate(src.x+2,src.y-3,src.z)
							AI.sawarabi=1
							AJ.loc = locate(src.x-1,src.y-2,src.z)
							AJ.sawarabi=1
							AK.loc = locate(src.x+1,src.y+2,src.z)
							AK.sawarabi=1
							AL.loc = locate(src.x+1,src.y-2,src.z)
							AL.sawarabi=1
							AM.loc = locate(src.x-1,src.y+2,src.z)
							AM.sawarabi=1
							AN.loc = locate(src.x+2,src.y+1,src.z)
							AN.sawarabi=1
							AO.loc = locate(src.x-2,src.y-1,src.z)
							AO.sawarabi=1
							AP.loc = locate(src.x-2,src.y+1,src.z)
							AP.sawarabi=1
							AQ.loc = locate(src.x+2,src.y-1,src.z)
							AQ.sawarabi=1
							AR.loc = locate(src.x-1,src.y-3,src.z)
							AR.sawarabi=1
							AS.loc = locate(src.x+1,src.y+3,src.z)
							AS.sawarabi=1
							AT.loc = locate(src.x+1,src.y-3,src.z)
							AT.sawarabi=1
							AU.loc = locate(src.x-1,src.y+3,src.z)
							AU.sawarabi=1
							AV.loc = locate(src.x+3,src.y+1,src.z)
							AV.sawarabi=1
							AW.loc = locate(src.x-3,src.y-1,src.z)
							AW.sawarabi=1
							AX.loc = locate(src.x-3,src.y+1,src.z)
							AX.sawarabi=1
							AY.loc = locate(src.x+3,src.y-1,src.z)
							AY.sawarabi=1
							AZ.loc = locate(src.x+3,src.y-3,src.z)
							AZ.sawarabi=1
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
							src.tai += src.tai*3
							sleep(300)
							src.firing = 0
							src.tai = src.Mtai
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
							src.firing=0
						else
							src.Attack()
					else
						src.Attack()

					src.Attack(M)
			else
				return..()
		spawn(15) src.attackplayer()

	New()
		src.attackplayer()
		src.move()
//FINISH ADDING JUTSUS FOR THE AKATSUKI NPCs AND ADD MORE AKATSUKI NPCs
	Tayuya
		name= "Tayuya (NPC)"
		icon = 'tayuya.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000
		health = 18000000000000
		Mchakra=180000000000000
		chakra = 18000000000000
		tai = 1000000000
		nin = 7000000000
		gen = 4000000000
		Mtai = 100000000
		Mnin = 700000000
		Mgen = 400000000
		wearingtayuyaflute = 1
		Village="Sound Organization"
		waterwalk = 1
		NPC=1
	Jiroubou
		name= "Jiroubou (NPC)"
		icon = 'jiroubou.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000
		health = 18000000000000
		Mchakra=180000000000000
		chakra = 18000000000000
		tai = 1000000000
		nin = 7000000000
		gen = 4000000000
		Mtai = 100000000
		Mnin = 700000000
		Mgen = 400000000
		Village="Sound Organization"
		waterwalk = 1
		NPC=1
	Kidomaru
		name= "Kidomaru (NPC)"
		icon = 'kidomaru.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000
		health = 18000000000000
		Mchakra=180000000000000
		chakra = 18000000000000
		tai = 1000000000
		nin = 7000000000
		gen = 4000000000
		Mtai = 100000000
		Mnin = 700000000
		Mgen = 400000000
		Village="Sound Organization"
		waterwalk = 1
		NPC=1
	Sakon
		name= "Sakon (NPC)"
		icon = 'sakon.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000
		health = 18000000000000
		Mchakra=180000000000000
		chakra = 18000000000000
		tai = 1000000000
		nin = 7000000000
		gen = 4000000000
		Mtai = 100000000
		Mnin = 700000000
		Mgen = 400000000
		Village="Sound Organization"
		waterwalk = 1
		NPC=1
	Ukon
		name= "Ukon (NPC)"
		icon = 'ukon.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000
		health = 18000000000000
		Mchakra=180000000000000
		chakra = 18000000000000
		tai = 1000000000
		nin = 7000000000
		gen = 4000000000
		Mtai = 100000000
		Mnin = 700000000
		Mgen = 400000000
		Village="Sound Organization"
		waterwalk = 1
		NPC=1
	Kimmimaro
		name= "Kimmimaro (NPC)"
		icon = 'kimmimaro.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=1800000000000
		health = 18000000000000
		Mchakra=180000000000000
		chakra = 18000000000000
		tai = 1000000000
		nin = 7000000000
		gen = 4000000000
		Mtai = 100000000
		Mnin = 700000000
		Mgen = 400000000
		Village="Sound Organization"
		waterwalk = 1
		NPC=1
	SasukeCS2
		name= "Curse Seal Sasuke (NPC)"
		icon = 'sasuke CS 2.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=180000000000000
		health = 1800000000000000
		Mchakra=18000000000000000
		chakra = 1800000000000000
		tai = 100000000000
		nin = 700000000000
		gen = 400000000000
		Mtai = 10000000000
		Mnin = 70000000000
		Mgen = 40000000000
		Village="Sound Organization"
		waterwalk = 1
		NPC=1


mob
	citizens//..attack
		Old_Man
			name= "Old Man"
			icon = 'citizens.dmi'
			icon_state = "old man"
			maxhealth=180000000000000000000000
			health = 180000000000000000000000
			NPC=1

mob
	tailor
		icon = 'APCs.dmi'
		icon_state="Barber"
		health = 9.99999e+999
		verb
			Talk()
				set src in oview(2)
				set category ="Hair-cut"
				switch(input("Which hair style would you like?", text) in list ("Itachi","Deidara","Hidan","Naruto","Sasuke","Gaara","Temari","Shikamaru","Kakashi","Rock Lee","Zabuza","Kidomaru","Yondaime","Nidaime","Neji","Kabuto","Jiraiya","Haku","Asuma","Madara"))
					if("Kakashi")
						usr.hair = "Kakashi Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'KakashiH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Madara")
						usr.hair = "Madara Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'hair_madara.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Itachi")
						usr.hair = "Itachi Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'itachiH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Hidan")
						usr.hair = "Hidan Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'hidan hair.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Deidara")
						usr.hair = "Deidara Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'Deidara hair.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Kidomaru")
						usr.hair = "Kidomaru Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'Kidomaru hair.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Sasuke")
						usr.hair = "Sasuke Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'SasukeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.hairselected=1
						usr.overlays += usr.hair
					if("Naruto")
						usr.hair = "Naruto Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'narutoH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hairselected=1
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Shikamaru")
						usr.hair = "Shikamaru Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'shikaH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Gaara")
						usr.hair = "Gaara Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'gaaraH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Rock Lee")
						usr.overlays = 0
						usr.hair = "Lee Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'leeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Asuma")
						usr.overlays = 0
						usr.hair = "Asuma Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'AsumaH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Haku")
						usr.overlays = 0
						usr.hair = "Haku Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'HakuH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Jiraiya")
						usr.overlays = 0
						usr.hair = "Jiraiya Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'JiraiyaH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Kabuto")
						usr.overlays = 0
						usr.hair = "Kabuto Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'KabutoH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Neji")
						usr.overlays = 0
						usr.hair = "Neji Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'NejiH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Nidaime")
						usr.overlays = 0
						usr.hair = "Nidaime Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'NidaimeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Yondaime")
						usr.overlays = 0
						usr.hair = "Yondaime Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'YondaimeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
					if("Zabuza")
						usr.overlays = 0
						usr.hair = "Zabuza Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'ZabuzaH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair

mob/var/talkedto=0

mob
	Uchiha_Merchant
		name = "Uchiha Merchant"
		icon = 'Uchiha Merchant.dmi'
		health = 9.99999e+999
		verb/Buy()
			set src in oview(3)
			switch(input("What would you like to buy today??")in list("Uchiha White Top","Uchiha Combat Top","Uchiha Pants","Tobi Mask","Nothing"))
				if("Uchiha White Top")
					if(usr.Ryo >= 5000)
						usr.Ryo -= 5000
						var/obj/UchihaWhiteTop/B = new/obj/UchihaWhiteTop
						B.loc = usr
					else
						usr<<"Not enough money(5000)!"
				if("Uchiha Combat Top")
					if(usr.Ryo >= 5000)
						usr.Ryo -= 5000
						usr.boughtchakracard = 1
						var/obj/UchihaCombatTop/B = new/obj/UchihaCombatTop
						B.loc = usr
					else
						usr<<"Not enough money(5000)!"
				if("Uchiha Pants")
					if(usr.Ryo >= 5000)
						usr.Ryo -= 5000
						var/obj/UchihaBlueBottom/B = new/obj/UchihaBlueBottom
						B.loc = usr
					else
						usr<<"Not enough money(5000)!"
				if("Tobi Mask")
					if(usr.Ryo >= 30000)
						usr.Ryo -= 30000
						var/obj/TobiMask/B = new/obj/TobiMask
						B.loc = usr
					else
						usr<<"Not enough money(30000)!"
				if("Nothing")
					return

mob/enemy
	Sharinnegan_Clan
		icon = 'npcs.dmi'
		icon_state="ultimate clan"
		health = 9.99999e+999
		maxhealth = 20000
		Mtai = 15000
		Mnin = 15000
		Mgen = 15000
		tai = 15000
		nin = 15000
		gen = 15000
		New()
			..()
			spawn(1)
				NPCAI()
		Bump(mob/M)
			if(M.client)
				MONATTACK(M)
		verb
			Talk()
				set src in oview(1)
				set category ="Sharinnegan Master"
				if(usr.rank == "Student")
					usr<<"Hello [usr] It Seems you have met my Little Brother.....hmp"
					return
				switch(input("Which Move?", "Customization", text) in list ("Our Doujutsu","lotus"))
					if("Our Doujutsu")
						if(usr.sharinneganclan&&usr.Mnin >=60)
							usr << "<B><font color = blue>You learned Sharin'negan!"
							usr.verbs += new /mob/sharinnegan/verb/Sharinnegan()
						else
							usr<<"Haha ..... Your pathetic"
							return
					if("lotus")
						if(usr.sharinneganclan&&usr.Mtai >=200&&usr.maxhealth >= 3000)
							usr << "<B><font color = blue>You learned lotus!!"
							usr.verbs += new /mob/Jutsu/verb/Gate1()
						else
							usr<<"No Way Will I Teach you this."
							return

mob/enemy
	Medical_Sharingan_Ninja
		icon = 'npcs.dmi'
		icon_state="medical ninja"
		health = 9.99999e+999
		maxhealth = 20000
		Mtai = 15000
		Mnin = 15000
		Mgen = 15000
		tai = 15000
		nin = 15000
		gen = 15000
		New()
			..()
			spawn(1)
				NPCAI()
		Bump(mob/M)
			if(M.client)
				MONATTACK(M)
		verb
			Talk()
				set src in oview(2)
				set category ="Conner"
				if(usr.rank == "Student")
					usr<<"Please leave i'm busy come back when your a Genin and a Hatake"
					return
				switch(input("Would you like to obtain the Sharingan?", "Hatake Sharingan", text) in list ("Yes","No"))
					if("Yes")
						if(usr.Hatake&&!usr.learnedHatakeSharingan&&usr.tokesharinganeye)
							usr << "<B><font color = blue>You obtained Half the Sharingan!"
							usr.verbs += new /mob/hatake/verb/Use_Sharingan()
							usr.learnedUse_Sharingan=1
							usr.learnedHatakeSharingan=1
						else
							usr<<"Please leave i'm busy come back when your a Chuunin and stole a dead Uchihas eye and a Hatake"
							return
					if("No")
						return

mob/enemy
	Kankuro
		icon = 'npcs.dmi'
		icon_state="Kankuro"
		health = 9.99999e+999
		maxhealth = 20000
		Mtai = 15000
		Mnin = 15000
		Mgen = 15000
		tai = 15000
		nin = 15000
		gen = 15000
		New()
			..()
			spawn(1)
				NPCAI()
		Bump(mob/M)
			if(M.client)
				MONATTACK(M)
		verb
			Talk()
				set src in oview(1)
				set category ="Kankuro"
				switch(input("What do you need?", "Need", text) in list ("Teach me the ways of the puppet!","Cancel"))
					if("Teach me the ways of the puppet!")
						if(usr.PuppetMaster&&!usr.haspuppets&&usr.level >=1200)
							usr.haspuppets = 1
							var/obj/Puppet3/T = new/obj/Puppet3
							T.loc = usr
							var/obj/PuppetBlackAnt/E = new/obj/PuppetBlackAnt
							E.loc = usr
							var/obj/PuppetCrow/F = new/obj/PuppetCrow
							F.loc = usr
						else
							return
					if("Cancel")
						return


mob/enemy
	Sasori_Puppet
		icon = 'npcs.dmi'
		icon_state="Sasori"
		health = 9.99999e+999
		maxhealth = 20000
		Mtai = 15000
		Mnin = 15000
		Mgen = 15000
		tai = 15000
		nin = 15000
		gen = 15000
		New()
			..()
			spawn(1)
				NPCAI()
		Bump(mob/M)
			if(M.client)
				MONATTACK(M)
		verb
			Talk()
				set src in oview(1)
				set category ="Sasori"
				switch(input("What do you need?", "Need", text) in list ("Teach me the ways of the puppet!","Cancel"))
					if("Teach me the ways of the puppet!")
						if(usr.HumanPuppet&&!usr.haspuppets&&usr.level >=2200)
							usr.haspuppets = 1
							var/obj/Puppet3/T = new/obj/Puppet3
							T.loc = usr
							var/obj/PuppetBlackAnt/E = new/obj/PuppetBlackAnt
							E.loc = usr
							var/obj/PuppetCrow/F = new/obj/PuppetCrow
							F.loc = usr
						else
							return
					if("Cancel")
						return


mob
	proc
		NPCAI() //name of proc
			var/mob/player/M //variable M has to be mob/usr
			while(src) //while src is stil kickin
				if(M in oview(5)) //if M is in oview(5)
					if(M.name in src.killlist) //now if M.name is in src.killlist, this has it only attack if attacked!
						walk_to(src,M,1,4) //src walks to M until 1 block away, moving 4/10ths of a second
						if(M in oview(1)) //if M is in oview(1)
							step_towards(src,M) //src steps toward M
					else //if usr.name isnt in src.killlist
						sleep(15)//pauses for 1 and 1/2 seconds
						step_rand(src) //step randomly on the field
						break //breaks out of the while loop
				else //if M isnt in oview(5)
					for(M in view(src)) //for all Ms in view(src)
						break //breaks out of the while loop
				sleep(5) //pauses 1/2 second before redoing loop
			spawn(2) // pauses 2/10 of second before redoing proc
				NPCAI()

mob
	proc
		MONATTACK(mob/M in get_step(src,src.dir))
			if(M.drunk&&M.NonClan)
				view(M)<<"[M] dodges [src]'s attack."
				return
			if(src.orochimaru&&src.canattack)
				if(!M.bit)
					var/damage = round(src.tai/1.6)
					if(damage <= 1)
						damage = 1
						view() << "[src] attacks [M] for [damage]!"
						M.health -= damage
						if(M.health <= 0)
							src.killlist = ""
							M.Death(src)
						if(istype(M,/mob/enemy))
							M.killlist += src.name
					else
						view() << "[src] attacks [M] for [damage]!"
						M.health -= damage
						if(M.health <= 0)
							src.killlist = ""
							M.Death(src)
						if(istype(M,/mob/enemy))
							M.killlist += src.name
				else
					if(!M.CS&&!src.GOTCS)
						src.canattack=1
						view(src)<<"Orochimaru: You seem like an interesting subject."
						sleep(10)
						view(src)<<"Orochimaru: I will give you the gift of power young one."
						sleep(10)
						view(M)<<"Orochimaru bites the neck of [M]."
						M.CS = 1
						M<<"You begin to feel an extreme amount of pain, Try to survive, your health is constantly draining!"
						M.firing=1
						M.GettingCurseSeal()
						sleep(40)
						view(M)<<"Orochimaru: I do not have any further business here."
						del(src)
						sleep(40)
						M.inmission=0
						M.loc=locate(6,58,20)
						M<<"You have been brought back to your village."
						M.verbs -= new /mob/mission/verb/Escape()
						M.verbs -= new /mob/mission/verb/Escape()
						M.verbs -= new /mob/mission/verb/Escape()
			else
				if(M.ingat||M.intank||M.NPC)				.
					return
				if(M.Kaiten)
					var/damage = round(usr.tai)
					if(damage <= 1)
						damage = 1
						M <<"You reflect [src]'s attack causing them to hurt themselfs."
						src.health -= damage
						if(src.health <= 0)
							src.killlist = ""
							src.Death(M)
						return
					else
						M <<"You reflect [src]'s attack causing them to hurt themselfs."
						src.health -= damage
						if(src.health <= 0)
							src.killlist = ""
							src.Death(M)
						return
				if (M.ingat == 1)
					return
				else					//otherwise...
					if(src.Tekken&&src.canattack)
						var/damage = round(src.tai)
						if(damage <= 1)
							damage = 1
							view() << "[src] attacks [M] for [damage]!"
							M.health -= damage
							if(M.health <= 0)
								src.killlist = ""
								M.Death(src)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
						else
							view() << "[src] attacks [M] for [damage]!"
							M.health -= damage
							if(M.health <= 0)
								src.killlist = ""
								M.Death(src)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
					else if(src.Jyuken == 1&&src.canattack == 1)
						if(src.chakra >= 2)
							src.canattack =0
							var/damage = round(src.tai)
							if(damage <= 1)
								damage = 1
								view() << "[src] attacks [M] for [damage]!"
								M.health -= damage
								src.chakra -= 2
								if(M.health <= 0)
									src.killlist = ""
									M.Death(src)
								if(istype(M,/mob/enemy))
									M.killlist += src.name
							else
								view() << "[src] attacks [M] for [damage]!"
								M.health -= damage
								src.chakra -= 2
								if(M.health <= 0)
									src.killlist = ""
									M.Death(src)
								if(istype(M,/mob/enemy))
									M.killlist += src.name
						else
							src.Jyuken = 0
							src.Tekken = 1
							return

mob/proc/GettingCurseSeal()
	XD
		if(src.CS)
			src.health-=150
			if(src.health<=0)
				src.Death(src)
			src.random=rand(1,40)
			if(src.random==3)
				src.GOTCS=1
				src.firing=0
				src<<"Your pain stops."
				return
			else
				sleep(12)
				goto XD
		else
			return
mob/var/waterfallS=0
mob/var
	bit=0
	CS=0
	GOTCS=0
mob/LeafSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         set category = "Spawn Point"
         usr << "<b> You will now respawn in The Hidden Village of Leaf!"
         usr.leafS = 1
         usr.grassS = 0
         usr.sandS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.waterfallS=0
         usr.mistS = 0
         usr.lightningS = 0
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/SoundSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Sound!"
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.soundS = 1
         usr.rainS = 0
         usr.waterfallS=0
         usr.earthS = 0
         usr.mistS = 0
         usr.lightningS = 0
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/WaterfallSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Waterfall!"
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.soundS = 0
         usr.waterfallS=1
         usr.rainS = 0
         usr.earthS = 0
         usr.mistS = 0
         usr.lightningS = 0
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/RainSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Rain!"
         usr.leafS = 0
         usr.grassS = 0
         usr.waterfallS=0
         usr.sandS = 0
         usr.soundS = 0
         usr.rainS = 1
         usr.earthS = 0
         usr.mistS = 0
         usr.lightningS = 0
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/SandSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Sand!"
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 1
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/GrassSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Grass!"
         usr.leafS = 0
         usr.grassS = 1
         usr.sandS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.waterfallS=0
         usr.mistS = 1
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/EarthSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Earth!"
         usr.leafS = 0
         usr.grassS = 0
         usr.waterfallS=0
         usr.sandS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 1
         usr.lightningS = 0
         usr.mistS = 1
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/mistSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Mist!"
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.soundS = 0
         usr.waterfallS=0
         usr.rainS = 0
         usr.earthS = 1
         usr.lightningS = 0
         usr.mistS = 1
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob/LightningSpawndude
   icon = 'Spawn.dmi'
   name = "Spawn Helper"
   health = 9.99999e+999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Earth!"
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 1
         usr.mistS = 0
         usr.akatsukiS = 0
         usr.spawnfourS=0
         usr.soundorgS = 0
mob
	proc
		ShuriThrow()
			src.firing = 1
			var/obj/Shuriken/K = new /obj/Shuriken
			K.loc = src.loc
			K.tai=src.tai
			K.dir = src.dir
			K.name="[src]"
			K.Gowner=src
			walk(K,usr.dir)
			usr.firing = 0
			sleep(45)
			del(K)

mob
	proc//core procs for the system


		ai_random_wander()//random wander if no mobs are in range to attack
			if(src.key)//if the source is human
				return//don't call the rest
			if(!src.weaknin&&!src.orochimaru&&!src.kyuubinpc)
				return
			else
				walk_rand(src,8)//walk randomly with 5 lag
				src.ai_run_away()
				spawn(10)//delay for one tick
					ai_random_wander()//wander some more

		ai_run_away()//used for checking to see if it should run or attack
			if(src.client)
				return
			else
				for(var/mob/M in oview(7,src))//loops over all mobs within 5 tiles of the monster
					if(M.client)//if the mob is human
						if(get_dist(src,M) <= 5)//if the player is close
							if(src.weaknin||M.NPC)
								return
							else
								src:random = rand(1,5)
								if(src:random == 5)
									src.jutsu()
									src.ai_walk_to()
								else
									src.ai_walk_to()
						else
							src.jutsu()//calls the walk_to (for attacking) proc
					else
						return

		ai_walk_to()
			if(src.client)
				return 0
			else
				for(var/mob/M in oview(5,src))
					if(M.client)
						if(get_dist(src,M) <= 5)//within 5 tiles
							walk_to(src,M,1,5)//walk to the player
							ai_check_dist(src,M)//checks distance
							break//stops the loop
						else
							continue
					else
						continue

		ai_check_dist(mob/attacker,mob/defender)
			if(attacker.client)
				return
			else
				if(get_dist(attacker,defender) <= 1 && defender.NPC==0)//if the monster is one tile away from the player
					attacker.MONATTACK(defender)//attack!
				else
					return

		jutsu()
			for(var/mob/M in oview(7,src))
				if(src.weaknin&&get_dist(src,M) >= 5)
					src.firing = 1
					var/obj/Shuriken/K = new /obj/Shuriken
					K.loc = src.loc
					K.tai=src.tai
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(45)
					del(K)
				if(src.orochimaru&&get_dist(src,M) >= 5)
					src.firing = 1
					view(src)<<"Orochimaru: Katon Karyuu Endan!"
					var/obj/katonEndan/K = new /obj/katonEndan
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(100)
					del(K)

mob
	enemy//..attack
		rogueshinobi
			name= "Rogue Shinobi(Jounin Rank)"
			icon = 'sandnin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=18000
			health = 18000
			tai = 1000
			nin = 7000
			gen = 4000
			NPC=1
		henchmen
			name= "Henchmen(Chuunin Rank)"
			icon = 'soundnin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=4000
			health = 4000
			tai = 250
			nin = 200
			gen = 230
			NPC=1
		bodyguards
			name= "BodyGuard(Jounin Rank)"
			icon = 'sandnin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=10000
			health = 10000
			tai = 450
			nin = 400
			gen = 530
			NPC=1
		leader
			name= "Leader(Missing-NiN)"
			icon = 'waternin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=20000
			health = 20000
			tai = 700
			nin = 800
			gen = 900
			NPC=1
		orochimaru
			name= "Orochimaru"
			icon = 'crip.dmi'
			Tekken = 1
			maxhealth=200000000000
			health = 200000000000
			tai = 70000000000
			nin = 80000000000
			gen = 90000000000
			NPC=1

mob/enemys//..attack
	density=1
	proc/move()
		for(var/mob/M in oview())
			if(get_step_away(src,M,5))
				if(!M.client)

				else
					walk_to(src,M,1,3)
			else
				continue
		spawn(20) src.move()

	proc/attackplayer()
		for(var/mob/M in oview(1))
			if(get_step_away(src,M,3))
				if(!M.client)
					continue
				else
					if(src.name=="Rouge Ninja (NPC)")
						if(prob(45))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Suikodan no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/SuikodannoJutsu/K = new /obj/SuikodannoJutsu
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src.name]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(31)
							del(K)
						if(prob(65))
							view()<<output("<font size=1><font face=verdana><b><font color=white>[src.name]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Bakusui Shoha</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
							var/obj/BakusuiShoha/K = new /obj/BakusuiShoha
							if(K)
								K.loc = src.loc
								K.nin=src.nin
								K.name="[src.name]"
								K.Move_Delay=1.4
								K.Gowner=src
								walk(K,src.dir)
							sleep(31)
							del(K)
						else
							src.Attack()
					else
						src.Attack()

					src.Attack(M)
			else
				return..()
		spawn(15) src.attackplayer()

	New()
		src.attackplayer()
		src.move()
//FINISH ADDING JUTSUS FOR THE AKATSUKI NPCs AND ADD MORE AKATSUKI NPCs
	Rouge_Ninja1
		name= "Rouge Ninja (NPC)"
		icon = 'npcs.dmi'
		icon_state = "ninja1"
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1
	Rouge_Ninja2
		name= "Rouge Ninja (NPC)"
		icon = 'npcs.dmi'
		icon_state = "ninja2"
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1
	Rouge_Ninja3
		name= "Rouge Ninja (NPC)"
		icon = 'npcs.dmi'
		icon_state = "ninja3"
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1
	Rouge_Ninja4
		name= "Rouge Ninja (NPC)"
		icon = 'npcs.dmi'
		icon_state = "ninja4"
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1
	Rouge_Ninja5
		name= "Rouge Ninja (NPC)"
		icon = 'npcs.dmi'
		icon_state = "ninja5"
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1
	Wolf
		name= "Wolf (NPC)"
		icon = 'npcs.dmi'
		icon_state = "wolf"
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1
	Dosu_Kinuta
		name= "Dosu Kinuta (NPC)"
		icon = 'dosu kinuta.dmi'
		Jyuken = 0
		Tekken = 1
		Basic = 0
		medicalstyle = 0
		maxhealth=18000000
		health = 180000000
		Mchakra=1800000000
		chakra = 180000000
		tai = 10000000
		nin = 70000000
		gen = 40000000
		Mtai = 1000000
		Mnin = 7000000
		Mgen = 4000000
		Village="None"
		waterwalk = 1
		NPC=1

mob/var
	kyuubinpc=0
	orochimaru=0
mob
	New()//when a mob is created
		..()
		sleep(20)
		if(isnull(src.client))//if it's not human
			ai_random_wander()//wander
			return..()//continue on with normal New() (create and whatnot)
		else
			return..()
