	proc/UpdateInventory()
		// The inventory has two columns: The first is used to indicate wielded items,
		// the second to display and name the item.
//		var/item_count = 0

		// Set which cell in the inventory window to draw to, then output the item to it.
		winset(usr, "jutsutabs","inventoryg")
		usr << output("jutsutabs","inventoryg")

		// TODO: List wielded igtem first and give it special indicator.
		for(var/obj/O in src)
//			item_count++

			// Set which cell in the inventory window to draw to, then output the item to it.
			winset(usr, "jutsutabs","inventoryg")
			usr << output(O, "inventoryg")

		// In case there was more inventory previously, set the number of cells so no old info is left at the bottom.
		winset(usr, "jutsutabs","inventoryg")

jutsutabs

obj
	var/num = 0       // This var is used later to help set the icon state
	var/width = 15   // this is basically the number of icon states you have
	var/rangemax      // the range of the var that each tile of the meter will deal with
	var/rangemin
	var/num2 = 0       // This var is used later to help set the icon state
	var/width2 = 100   // this is basically the number of icon states you have
	var/rangemax2      // the range of the var that each tile of the meter will deal with
	var/rangemin2

obj
	var
		worn = 0
		have = 0
	Weights
		name = "Weights"
		icon = 'Weights.dmi'
		worn = 0
		price = 5000
		Click()

			if(src.worn)
				src.worn = 0
				usr.overlays -= 'Weights.dmi'//temp icon
				usr.Move_Delay = usr.Savedspeed
				usr.Weights = 0
				usr << "You remove the [src.name]."
				if(usr.Mountain&&usr.Frozen)
					usr<<"You can now climb the mountain..."
					usr.Frozen=0
				if(usr.onwater&&usr.Frozen)
					usr<<"You can now walk on water..."
					usr.Frozen=0
			else
				src.worn = 1
				usr.Savedspeed = usr.Move_Delay
				usr.overlays += 'Weights.dmi'
				usr << "You wear the [src.name]."
				usr.Weights = 1
		verb/Get()

			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"




obj/GT
	Genintest
	name = "Genin Test"
	icon = 'Test.dmi'
	verb
		TakeExam()
			set src in oview(1)
			set category = "Commands"
			set name = "Genin Test"
			if(usr.dir!=SOUTH)
				usr<<"Sorry you need to be turned to the test..."
				return
			if(!Genintime||Genintime==null)
				usr<<"Sorry there´s no Genin exam going at the moment..."
				return
			if(usr.rank=="Genin"||usr.rank=="Chuunin"||usr.rank=="Jounin"||usr.rank=="Kage"||usr.rank=="S-Rank")
				usr<<"Sorry you already have done the test and already passed..."
				return
			if(usr.Genintest)
				usr<<"Sorry you are already doing the test..."
				return
			if(usr.Geninmade)
				usr<<"Sorry you just made the test you can´t do it until this one finishes and another start..."
				return
			usr.Frozen=1
			usr.Genintest=1
			usr.score=1
			if(usr.cantest&&usr.rank=="Student")
				usr.cantest=0
				switch(input("Whats the lowest ninja rank?","Lowest rank",) in list("Academy Student","Genin","Chuunin","Jounin","Kage"))
					if("Genin")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What kind of jutsu is Bunshin No Jutsu?","Bunshin Type",) in list("Taijutsu","Genjutsu","Ninjutsu","Doujutsu"))
					if("Genjutsu")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What is the purpose of Taijutsu?","Taijutsu",) in list("Close range combat(hand to hand)","Long range fighting","To confuse or hurt the enemy mentally","To look cool"))
					if("Close range combat(hand to hand)")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What is usually the purpose of Ninjutsu?","Ninjutsu",) in list("Close range combat(hand to hand)","Long range fighting","To confuse or hurt the enemy mentally","To look cool"))
					if("Long range fighting")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What is usually the purpose of Genjutsu?","Ninjutsu",) in list("Close range combat(hand to hand)","Long range fighting","To confuse or hurt the enemy mentally","To look cool"))
					if("To confuse or hurt the enemy mentally")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What is the highest ninja rank","rank",) in list("Academy Student","Genin","Chuunin","Jounin","Kage"))
					if("Kage")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What are the Uchiha clan known for?","Uchiha",) in list("Sharingan","Byakugan","Their dogs","The ability to control their bones","Their size"))
					if("Sharingan")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What are the Hyuga clan known for?","Hyuga",) in list("Sharingan","Byakugan","Their dogs","The ability to control their bones","Their size"))
					if("Byakugan")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What are the Akimichi clan known for?","Akimichi",) in list("Sharingan","Byakugan","Their dogs","The ability to control their bones","Their size"))
					if("Their size")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What are the Kaguya clan known for?","Kaguya",) in list("Sharingan","Byakugan","Their dogs","The ability to control their bones","Their size"))
					if("The ability to control their bones")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What are the Inuzuka clan known for?","Inuzuka ",) in list("Sharingan","Byakugan","Their dogs","The ability to control their bones","Their size"))
					if("Their dogs")
						usr.score += 1
						if(usr.score >= 9)
							usr<<"Congratulations you have passed the genin exam and are now a genin!"
							usr.rank ="Genin"
							usr.testing=0
							usr.Frozen=0
							return
						else
							usr<<"You have failed the genin exam!Better luck next time."
							usr.testing=0
							usr.cantest=1
							usr.Frozen=0
							return
					else
						usr.score += 0
						if(usr.score >= 9)
							usr<<"Congratulations you have passed the genin exam and are now a genin!"
							usr.rank ="Genin"
							usr.cap = Gcap
							usr.testing=0
							usr.cantest=1
							usr.Frozen=0
							return
						else
							usr<<"You have failed the genin exam!Better luck next time."
							usr.testing=0
							usr.cantest=1
							usr.Frozen=0

			else
				usr<<"You must wait 15 minutes after takeing the test before you can take the genin exam again."
				return

obj
	Shoes
		name = "Shoes"
		icon = 'Cloths.dmi'
		price = 100
		worn = 0
		Click()

			if(!src.worn)
				src.worn=1
				usr.overlays += 'Cloths.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
			else
				src:worn = 0
				usr.overlays -= 'Cloths.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.overlays -= 'Cloths.dmi'
		verb/Get()

			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"
mob/var/shirtI
obj
	Shirt
		name = "Shirt"
		icon = 'shirt.dmi'
		price = 750
		worn = 0
		Click()

			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'shirt.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.overlays-= usr.shirtI
			else
				src:worn = 1
				var/shirtred = input("How much red do you want?") as num
				var/shirtblue = input("How much blue do you want?") as num
				var/shirtgreen = input("How much green do you want?") as num
				usr.shirtI = 'shirt.dmi'
				usr.shirtI += rgb(shirtred,shirtgreen,shirtblue)
				usr.rshirt = shirtred
				usr.gshirt = shirtgreen
				usr.bshirt = shirtblue
				usr.overlays += usr.shirtI
				usr.SI = usr.shirtI
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	Gloves
		name = "Gloves"
		icon = 'gloves.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'gloves.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.overlays += 'gloves.dmi'//temp iconr.x,usr.y-1,usr.z)
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	SakonUkonSuit
		name = "Sakon/Ukon Suit"
		icon = 'sakon and ukon suit.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'sakon and ukon suit.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.overlays += 'sakon and ukon suit.dmi'//temp icon
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	SoundSuit
		name = "Sound Suit"
		icon = 'Sound Suit.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Sound Suit.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.overlays += 'Sound Suit.dmi'//temp icon
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	TemariFan
		name = "Wind Fan"
		icon = 'temarifan2.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'temarifan.dmi'//temp icon
				usr.underlays -= 'temarifan2.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.overlays += 'temarifan.dmi'//temp icon
				usr.underlays += 'temarifan2.dmi'//temp icon
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	TayuyaFlute
		name = "Flute"
		icon = 'Flute.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Flute.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.wearingtayuyaflute = 0
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.wearingtayuyaflute = 1
				usr.overlays += 'Flute.dmi'//temp icon

		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	ChakraArmor
		name = "Chakra Armor"
		icon = 'Chakra Armor.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Chakra Armor.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.chakra = usr.Mchakra
				usr.verbs -= new /mob/ChakraArmor/verb/ChargeChakra()
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.verbs += new /mob/ChakraArmor/verb/ChargeChakra()
				usr.overlays += 'Chakra Armor.dmi'//temp icon

		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	ChakraArmor2
		name = "Ultimate Chakra Armor"
		icon = 'Chakra Armor2.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Chakra Armor2.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.chakra = usr.Mchakra
				usr.verbs -= new /mob/ChakraArmor/verb/ChargeChakra2()
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.verbs += new /mob/ChakraArmor/verb/ChargeChakra2()
				usr.overlays += 'Chakra Armor2.dmi'//temp icon

		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	Ninjamask
		name = "Ninja Mask"
		icon = 'ninjamask.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'ninjamask.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.overlays += 'ninjamask.dmi'//temp icon
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	TobiMask
		name = "Tobi Mask"
		icon = 'Tobimask.dmi'
		price = 100
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Tobimask.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.overlays += 'Tobimask.dmi'//temp icon
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"

obj
	UchihaOutfit
		name = "Uchiha Outfit"
		icon = 'SasukeOutfit.dmi'
		price = 250
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'SasukeOutfit.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'SasukeOutfit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a uchiha outfit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	UchihaWhiteTop
		name = "Uchiha White Top"
		icon = 'UchihaWhiteTop.dmi'
		price = 250
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'UchihaWhiteTop.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'UchihaWhiteTop.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a uchiha white top."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	UchihaCombatTop
		name = "Uchiha Combat Top"
		icon = 'UchihaCombatTop.dmi'
		price = 250
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'UchihaCombatTop.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'UchihaCombatTop.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a uchiha combat top."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	UchihaBlueBottom
		name = "Uchiha Pants"
		icon = 'UchihaBlueBottom.dmi'
		price = 250
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'UchihaBlueBottom.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'UchihaBlueBottom.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a uchiha pants."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	DeidaraSuit
		name = "Deidara Suit"
		icon = 'deidara suit.dmi'
		price = 250
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'deidara suit.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.verbs -= new /mob/Deidara/verb/Check_Clay()
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'deidara suit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.verbs += new /mob/Deidara/verb/Check_Clay()
		verb/Look()
			usr<<"This is a Deidara Suit."

obj
	ZabuzasCleaver
		name = "Executioner's Blade"
		icon = 'Zabuza sword.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Zabuza sword.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.swordequipped = 0
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Zabuza sword.dmi'
				usr << "You wear the [src.name]."
				usr.swordequipped = 1
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is Zabuza's Cleaver."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	KisamesCleaver
		name = "Shark Skin"
		icon = 'kisames blade.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'kisames blade.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.wearingkisamesword = 0
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				usr.swordequipped = 0
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'kisames blade.dmi'
				usr << "You wear the [src.name]."
				usr.wearingkisamesword = 1
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				usr.swordequipped = 1
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is Kisame's Cleaver."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	WeakSword
		name = "Weak Sword"
		icon = 'weak sword.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'weak sword.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				usr.swordequipped = 0
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'weak sword.dmi'
				usr << "You wear the [src.name]."
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				usr.swordequipped = 1
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is Kisame's Cleaver."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	BlueArmor
		name = "Blue Armor"
		icon = 'BlueArmor.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'BlueArmor.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'BlueArmor.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is Blue Armor."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	GreenArmor
		name = "Green Armor"
		icon = 'GreenArmor.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'GreenArmor.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'GreenArmor.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is Green Armor."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	RedArmor
		name = "Red Armor"
		icon = 'RedArmor.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'RedArmor.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'RedArmor.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is Red Armor."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	HatakeSuit
		name = "Hatake Suit"
		icon = 'Hatake Suit.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Hatake Suit.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Hatake Suit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Hatake Suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	HatakeTendo
		name = "Hatake Tendo"
		icon = 'White Fang Blade.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'White Fang Blade.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'White Fang Blade.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Hatake Tendo."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	MedicalMask
		name = "Medic Mask"
		icon = 'medicalmask.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'medicalmask.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'medicalmask.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a medical mask."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	MedicalTop
		name = "Medic Top"
		icon = 'medicaltop.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'medicaltop.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'medicaltop.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a medical top."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	MedicalPants
		name = "Medic Pants"
		icon = 'medicalpants.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'medicalpants.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'medicalpants.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"These are medical pants."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	NaraOldSuit
		name = "Nara Suit"
		icon = 'nara suit.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'nara suit.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'nara suit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a nara suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	UzumakiShippudenSuit
		name = "Uzumaki Shippuden Suit"
		icon = 'uzumaki clothes shippuden.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'uzumaki clothes shippuden.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'uzumaki clothes shippuden.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Uzumaki Shippuden Suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	Pants
		name = "Pants"
		icon = 'pants.dmi'
		price = 250
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'pants.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.overlays -= usr.Picon
			else
				src:worn = 1
				var/pantsred = input("How much red do you want?") as num
				var/pantsblue = input("How much blue do you want?") as num
				var/pantsgreen = input("How much green do you want?") as num
				var/pantsI = 'pants.dmi'
				pantsI += rgb(pantsred,pantsgreen,pantsblue)
				usr.rpants = pantsred
				usr.gpants = pantsgreen
				usr.bpants = pantsblue
				usr.overlays += pantsI
				usr.Picon = pantsI
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a shirt."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up some [src]"
obj
	EChuuninVest
		name = "Earth Chuunin Vest"
		icon = 'earthVest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'earthVest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'earthVest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	LChuuninVest
		name = "Lightning Chuunin Vest"
		icon = 'lightningVest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'lightningVest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'lightningVest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	GChuuninVest
		name = "Grass Chuunin Vest"
		icon = 'BrightGrass.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'BrightGrass.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'BrightGrass.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	WChuuninVest
		name = "Water Chuunin Vest"
		icon = 'waterVest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'waterVest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'waterVest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	RChuuninVest
		name = "Rain Chuunin Vest"
		icon = 'rainVest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'rainVest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'rainVest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	SChuuninVest
		name = "Sand Chuunin Vest"
		icon = 'sandvest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'sandvest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'sandvest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	SoundChuuninVest
		name = "Sound Chuunin Vest"
		icon = 'SoundVest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'SoundVest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'SoundVest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	ChuuninVest
		name = "Chuunin Vest"
		icon = 'Vest.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Vest.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Vest.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Shades
		name = "Shades"
		icon = 'shades.dmi'
		worn = 0
		price = 158
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'shades.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'shades.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official vest given to chuunins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	Headband
		name = "Head Band"
		worn = 0
		icon = 'headband.dmi'
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'headband.dmi'//temp icon
				usr.overlays -= 'kakashi style.dmi'
				usr.overlays -= 'bandastyle.dmi'
				usr.overlays -= 'neji style.dmi'
				usr.overlays -= 'neck style.dmi'
				usr.overlays -= 'shirt style.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.bandanat = 0
			else
				switch(input("What head band style would you like?","Headband style picker")in list("Regular","Kakashi","Neck","Neji","Shirt","Bandana style"))
					if("Regular")
						src.worn = 1
						usr.overlays += 'headband.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 1
					if("Kakashi")
						src.worn = 1
						usr.overlays += 'kakashi style.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 2
					if("Bandana style")
						src.worn = 1
						usr.overlays += 'bandastyle.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 3
					if("Neji")
						src.worn = 1
						usr.overlays += 'neji style.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 4
					if("Neck")
						src.worn = 1
						usr.overlays += 'neck style.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 5
					if("Shirt")
						src.worn = 1
						usr.overlays += 'shirt style.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 6
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	hair
		layer = FLOAT_LAYER - 2
obj
	Jouninsuit
		name = "Jounin suit"
		icon = 'JouninS.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'JouninS.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'JouninS.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a official suit given to Jounins."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	Nagashi_Katana
		name = "Nagashi Katana"
		icon = 'shippuden sasukes holder with katana.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'shippuden sasukes holder with katana.dmi'//temp icon
				usr.verbs -= new /mob/rai/verb/Raikyuu
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'shippuden sasukes holder with katana.dmi'
				usr.verbs += new /mob/rai/verb/Raikyuu
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Nagashi Katana for Uchihas."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	CaptainsRope
		name = "Captains Rope"
		icon = 'CaptainsRobe.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'CaptainsRobe.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'CaptainsRobe.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Captains Robe."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	AKAH
		name = "Akatsuki Hat"
		icon = 'AKAH.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'AKAH.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'AKAH.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Akatsuki Hat."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	AKAS
		name = "Akatsuki Suit"
		worn = 0
		icon = 'AKAS.dmi'
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'AKAS.dmi'//temp icon
				usr.overlays -= 'AKAS2.dmi'
				usr.overlays -= 'AKAS3.dmi'
				usr.overlays -= 'AKAS4.dmi'
				usr.overlays -= 'AKAS5.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.bandanat = 0
			else
				switch(input("What akatsuki suit style would you like?","Akatsuki suit style picker")in list("Normal","Ripped","Coller Open","Open","No Sleaves"))
					if("Normal")
						src.worn = 1
						usr.overlays += 'AKAS.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 1
					if("Ripped")
						src.worn = 1
						usr.overlays += 'AKAS2.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 2
					if("Coller Open")
						src.worn = 1
						usr.overlays += 'AKAS3.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 3
					if("Open")
						src.worn = 1
						usr.overlays += 'AKAS4.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 4
					if("No Sleaves")
						src.worn = 1
						usr.overlays += 'AKAS5.dmi'
						usr << "You wear the [src.name]."
						src.suffix = "Equipped"
						usr.bandanat = 5
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	projc
		Kunai
			name = "Kunai"
			icon = 'kunai.dmi'

obj
	SpawnFourS
		name = "Spawn Four Suit"
		icon = 'spawn 4 suit.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'spawn 4 suit.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'spawn 4 suit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Spawn Four suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	GasMask
		name = "Gas Mask"
		icon = 'gas mask.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'gas mask.dmi'//temp icon
				usr << "You remove the [src.name]."
				usr.ga_eq = 0
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'gas mask.dmi'
				usr.ga_eq = 1
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a gas mask."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	KakuzuSuit
		name = "Kakuzu Suit"
		icon = 'kakuzu clothes.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'kakuzu clothes.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'kakuzu clothes.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is kakuzu clothes."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	KakuzuMask
		name = "Kakuzu Mask"
		icon = 'kakuzu mask.dmi'
		worn = 0
		price = 2000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'kakuzu mask.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'kakuzu mask.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a kakuzu mask."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	ChakraCard
		name = "Chakra Card"
		icon = 'chakra card.dmi'
		worn = 0
		Click()
			usr.MainElementCheck()
			usr.hasmainelement = 1
			usr.SaveK()
			del(src)
		verb/Look()
			usr<<"This is a Chakra Card."

obj
	SoundS
		name = "Sound Suit"
		icon = 'SoundS.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'SoundS.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'SoundS.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a Sound suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	HidanScythe
		name = "3-Bladed Scythe"
		icon = 'Scythe.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Scythe.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				usr.wearingscythe = 0
				usr.swordequipped = 0
			else
				src:worn = 1
				usr.overlays += 'Scythe.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				usr.swordequipped = 0
				usr.wearingscythe = 1
		verb/Look()
			usr<<"This is a 3-Bladed Scythe."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	HidanScytheNG
		name = "Neon Green 3-Bladed Scythe"
		icon = 'Scythe NG.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Scythe NG.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				usr.wearingscythe = 0
				usr.swordequipped = 0
			else
				src:worn = 1
				usr.overlays += 'Scythe NG.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				usr.swordequipped = 0
				usr.wearingscythe = 1
		verb/Look()
			usr<<"This is a Neon Green 3-Bladed Scythe."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	Ramen
		name = "Ramen"
		icon = 'things.dmi'
		icon_state="ramen"
		density=1
		verb
			BuyRamen()
				set src in oview(2)
				set category = "Ramen"
				set name="Eat Ramen"
				if(!usr.Weights&&usr.health < usr.maxhealth&&usr.eatin<=3)
					usr << "You eat the ramen and feel refreshed!"
					usr.health=usr.maxhealth
					usr.chakra=usr.Mchakra
					usr.eatin += 1
					RAMEN
					if(usr.eatin>=1)
						usr.eatin -= 1
						goto RAMEN
					return
				else
					usr<<"You must wait to eat again!"
mob/var/tmp/drunk=0
obj
	Sake
		name = "Sake"
		icon = 'things.dmi'
		icon_state="sake"
		density=1
		verb
			DrinkSake()
				set src in oview(2)
				set category = "Sake"
				set name="Drink Sake"
				if(usr.health < usr.maxhealth&&usr.eatin<=3)
					usr<<"You drink some Sake"
					usr.health += 50
					usr.drunk=1
					usr.eatin += 1
					usr<<"You begin to feel relaxed and dazed"
					sleep(350)
					usr<<"The Sake wears off"
					usr.drunk=0
					DRINKSAKE
					if(usr.eatin>=1)
						usr.eatin -= 1
						goto DRINKSAKE
					return
				else
					usr<<"You must wait to drink again!"
obj
	Soup
		name = "Vegetable Soup"
		icon = 'things.dmi'
		icon_state="veggies"
		density=1
		verb
			BuyVegetableSoup()
				set src in oview(2)
				set category = "Vegetable Soup"
				set name="Eat Vegetable Soup"
				if(!usr.Weights&&usr.health < usr.maxhealth&&usr.eatin<=3)
					usr << "You eat the vegetable soup and feel refreshed!"
					usr.calories += 150
					usr.eatin += 1
					VEGESOUP
					if(usr.eatin>=1)
						usr.eatin -= 1
						goto VEGESOUP
					return
				else
					usr<<"You must wait to eat again!"
obj
	Ranbu
		name = "Red ANBU mask"
		icon = 'Ranbu.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Ranbu.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Ranbu.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the ANBU captains mask."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	anbuC
		name = "ANBU Suit"
		icon = 'anbu cloak.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'anbu cloak.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'anbu cloak.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the ANBU captains suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	anbuCNG
		name = "Neon Green ANBU Suit"
		icon = 'ANBU cloak NG.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'ANBU cloak NG.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'ANBU cloak NG.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Neon Green ANBU captains suit."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"


obj
	ShinoS
		name = "Coat"
		icon = 'ShinoS.dmi'
		worn = 0
		price = 750
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'ShinoS.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'ShinoS.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is coat."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj/var/tmp/tagset=0
obj
	ExplodingTag
		name = "Exploding Tag"
		icon = 'explodingtag.dmi'
		worn = 0
		price = 1000
		New()
			..()
			spawn()
				src.CheckAmount()
		proc
			CheckAmount()
				src.name= "[oname] ([src.ammount])"
		verb
			Look()
				usr<<"This is an Exploding Tag."
			Get()
				set src in oview(1)
				if(src.tagset)
					usr<<"Its been Set already"
					return
				else
					usr<<"You picked up an [src]"
					var/counter=0
					for(var/obj/ExplodingTag/O in usr.contents)
						counter+=1
					if(counter<=0)
						Move(usr)
					else
						for(var/obj/ExplodingTag/O in usr.contents)
							O.ammount+=src.ammount
							O.name= "[O.name] ([O.ammount])"
							del(src)
			Set_Tag(mob/M in view(3))
				if(usr.firing)
					usr<<"You can't do this right now"
					return
				if(!src.tagset)
					var/obj/ExplodingTag/B = new/obj/ExplodingTag
					B.loc = M.loc
					B.ammount-=1
					B.Gowner=usr
					B.tagset=1
					B.icon_state="fire"
					usr.verbs+= new /mob/tag/verb/Explode
					for(var/obj/ExplodingTag/O in usr.contents)
						O.ammount-=1
						if(O.ammount<=0)
							del(O)
						else
							src.name="[O.oname] ([O.ammount])"


mob/tag
	verb
		Explode(mob/M in view(5))
			set category = "Exploding Tag"
			for(var/obj/ExplodingTag/T in view(10))
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(T.Gowner==usr&&T.tagset)
					flick("explode",T)
					view(T)<<"[usr]'s Tag explodes!"
					var/damage=usr.nin*3
					sleep(5)
					del(T)
					M<<"You have been hit by [usr]'s exploding tag for [damage] damage!"
					usr<<"You hit [M] with your exploding tag for [damage] damage!"
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
					for(var/mob/npcs/Bunshin/B in oview(3,T))
						flick("smoke2",B)
						sleep(4)
						del(B)
			usr.verbs-= new /mob/tag/verb/Explode
			usr.verbs-= new /mob/tag/verb/Explode


obj/var/oname=""
obj
	Shuriken
		name = "Shuriken"
		icon = 'shuriken.dmi'
		worn = 0
		density=1
		oname="Shuriken"
		price = 50
		New()
			..()
			spawn()
				src.CheckAmount()
		proc
			CheckAmount()
				src.name= "[oname] ([src.ammount])"
		verb
			Look()
				usr<<"This is a standard Shuriken."
			Get()
				set src in oview(1)
				usr<<"You picked up [src]"
				var/counter=0
				for(var/obj/Shuriken/O in usr.contents)
					counter+=1
				if(counter<=0)
					Move(usr)
				else
					for(var/obj/Shuriken/O in usr.contents)
						O.ammount+=src.ammount
						O.name= "[O.name] ([O.ammount])"
						del(src)
			Throw()
				if(usr.firing)
					return
				if(usr.weaponthrow)
					return
				var/obj/Shuriken/L = new()
				L.loc=usr.loc
				usr.weaponthrow=1
				L.tai=usr.tai
				L.dir = usr.dir
				L.Move_Delay=1.5
				L.Gowner=usr
				walk(L,usr.dir)
				for(var/obj/Shuriken/O in usr.contents)
					O.ammount-=1
					if(O.ammount<=0)
						del(O)
					else
						src.name="[O.oname] ([O.ammount])"
				sleep(8)
				usr.weaponthrow=0
				sleep(30)
		Bump(A)
			var/mob/O = src.Gowner
			if(istype(A,/obj/Log))
				for(var/obj/Log/L in oview(3,O))
					if(L)
						O<<"You cannot be that close to the log"
						O.weaponthrow=0
						del(src)
						return
				O.random=rand(1,5)
				if(O.random==1)
					O.taiexp+=rand(1,4)
					O.taiup()
				if(O.random==3)
					O.ninexp+=rand(1,4)
					O.ninup()
				if(O.random==2)
					O.random=rand(1,25)
					if(O.random==5)
						O.Mnin+=1
						O.nin+=1
						usr<<"<font color=blue>Your Ninjutsu has increased!"
					if(O.random==1)
						O.Mtai+=1
						O.tai+=1
						usr<<"<font color=blue>Your Taijutsu has increased!"
					if(O.random==9)
						O.random=rand(1,3)
						if(O.random==2)
							usr<<"Your shuriken skill increases!"
							usr.shurikenskill+=1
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
				var/damage = round(src.tai)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by [O]'s Shuriken for [damage] damage!!"
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	Kageshuriken
		icon='kageshuriken.dmi'
		density=1
		Bump(A)
			var/mob/O = src.Gowner
			if(istype(A,/obj/Log))
				for(var/obj/Log/L in oview(3,O))
					if(L)
						O<<"You cannot be that close to the log"
						O.weaponthrow=0
						del(src)
						return
				O.random=rand(1,5)
				if(O.random==1)
					O.taiexp+=rand(1,4)
					O.taiup()
				if(O.random==3)
					O.ninexp+=rand(1,4)
					O.ninup()
				if(O.random==2)
					O.random=rand(1,25)
					if(O.random==5)
						O.Mnin+=1
						O.nin+=1
						O<<"<font color=blue>Your Ninjutsu has increased!"
					if(O.random==1)
						O.Mtai+=1
						O.tai+=1
						O<<"<font color=blue>Your Taijutsu has increased!"
					if(O.random==9)
						O.random=rand(1,3)
						if(O.random==2)
							O<<"Your shuriken skill increases!"
							O.shurikenskill+=1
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
				var/damage = round(src.tai)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by [O]'s Kage Shuriken for [damage] damage!!"
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/var/tmp/weaponthrow=0
obj/var/ammount=0
obj
	kunai
		name = "Kunai"
		icon = 'kunai.dmi'
		worn = 0
		price = 2000
		density=1
		ammount=1
		oname="Kunai"
		New()
			..()
			spawn()
				src.CheckAmount()
		proc
			CheckAmount()
				src.name= "[oname] ([src.ammount])"
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= 'kunai.dmi'
					usr.overlays -= 'kunai.dmi'
					usr << "You remove the [src.name]."
					src.suffix = ""
					usr.swordD = 0
				else
					src.worn = 1
					usr.overlays += 'kunai.dmi'
					usr << "You wear the [src.name]."
					src.suffix = "Equipped"
					usr.swordD = 100
			Look()
				usr<<"This a standard Kunai."
			Get()
				set src in oview(1)
				usr<<"You picked up a [src]"
				usr.kunai+=1
				src.icon_state=""
				var/counter=0
				for(var/obj/kunai/O in usr.contents)
					counter+=1
				if(counter<=0)
					Move(usr)
				else
					for(var/obj/kunai/O in usr.contents)
						O.ammount+=src.ammount
						O.name= "[O.name] ([O.ammount])"
						del(src)
			Throw()
				if(usr.firing)
					return
				if(usr.weaponthrow)
					return
				var/obj/Shuriken/L = new()
				L.loc=usr.loc
				usr.weaponthrow=1
				L.tai=usr.tai
				L.dir = usr.dir
				L.Move_Delay=1.5
				L.Gowner=usr
				walk(L,usr.dir)
				for(var/obj/kunai/O in usr.contents)
					O.ammount-=1
					if(O.ammount<=0)
						del(O)
					else
						src.name="[O.oname] ([O.ammount])"
				sleep(8)
				usr.weaponthrow=0
				sleep(30)
		Bump(A)
			var/mob/O = src.Gowner
			if(istype(A,/obj/Log))
				for(var/obj/Log/L in oview(3,O))
					if(L)
						O<<"You cannot be that close to the log"
						O.weaponthrow=0
						del(src)
						return
				O.random=rand(1,5)
				if(O.random==1)
					O.taiexp+=rand(1,4)
					O.taiup()
				if(O.random==3)
					O.ninexp+=rand(1,4)
					O.ninup()
				if(O.random==2)
					O.random=rand(1,25)
					if(O.random==5)
						O.Mnin+=1
						O.nin+=1
						O<<"<font color=blue>Your Ninjutsu has increased!"
					if(O.random==1)
						O.Mtai+=1
						O.tai+=1
						O<<"<font color=blue>Your Taijutsu has increased!"
					if(O.random==9)
						O.random=rand(1,3)
						if(O.random==2)
							O<<"Your shuriken skill increases!"
							O.shurikenskill+=1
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
				var/damage = round(src.tai)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by [O]'s Shuriken for [damage] damage!!"
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	Senbon
		name = "Senbon"
		icon = 'Senbon.dmi'
		worn = 0
		price = 2000
		density=1
		ammount=1
		oname="Senbon"
		New()
			..()
			spawn()
				src.CheckAmount()
		proc
			CheckAmount()
				src.name= "[oname] ([src.ammount])"
		verb
			Look()
				usr<<"This a standard Senbon."
			Get()
				set src in oview(1)
				usr<<"You picked up a [src]"
				usr.senbon+=1
				src.icon_state=""
				var/counter=0
				for(var/obj/Senbon/O in usr.contents)
					counter+=1
				if(counter<=0)
					Move(usr)
				else
					for(var/obj/Senbon/O in usr.contents)
						O.ammount+=src.ammount
						O.name= "[O.name] ([O.ammount])"
						del(src)
			Throw()
				if(usr.firing)
					return
				if(usr.weaponthrow)
					return
				var/obj/Shuriken/L = new()
				L.loc=usr.loc
				usr.weaponthrow=1
				L.tai=usr.tai
				L.dir = usr.dir
				L.Move_Delay=1.5
				L.Gowner=usr
				walk(L,usr.dir)
				for(var/obj/Senbon/O in usr.contents)
					O.ammount-=1
					if(O.ammount<=0)
						del(O)
					else
						src.name="[O.oname] ([O.ammount])"
				sleep(8)
				usr.weaponthrow=0
				sleep(30)
		Bump(A)
			var/mob/O = src.Gowner
			if(istype(A,/obj/Log))
				for(var/obj/Log/L in oview(3,O))
					if(L)
						O<<"You cannot be that close to the log"
						O.weaponthrow=0
						del(src)
						return
				O.random=rand(1,5)
				if(O.random==1)
					O.taiexp+=rand(1,4)
					O.taiup()
				if(O.random==3)
					O.ninexp+=rand(1,4)
					O.ninup()
				if(O.random==2)
					O.random=rand(1,25)
					if(O.random==5)
						O.Mnin+=1
						O.nin+=1
						O<<"<font color=blue>Your Ninjutsu has increased!"
					if(O.random==1)
						O.Mtai+=1
						O.tai+=1
						O<<"<font color=blue>Your Taijutsu has increased!"
					if(O.random==9)
						O.random=rand(1,3)
						if(O.random==2)
							O<<"Your shuriken skill increases!"
							O.shurikenskill+=1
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
				var/damage = round(src.tai)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by [O]'s Senbon for [damage] damage!!"
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	Zabuzasword
		name = "Kubikiri Houcho"
		icon = 'Zabuza sword.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Zabuza sword.dmi'
				usr << "You remove the [src.name]."
				usr.swordequipped = 0
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				src.suffix = ""
				usr.swordD = 0
			else
				src:worn = 1
				usr.overlays += 'Zabuza sword.dmi'
				usr << "You wear the [src.name]."
				usr.swordequipped = 1
				src.suffix = "Equipped"
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				usr.swordD = 200
		verb/Look()
			usr<<"This is the sword that zabuza uses."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	PurpleCleaver
		name = "Purple Cleaver"
		icon = 'Purple Cleaver.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Purple Cleaver.dmi'
				usr << "You remove the [src.name]."
				usr.swordequipped = 0
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 1
				usr.medicalstyle = 0
				src.suffix = ""
				usr.swordD = 0
			else
				src:worn = 1
				usr.overlays += 'Purple Cleaver.dmi'
				usr << "You wear the [src.name]."
				usr.swordequipped = 1
				src.suffix = "Equipped"
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				usr.swordD = 200
		verb/Look()
			usr<<"This is a Purple Cleaver."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	KaguyaClothes
		name = "Kaguya Clothes"
		icon = 'Kaguya Clothes.dmi'
		price = 300
		worn = 0
		Click()
			if(src.worn)
				src:worn = 0
				usr.overlays -= 'Kaguya Clothes.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Kaguya Clothes.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a kaguya suit."

obj
	Sphere
		icon = 'SandSphere.dmi'
		layer = 999
obj
	Gourd
		name = "Sand Gourd"
		icon = 'gourd show.dmi'
		price = 300
		worn = 0
		Click()
			if(src.worn)
				src:worn = 0
				usr.overlays -= 'Gord.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Gord.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a gourd filled with sand."

obj
	GaaraKaruson
		name = "Gaara Karuson"
		icon = 'SandKaruson.dmi'
		price = 300
		worn = 0
		Click()
			if(src.worn)
				src:worn = 0
				usr.overlays -= 'SandKaruson.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'SandKaruson.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is a gourd filled with sand."

obj
	Ganbu
		name = "Green ANBU Mask"
		icon = 'Ganbu.dmi'
		worn = 0
		Click()
			if(src.worn)
				src:worn = 0
				usr.overlays -= 'Ganbu.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Ganbu.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the ANBU Green Mask."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"
obj
	Banbu
		name = "Blue ANBU Mask"
		icon = 'Banbu.dmi'
		worn = 0
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'Banbu.dmi'//temp icon
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'Banbu.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the ANBU Blue Mask."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"
obj
	tchat
		icon='menus.dmi'
		icon_state="Chat"
		screen_loc="1,4"
		Click()
			switch(input("Whats the chat system you want?", text) in list("World","Say","None"))
				if("World")
					usr.talk="world"
					alert("Your Chat System changed to <<World>>...")
				if("Say")
					usr.talk="say"
					alert("Your Chat System changed to <<Say>>...")
				if("None")
					usr.talk=0
					alert("You turned off your Chat System...")
obj
	trest
		icon='menus.dmi'
		icon_state="Rest"
		screen_loc="1,6"
		Click()
			if(usr.resting)
				usr.resting=0
				usr<<"You stop resting..."
				usr.Frozen = 0
				usr.icon_state = ""
				return
			else
				if(usr.health == usr.maxhealth && usr.chakra == usr.Mchakra)
					usr<<"You don´t need to Rest..."
					return
				if(usr.meditating||usr.onwater)
					return
				usr<<"You begin to Rest..."
				usr.resting=1
				usr.Frozen = 1
				usr.rest()
obj
	tsave
		icon='menus.dmi'
		icon_state="save"
		screen_loc="1,5"
		Click()
			usr.SaveK()
obj
	meditate
		icon='meditate.dmi'
		icon_state=""
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////




//////////////////////////////////////////////////////////////////////////////////////////////////////////



obj
	Hokagesuit
		name = "Hokage Suit"
		icon = 'hokagesuit.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'hokagesuit.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'hokagesuit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Hokage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Raikagesuit
		name = "Raikage Suit"
		icon = 'raikagesuit.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'raikagesuit.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'raikagesuit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Raikage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Kazekagesuit
		name = "Kazekage Suit"
		icon = 'kazekagesuit.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'kazekagesuit.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'kazekagesuit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Kazekage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Mizukagesuit
		name = "Mizukage Suit"
		icon = 'mizukagesuit.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'mizukagesuit.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'mizukagesuit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Mizukage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"



obj
	Hokagehat
		name = "Hokage hat"
		icon = 'hokagehat.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'hokagehat.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'hokagehat.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Hat that is Worn by the Hokage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Raikagehat
		name = "Raikage hat"
		icon = 'raikagehat.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'raikagehat.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'raikagehat.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Hat that is Worn by the Raikage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Kazekagehat
		name = "Kazekage hat"
		icon = 'kazekagehat.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'kazekagehat.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'kazekagehat.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Hat that is Worn by the Kazekage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	Mizukagehat
		name = "Mizukage hat"
		icon = 'mizukagehat.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'mizukagehat.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'mizukagehat.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Mizukage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"

obj
	tsuchikagesuit
		name = "Tsuchikage Suit"
		icon = 'tsuchikagesuit.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'tsuchikagesuit.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'tsuchikagesuit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Tsuchikage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"
obj
	tsuchikagehat
		name = "Tsuchikage Hat"
		icon = 'tsuchikageH.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'tsuchikageH.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'tsuchikageH.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Hat that is Worn by the Tsuchikage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"


obj
	Amekagehat
		name = "Amekage hat"
		icon = 'amekagehat.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'amekagehat.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'amekagehat.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Hat that is Worn by the Amekage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"



obj
	Amekagesuit
		name = "Amekage Suit"
		icon = 'amekagesuit.dmi'
		worn = 0
		price = 10000
		Click()
			if(src.worn == 1)
				src:worn = 0
				usr.overlays -= 'amekagesuit.dmi'
				usr << "You remove the [src.name]."
				src.suffix = ""
			else
				src:worn = 1
				usr.overlays += 'amekagesuit.dmi'
				usr << "You wear the [src.name]."
				src.suffix = "Equipped"
		verb/Look()
			usr<<"This is the Robe that is Worn by the Amekage."
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up a [src]"








