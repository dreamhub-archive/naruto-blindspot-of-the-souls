mob/proc/menu()
	if(src.menus)
		src.client.screen+=new/obj/tchat
		src.client.screen+=new/obj/trest
		src.client.screen+=new/obj/tsave

mob/proc/menu2()
	if(!src.menus)
		src.client.screen=null
turf/Customizations
	density = 1
	icon = 'untitled16kl.png'
turf/Full
	density = 1
	icon = 'Leaf.PNG'
turf/Full2
	density = 1
	icon = 'Mist.PNG'
turf/Full3
	density = 1
	icon = 'Sand.PNG'
turf/Full4
	density = 1
	icon = 'Sound.PNG'
turf/Full5
	density = 0
	icon = 'tree.PNG'
turf/Clanselects
	density = 1
	icon = 'ClanSelection.PNG'
turf/Clanselects2
	density = 1
	icon = 'ClanSelection2.PNG'
turf/Clanselects3
	density = 1
	icon = 'ClanSelection3.PNG'
turf/Tree
	density = 0
	layer = 999
	icon = 'tree3.PNG'
turf/Trea
	density = 0
	layer = 999
	icon = 'tree4.PNG'
turf/Trae
	density = 0
	layer = 999
	icon = 'tree2.PNG'



turf/START
	density = 1
	layer = 999
	Click()
		var/charactername = input("","Name") as text|null
		if(length(charactername) < 2)
			alert("Your name must be longer than 2 letters!")
			return
		if(length(charactername) > 50)
			alert("Your name can not be longer then 50 letters!")
			return
		usr.name="[html_encode(charactername)]"
		usr.loc = locate(110,374,3)
		names.Add(usr.key)
turf/Load
	density = 1
	layer = 999
	Click()
		names.Add(usr.key)
		usr.LoadPlayer()
		usr.KageCheck()
		usr.PlayerRulesSpawn()
		usr.Blindness_Stage1_Part_1()
		usr.Blindness_Stage1_Part_2()
		usr.Blindness_Stage1_Part_3()
		usr.Blindness_Stage1_Part_4()
		usr.Blindness_Stage1_Part_5()
		usr.Blindness_Stage1_Part_6()
		usr.Blindness_Stage1_Part_7()
		usr.Blindness_Stage2_Part_1()
		usr.Blindness_Stage2_Part_2()
		usr.Blindness_Stage2_Part_3()
		usr.Blindness_Stage2_Part_4()
		usr.Blindness_Stage2_Part_5()
		usr.Blindness_Stage2_Part_6()
		usr.Blindness_Stage2_Part_7()
turf/Quit
	density = 1
	layer = 999
	Click()
		del(usr)
client
	Del()
		..()
		world << output("<font color = #F9DB13>World News: <font color = blue>[usr.key]([usr.name]) has left the server........","chat")
		names.Remove(usr.key)
		Kages.Remove(usr.key)
		del(mob)
		return ..()


turf/Finished
	density=1
	Click()
		if(usr.villageselected)
			usr.loc=locate(11,320,3)
			usr.cansave=1
			usr.OOC=1
			world << output("<font color = #F9DB13>World News: <font color = red>Welcome our newest Shinobi [usr.name]([usr.key])........","chat")
			usr.AutoSave()
		else
			usr<<"You must choose a Village!"

turf/Delete
	density = 1
	layer=999
	Click()
		usr.DeleteChar()

mob
	proc
		DeleteChar()
			if(fexists("NBSOTS players/[src.key].sav"))
				var/sure=alert(src,"Are you sure you want to delete your character?","Confirmation","Yes","No")
				if(sure=="Yes")
					sleep(0)
					fdel("NBSOTS players/[src.key].sav")
					src << "Character Deleted"
				else
					src << "Canceled deleting '[src.key].sav'"
			else
				src << "You do not have a character saved on this server."
mob/var
	hairselected=0
	villageselected=0
	baseselected=1
turf/Villageselect
	density=1
	Click()
		usr.Village=""
		usr.leafS=0
		usr.mistS=0
		usr.soundS=0
		usr.earthS=0
		usr.sandS=0
		usr.rainS=0
		usr.grassS=0
		usr.lightningS=0
		usr.rainS=0
		usr.villageselected=0
		alert("Remember that each village has their own unique Jutsus.")
		switch(input("Which Village would you like to be born in?", text) in list ("Leaf","Sand","Cloud","Mist","Rain","Rock","Sound"))
			if("Leaf")
				usr.leafS=1
				usr.mistS=0
				usr.soundS=0
				usr.earthS=0
				usr.sandS=0
				usr.rainS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.spawnfourS=0
				usr.soundorgS=0
				usr.lightningS=0
				usr.villageselected=1
				usr.Village="Leaf"
				usr.waterfallS=0
			if("Sound")
				usr.rainS=0
				usr.leafS=0
				usr.mistS=0
				usr.soundS=1
				usr.earthS=0
				usr.sandS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.spawnfourS=0
				usr.soundorgS=0
				usr.lightningS=0
				usr.villageselected=1
				usr.Village="Sound"
				usr.waterfallS=0
			if("Rain")
				usr.rainS=1
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.earthS=0
				usr.sandS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.spawnfourS=0
				usr.soundorgS=0
				usr.lightningS=0
				usr.villageselected=1
				usr.Village="Rain"
				usr.waterfallS=0
			if("Sand")
				usr.leafS=0
				usr.mistS=0
				usr.sandS=1
				usr.soundS=0
				usr.earthS=0
				usr.waterfallS=0
				usr.spawnfourS=0
				usr.rainS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.soundorgS=0
				usr.lightningS=0
				usr.villageselected=1
				usr.Village="Sand"
			if("Rock")
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.sandS=0
				usr.earthS=1
				usr.rainS=0
				usr.waterfallS=0
				usr.spawnfourS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.soundorgS=0
				usr.lightningS=0
				usr.villageselected=1
				usr.Village="Earth"
			if("Cloud")
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.earthS=0
				usr.sandS=0
				usr.rainS=0
				usr.waterfallS=0
				usr.spawnfourS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.soundorgS=0
				usr.lightningS=1
				usr.villageselected=1
				usr.Village="Cloud"
			if("Mist")
				usr.leafS=0
				usr.mistS=1
				usr.sandS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.akatsukiS=0
				usr.soundorgS=0
				usr.spawnfourS=0
				usr.waterfallS=0
				usr.lightningS=0
				usr.villageselected=1
				usr.Village="Mist"
turf/Hairselect
	density=1
	Click()
		usr.overlays=null
		usr.hairselected=0
		switch(input("Which hair style would you like?", text) in list ("Itachi","Deidara","Hidan","Naruto","Sasuke","Gaara","Temari","Shikamaru","Kakashi","Kidomaru","Rock Lee","Zabuza","Yondaime","Nidaime","Madara","Neji","Kabuto","Jiraiya","Haku","Asuma"))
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
turf/Demonselect
	density=1
	Click()
		if(usr.demonpicked >= 1)
			usr<<"You either already picked your demon or was born with a demon or curse mark or can't obtain a demon this way!"
			return
		switch(input("Pick Your Demon?", text)in list ("Rokubi","Shichibi","Yonbi","Cancel"))
			if("Gobi")
				usr.Gobi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DGobi
			if("Hachibi")
				usr.Hachibi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DHachibi
			if("Kyuubi")
				usr.Kyuubi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DKyuubi
			if("Nibi")
				usr.Nibi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DNibi
			if("Rokubi")
				usr.Rokubi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DRokubi
			if("Sanbi")
				usr.Sanbi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DSanbi
			if("Shichibi")
				usr.Shichibi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DShichibi
			if("Shukaku")
				usr.Shukaku=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DShukaku
			if("Yonbi")
				usr.Yonbi=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DYonbi
			if("Cancel")
				return

turf/Nonclan
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Which type of Non-Clan style do you wish to inherit?", "Non-Clan") in list ("Taijutsu","Sand","Medical","Cancel"))
			if("Taijutsu")
				usr<<"You are now a Taijutsu specialist!"
				usr.NonClan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Lee"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.loc = locate(89,374,3)
			if("Sand")
				usr<<"You can now manipulate sand!"
				usr.Gaaraclan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Gaara"
				usr.Inuzuka=0
				usr.Kaguya=0
				usr.Medical=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				var/obj/Gourd/B = new/obj/Gourd
				B.loc = usr
				usr.loc = locate(89,374,3)
			if("Medical")
				usr<<"You are now a Medical jutsu specialist!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Medical"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.loc = locate(89,374,3)
			if("Sakon/Ukon")
				usr<<"You are now a Flute specialist!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Sakon/Ukon"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.loc = locate(89,374,3)
			if("Cancel")
				usr.clany=0
				return

turf/GAARA
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Gaara?", "Gaara") in list ("Yes","No"))
			if("Yes")
				usr<<"You can now manipulate sand!"
				usr.Gaaraclan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Gaara"
				usr.Inuzuka=0
				usr.Kaguya=0
				usr.Medical=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Shukaku=1
				usr.demonpicked=1
				usr.FirstElement = "Sand"
				usr.SecondElement = "Sand"
				usr.hasmainelement = 1
				usr.hassubelement = 1
				usr.verbs += /mob/Demon/verb/DShukaku
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				var/obj/GaaraKaruson/E = new/obj/GaaraKaruson
				E.loc = usr
				var/obj/Gourd/B = new/obj/Gourd
				B.loc = usr
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Deidara
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Deidara?", "Deidara") in list ("Yes","No"))
			if("Yes")
				usr<<"You can now manipulate clay!"
				usr.Gaaraclan=0
				usr.Diedara=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Deidara"
				usr.Inuzuka=0
				usr.Kaguya=0
				usr.Medical=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.FirstElement = "Clay"
				usr.SecondElement = "Clay"
				usr.hasmainelement = 1
				usr.hassubelement = 1
				var/obj/DeidaraSuit/E = new/obj/DeidaraSuit
				E.loc = usr
				usr.icon = 'diedara base.dmi'
				usr.Oicon = 'diedara base.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Medic
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Medic?", "Medic") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Medical jutsu specialist!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Medical"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				var/obj/MedicalMask/R = new/obj/MedicalMask
				R.loc = usr
				var/obj/MedicalTop/T = new/obj/MedicalTop
				T.loc = usr
				var/obj/MedicalPants/A = new/obj/MedicalPants
				A.loc = usr
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0

				return
mob
	var
		Danzo=0
turf/Dazno
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a student of Danzo?", "Danzo") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Dazno!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Danzo"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Danzo=1
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
mob
	var
		Minato=0
turf/Minato
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a student Minato Namikaze?", "Minato") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Teleporter!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Minato"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Minato=1
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
mob
	var
		raikage=0
turf/raikage
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a student of the Raikage?", "Raikage") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Lightning user!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Raikage"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.raikage=1
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
mob
	var
		Tsunade=0

turf/Tsunade
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Tsundaes Apprentice??", "Tsunade") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Medical Genius's Apprentice!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Tsunade"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Tsunade=1
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Nagato
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Pain?", "Pein") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now controlle the Doujutsu that can destroy a nation!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Rokudou"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Nagato=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Hatake
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Hatake?", "Hatake") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now controlle half of a Sharingan!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Hatake"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Nagato=0
				usr.Hatake=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.SecondElement = "Raiton"
				usr.hassubelement = 1
				var/obj/HatakeSuit/R = new/obj/HatakeSuit
				R.loc = usr
				usr.Oicon='hatake base.dmi'
				usr.icon='hatake base.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Chibi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Chibi?", "Chibi") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a decendent of the Third Hokage!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Chibi"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Nagato=0
				usr.Chibi=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Puppet_Master
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Puppet Master?", "Puppet Master") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now controlle puppets!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Puppet Master"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Nagato=0
				usr.Chibi=0
				usr.PuppetMaster=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				var/obj/Puppet4/R = new/obj/Puppet4
				R.loc = usr
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/LEE
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Lee?", "Lee") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Taijutsu specialist!"
				usr.NonClan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Lee"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.demonpicked=1
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/UCHIHA
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Uchiha?", "Uchiha") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Uchiha clan!"
				usr.Uchiha=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Uchiha"
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.SecondElement = "Katon"
				usr.hassubelement = 1
				usr.bit=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/CursedSeal
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				var/obj/Nagashi_Katana/R = new/obj/Nagashi_Katana
				R.loc = usr
				var/obj/UchihaOutfit/E = new/obj/UchihaOutfit
				E.loc = usr
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Konan
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Konan?", "Konan") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Konan clan!"
				usr.Uchiha=0
				usr.Hidan = 0
				usr.Konan = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Konan"
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.demonpicked=1
				usr.Nara=0
				usr.NonClan=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Hidan
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Hidan?", "Hidan") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Hidan clan!"
				usr.Uchiha=0
				usr.Hidan = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Jashin"
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.demonpicked=1
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				var/obj/HidanScythe/R = new/obj/HidanScythe
				R.loc = usr
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Kakuzu
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Kakuzu?", "Kakuzu") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Kakuzu clan!"
				usr.Uchiha=0
				usr.Hidan = 0
				usr.Kakuzu = 1
				usr.hasheart1 = 1
				usr.FirstElement = "Suiton"
				usr.hasmainelement = 1
				usr.hassubelement = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Jiongu"
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.demonpicked=1
				usr.Aburame=0
				usr.Akimichi = 0
				usr.icon = 'kakuzu base.dmi'
				usr.Oicon = 'kakuzu base.dmi'
				usr.view = 6
				var/obj/KakuzuMask/R = new/obj/KakuzuMask
				R.loc = usr
				var/obj/KakuzuSuit/S = new/obj/KakuzuSuit
				S.loc = usr
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/choosescreen
	icon = 'nsblogin2.bmp'
	density = 1

turf/KAGUYA

	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Kaguya?", "Kaguya") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Kaguya clan!"
				usr.Kaguya=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.chosen = 1
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.KimmimaroCS=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/KimmimaroCursedSeal
				var/obj/KaguyaClothes/R = new/obj/KaguyaClothes
				R.loc = usr
				usr.Oicon='kaguya base.dmi'
				usr.icon='kaguya base.dmi'
				usr.random = rand(1,4)
				if(usr:random == 1)
					usr.Clan = "Kaguya (Diseased)"
				if(usr:random == 2)
					usr.Clan = "Kaguya"
				if(usr:random == 3)
					usr.Clan = "Kaguya"
				if(usr:random == 4)
					usr.Clan = "Kaguya"
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return



turf/Hyuuga
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Hyuuga?", "Hyuuga") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Hyuuga clan!"
				usr.Hyuga=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.view = 6
				usr.random = rand(1,4)
				if(usr:random == 1)
					usr.Clan = "Hyuuga (Main-Branch)"
					usr.Oicon='hyuga main branch base.dmi'
					usr.icon='hyuga main branch base.dmi'
				if(usr:random == 2)
					usr.Clan = "Hyuuga (Sub-Branch)"
					usr.Oicon='Base white.dmi'
					usr.icon='Base white.dmi'
				if(usr:random == 3)
					usr.Clan = "Hyuuga (Sub-Branch)"
					usr.Oicon='Base white.dmi'
					usr.icon='Base white.dmi'
				if(usr:random == 4)
					usr.Clan = "Hyuuga (Sub-Branch)"
					usr.Oicon='Base white.dmi'
					usr.icon='Base white.dmi'
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Uzumaki
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Uzumaki?", "Uzumaki") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Uzumaki clan!"
				usr.Hyuga=0
				usr.Uzumaki=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Uzumaki"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kyuubi=1
				usr.SecondElement = "Fuuton"
				usr.hassubelement = 1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DKyuubi
				var/obj/UzumakiShippudenSuit/R = new/obj/UzumakiShippudenSuit
				R.loc = usr
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

mob
	var
		Chakra=0
turf/Chakra
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be made of Chakra?", "Chakra") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Chakra clan!"
				usr.Hyuga=0
				usr.Uzumaki=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Chakra"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Chakra = 0
				usr.Akimichi = 0
				usr.Gobi=1
				usr.SecondElement = "Doton"
				usr.hassubelement = 1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DGobi
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
mob
	var
		Yotsuki=0
turf/Killerbee
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Killerbee?", "UKillerbee") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Yotsuki clan!"
				usr.Hyuga=0
				usr.Uzumaki=0
				usr.Yotsuki=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Yotsuki"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Hachibi=1
				usr.SecondElement = "Raiton"
				usr.hassubelement = 1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/DHachibi
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
mob/var
	chosen=0
turf/Lee
	density = 1

	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Lee Non-Clan?", "Lee") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Rock Lee Non-Clan!"
				usr.NonClan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Non-Clan"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.demonpicked=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Akimichi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Akimichi?", "Akimichi") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Akimichi clan!"
				usr.Akimichi=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Akimichi"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.chosen = 1
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Aburame
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Aburame?", "Aburame") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Aburame clan"
				usr.Aburame=1
				usr.Realplayer = 1
				usr.Konchuu = 10
				usr.human = 1
				usr.Clan ="Aburame"
				usr.Haku = 0
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Inuzuka
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Inuzuka?", "Inuzuka") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Inuzuka clan!"
				usr.Inuzuka=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Inuzuka"
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.chosen = 1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Nara
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Nara?", "Nara") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Nara clan!"
				usr.Nara=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Nara"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				var/obj/NaraOldSuit/A = new/obj/NaraOldSuit
				A.loc = usr
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
mob/var
	clany = 0
turf/Haku
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Haku?", "Haku") in list ("Yes","No"))
			if("Yes")
				usr<<"You now have inherited the bloodline of Haku!"
				usr.Haku=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Haku"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SecondElement = "Hyoton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Tenten
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Tenten?", "Tenten") in list ("Yes","No"))
			if("Yes")
				usr<<"You now have inherited the skills of Tenten!"
				usr.Haku=0
				usr.Tenten = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Tenten"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Momochi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Momochi?", "Momochi") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a pupil of Zabuza Momochi!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Momochi"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.demonpicked=1
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				var/obj/ZabuzasCleaver/S = new/obj/ZabuzasCleaver
				S.loc = usr
				usr.SecondElement = "Suiton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return
turf/Hoshigaki
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Hoshigaki?", "Momochi") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a pupil of Kisame Hoshigaki!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Hoshigaki = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Hoshigaki"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.demonpicked=1
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				var/obj/KisamesCleaver/S = new/obj/KisamesCleaver
				S.loc = usr
				usr.SecondElement = "Suiton"
				usr.hassubelement = 1
				usr.Oicon='kisame base.dmi'
				usr.icon='kisame base.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Temari
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Temari?", "Temari") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a controller of the wind!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Temari"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.SecondElement = "Fuuton"
				usr.hassubelement = 1
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				var/obj/TemariFan/S = new/obj/TemariFan
				S.loc = usr
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/SakonUkon
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Sakon/Ukon?", "Sakon/Ukon") in list ("Yes","No"))
			if("Yes")
				usr<<"You were born with a twin!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.SakonUkon = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Sakon/Ukon"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SakonCS=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/SakonCursedSeal
				usr.Oicon='sakon and ukon base.dmi'
				usr.icon='sakon and ukon base.dmi'
				usr.view = 6
				var/obj/SakonUkonSuit/S = new/obj/SakonUkonSuit
				S.loc = usr
				usr.loc = locate(89,374,3)
				usr<<"Pick your brothers name!"
				var/charactername = input("","Name") as text|null
				if(length(charactername) < 2)
					alert("Your name must be longer than 2 letters!")
					return
				if(length(charactername) > 20)
					alert("Your name can not be longer then 20 letters!")
				usr.brothersname="[html_encode(charactername)]"
			if("No")
				usr.clany = 0
				return

turf/Tayuya
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Tayuya?", "Tayuya") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of the Tayuya clan!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Tayuya"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.TayuyaCS=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/TayuyaCursedSeal
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				var/obj/SoundSuit/S = new/obj/SoundSuit
				S.loc = usr
				var/obj/TayuyaFlute/R = new/obj/TayuyaFlute
				R.loc = usr
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Jiroubou
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Jiroubou?", "Jiroubou") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of the Jiroubou clan!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Jiroubou"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.JiroubouCS=1
				usr.demonpicked=1
				var/obj/SoundSuit/S = new/obj/SoundSuit
				S.loc = usr
				usr.verbs += /mob/Demon/verb/JiroubouCursedSeal
				usr.SecondElement = "Doton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Kidomaru
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Kidomaru?", "Kidomaru") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of the Kidomaru clan!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Kidomaru = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Kidomaru"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.KidomaruCS=1
				usr.demonpicked=1
				var/obj/SoundSuit/S = new/obj/SoundSuit
				S.loc = usr
				usr.verbs += /mob/Demon/verb/KidomaruCursedSeal
				usr.Oicon='kidomaru base.dmi'
				usr.icon='kidomaru base.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Juugo
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Juugo?", "Juugo") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of the Juugo clan!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Kidomaru = 0
				usr.Juugo = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Juugo"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.HasJuugoCS=1
				usr.demonpicked=1
				usr.verbs += /mob/Demon/verb/JuugoCS1
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Yoroi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Akado Yoroi?", "Akado Yoroi") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Akado Yoroi!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Yoroi"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/ToadSage
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Toad Sage?", "Toad Sage") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Toad Sage!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Toad Sage"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Orochimaru
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a decendent of Orochimaru?", "Orochimaru") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Orochimaru!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Orochimaru = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Orochimaru"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				var/obj/SoundSuit/S = new/obj/SoundSuit
				S.loc = usr
				usr.Oicon='orochimaru base.dmi'
				usr.icon='orochimaru base.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Zetsu
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a decendent of Zetsu?", "Zetsu") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Zetsu!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Orochimaru = 0
				usr.Zetsu = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Zetsu"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='zetsu base.dmi'
				usr.icon='zetsu base.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Nadare
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Nadare?", "Nadare") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Nadare!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Nadare"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				var/obj/ChakraArmor/S = new/obj/ChakraArmor
				S.loc = usr
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Yuuhi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of Yuuhi?", "Yuuhi") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Yuuhi!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Yuuhi = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Yuuhi"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Gurin
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of Gurin?", "Gurin") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Gurin!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Yuuhi = 0
				usr.Gurin = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Gurin"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Fuuma
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of Fuuma?", "Fuuma") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Fuuma!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Yuuhi = 0
				usr.Gurin = 0
				usr.Fuuma = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Fuuma"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Sora
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Sora?", "Sora") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Sora!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Sora = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Sora"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SecondElement = "Fuuton"
				usr.hassubelement = 1
				usr.verbs += /mob/Demon/verb/DKyuubi
				usr.demonpicked=1
				var/obj/WeakSword/S = new/obj/WeakSword
				S.loc = usr
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Suigetsu
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Suigetsu?", "Suigetsu") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Suigetsu!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Sora = 0
				usr.Suigetsu = 1
				usr.MadeofWater = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Suigetsu"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.demonpicked=1
				var/obj/ZabuzasCleaver/S = new/obj/ZabuzasCleaver
				S.loc = usr
				usr.SecondElement = "Suiton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Karin
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Karin?", "Karin") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Karin!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Sora = 0
				usr.Suigetsu = 0
				usr.Karin = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Karin"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Amachi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Amachi?", "Amachi") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Amachi!"
				usr.Haku=0
				usr.Tenten = 0
				usr.Momochi = 0
				usr.Temari = 0
				usr.Tayuya = 0
				usr.Jiroubou = 0
				usr.Yoroi = 0
				usr.ToadSage = 0
				usr.Nadare = 0
				usr.Sora = 0
				usr.Suigetsu = 0
				usr.Karin = 0
				usr.Amachi = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Amachi"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SecondElement = "Suiton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Baki
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Baki?", "Baki") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Baki!"
				usr.Haku=0
				usr.Baki = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Baki"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SecondElement = "Fuuton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Fudou
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Fudou?", "Fudou") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Fudou!"
				usr.Haku=0
				usr.Baki = 0
				usr.Fudou = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Fudou"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SecondElement = "Doton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Fuka
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Fuka?", "Fuka") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Fuka!"
				usr.Haku=0
				usr.Baki = 0
				usr.Fudou = 0
				usr.Fuka = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Fuka"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Haruno
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Haruno?", "Haruno") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Haruno!"
				usr.Haku=0
				usr.Baki = 0
				usr.Fudou = 0
				usr.Haruno = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Haruno"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Oki
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Oki?", "Oki") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Oki!"
				usr.Haku=0
				usr.Baki = 0
				usr.Fudou = 0
				usr.Haruno = 0
				usr.Oki = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Oki"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.FirstElement = "Katon"
				usr.hasmainelement = 1
				usr.SecondElement = "Suiton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Sai
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Sai?", "Sai") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Sai!"
				usr.Haku=0
				usr.Baki = 0
				usr.Fudou = 0
				usr.Haruno = 0
				usr.Sai = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Sai"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Setsuna
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be a pupil of the Setsuna?", "Setsuna") in list ("Yes","No"))
			if("Yes")
				usr<<"You are born with the bloodline of Setsuna!"
				usr.Haku=0
				usr.Baki = 0
				usr.Fudou = 0
				usr.Haruno = 0
				usr.Setsuna = 1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Setsuna"
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.SecondElement = "Fuuton"
				usr.hassubelement = 1
				usr.Oicon='Base white.dmi'
				usr.icon='Base white.dmi'
				usr.view = 6
				usr.loc = locate(89,374,3)
			if("No")
				usr.clany = 0
				return

turf/Next_Page1
	density = 1
	Click()
		usr.loc = locate(127,374,3)

turf/Back_Page1
	density = 1
	Click()
		usr.loc = locate(110,374,3)

turf/Next_Page2
	density = 1
	Click()
		usr.loc = locate(144,374,3)

turf/Back_Page2
	density = 1
	Click()
		usr.loc = locate(127,374,3)
