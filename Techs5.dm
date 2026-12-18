mob/Killerbee
	verb
		Raiton_Armor()
			set category = "Ninjutsu"
			set name = "Raiton Armor"
			if(usr.chakra <= 50)
				usr<<output("You dont have enough chakra!","chat")
				return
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
			if(!usr.Raiton_Armor)
				view()<<"<font color = red>[usr]: Raiton Armor!"
				usr.overlays += 'Raiton Armor.dmi'
				usr.Raiton_Armor = 1
				RaitonArmor
				if(usr.Raiton_Armor)
					if(usr.armorhitrate >= 16)
						view()<<"[usr]'s Raiton Armor vanishes"
						usr.armorhitrate=0
						usr.overlays -= 'Raiton Armor.dmi'
						usr.Raiton_Armor = 0
					else
						sleep(10)
						goto RaitonArmor
			else if(usr.Raiton_Armor)
				view()<<"[usr]'s Raiton Armor vanishes"
				usr.armorhitrate=0
				usr.overlays -= 'Raiton Armor.dmi'
				usr.Raiton_Armor = 0
mob/var/Raiton_Armor=1