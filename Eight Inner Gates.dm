atom/movable
	var
		shimon=0
		kyomon=0
		tomon=0
		sheimon=0
		keimon=0
		shomon=0
		kumon=0
		kaimon=0
		seimon=0

mob/Jutsu/verb/Gate1()
	set category="Taijutsu"
	set name="Kai-mon (Initial Gate)"
	if(!usr.kaimon)
		usr.kaimon=1
		oview(2)<<"[usr.name]: Kai-mon (Initial Gate)! UNLOCKED"
		usr<<"Gate #1: Open"
		sleep(10)
		flick('gates 1 activate.dmi',usr)
		usr.verbs+= new /mob/Jutsu/verb/Gate2
		usr.verbs+= new /mob/Jutsu/verb/CloseGates
		usr.verbs+= new /mob/Lee/verb/OmoteRenge
		usr.gate1 = 1
		usr.inspecialstate = 1
		usr.hasgate += 1
		usr.health-=usr.health/5
		if(usr.health<=0)
			usr.chakra=0
			usr.tai = usr.Mtai
			usr.shimon=0
			usr.kyomon=0
			usr.tomon=0
			usr.inspecialstate = 0
			usr.sheimon=0
			usr.gate1 = 0
			usr.gate3 = 0
			usr.keimon=0
			usr.shomon=0
			usr.kumon=0
			usr.icon = usr.Oicon
			usr.kaimon=0
			usr.seimon=0
			usr.overlays -= 'lotus.dmi'
			usr.verbs-= new /mob/Lee/verb/UraRenge
			usr.verbs-= new /mob/Lee/verb/OmoteRenge
			usr.verbs-= new /mob/Jutsu/verb/Gate2
			usr.verbs-= new /mob/Jutsu/verb/Gate3
			usr.verbs-= new /mob/Jutsu/verb/Gate4
			usr.verbs-= new /mob/Jutsu/verb/Gate5
			usr.verbs-= new /mob/Jutsu/verb/Gate6
			usr.verbs-= new /mob/Jutsu/verb/Gate7
			usr.verbs-= new /mob/Jutsu/verb/Gate8
			usr.verbs-= new /mob/Jutsu/verb/CloseGates
			usr.Death(usr)

mob/Jutsu/verb/Gate2()
	set category="Taijutsu"
	set name="Kyu-Mon (Heal Gate)"
	if(!usr.kumon&&usr.kaimon)
		usr.move=0
		usr.kumon=1
		usr.inspecialstate = 1
		usr<<"Gate #2: Open"
		oview(2)<<"[usr.name]: Kyu-Mon (Heal Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate3
		usr.health = usr.maxhealth
		usr.hasgate += 1
		if(usr.health<=0)
			usr.chakra=0
			usr.tai = usr.Mtai
			usr.shimon=0
			usr.kyomon=0
			usr.tomon=0
			usr.inspecialstate = 0
			usr.sheimon=0
			usr.keimon=0
			usr.gate1 = 0
			usr.gate3 = 0
			usr.shomon=0
			usr.icon = usr.Oicon
			usr.kumon=0
			usr.kaimon=0
			usr.seimon=0
			usr.overlays -= 'lotus.dmi'
			usr.verbs-= new /mob/Lee/verb/UraRenge
			usr.verbs-= new /mob/Lee/verb/OmoteRenge
			usr.verbs-= new /mob/Jutsu/verb/Gate2
			usr.verbs-= new /mob/Jutsu/verb/Gate3
			usr.verbs-= new /mob/Jutsu/verb/Gate4
			usr.verbs-= new /mob/Jutsu/verb/Gate5
			usr.verbs-= new /mob/Jutsu/verb/Gate6
			usr.verbs-= new /mob/Jutsu/verb/Gate7
			usr.verbs-= new /mob/Jutsu/verb/Gate8
			usr.verbs-= new /mob/Jutsu/verb/CloseGates
			usr.Death(usr)

mob/Jutsu/verb/Gate3()
	set category="Taijutsu"
	set name="Seimon (Life Gate)"
	if(usr.kumon&&!usr.seimon)
		usr.move=0
		usr.seimon=1
		usr.inspecialstate = 1
		usr<<"Gate #3: Open"
		usr.icon = 'gates.dmi'
		oview(2)<<"[usr.name]: Sei-Mon (Life Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate4
		usr.health = usr.health * (rand(2,3))
		usr.verbs+= new /mob/Lee/verb/UraRenge
		usr.hasgate += 1
		usr.gate3 = 1


mob/Jutsu/verb/Gate4()
	set category="Taijutsu"
	set name="Sho-Mon (Harm Gate)"
	if(usr.seimon&&!usr.shomon)
		usr.move=0
		usr.shomon=1
		usr.inspecialstate = 1
		usr<<"Gate #4: Open"
		flick('gates 4 activate.dmi',usr)
		oview(2)<<"[usr.name]: Sho-Mon (Harm Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate5
		usr.tai = usr.tai * (rand(2,3))
		usr.chakra = usr.chakra * (rand(2,3))
		usr.hasgate += 1



mob/Jutsu/verb/Gate5()
	set category="Taijutsu"
	set name="To-Mon (Limit Gate)"
	if(usr.shomon&&!usr.tomon)
		usr.move=0
		usr.tomon=1
		usr.inspecialstate = 1
		usr.overlays += 'lotus.dmi'
		usr<<"Gate #5: Open"
		oview(2)<<"[usr.name]: To-Mon (Limit Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate6
		usr.hasgate += 1

mob/Jutsu/verb/Gate6()
	set category="Taijutsu"
	set name="Kei-Mon (View Gate)"
	if(usr.tomon&&!usr.keimon)
		usr.move=0
		usr.keimon=1
		usr.inspecialstate = 1
		usr<<"Gate #6: Open"
		flick('gates 6 activate.dmi',usr)
		oview(2)<<"[usr.name]: Kei-Mon (View Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate7
		usr.hasgate += 1
		usr.tai = usr.tai * 2

mob/Jutsu/verb/Gate7()
	set category="Taijutsu"
	set name="Kyo-Mon (Wonder Gate)"
	if(usr.keimon&&!usr.kyomon)
		usr.move=0
		usr.kyomon=1
		usr.inspecialstate = 1
		usr<<"Gate #7: Open"
		flick('gates 7 activate.dmi',usr)
		oview(2)<<"[usr.name]: Kyo-Mon (Wonder Gate)! UNLOCKED"
		usr.verbs+= new /mob/Jutsu/verb/Gate8
		usr.hasgate += 1
		usr.chakra = usr.chakra * 2


mob/Jutsu/verb/Gate8()
	set category="Taijutsu"
	set name="Shi-Mon (Death Gate)"
	if(usr.kyomon&&!usr.shimon)
		usr.move=0
		usr.inspecialstate = 1
		usr<<"Gate #8: Open"
		usr.overlays+='lotus2.dmi'
		usr.shimon=1
		oview(2)<<"[usr.name]: GAHHHHHHHHHHHHHH!!!!!!!!!!!!!!!!!!!"
		oview(2)<<"[usr.name]: Shi-Mon (Death Gate)! UNLOCKED"
		usr.health = usr.health * 2
		usr.hasgate += 1
		sleep(600)
		usr.health=0
		if(usr.health<=0)
			usr.health=0
			usr.tai = usr.Mtai
			usr.chakra=0
			usr.shimon=0
			usr.kyomon=0
			usr.tomon=0
			usr.sheimon=0
			usr.keimon=0
			usr.shomon=0
			usr.inspecialstate = 0
			usr.kumon=0
			usr.gate1 = 0
			usr.gate3 = 0
			usr.kaimon=0
			usr.seimon=0
			usr.icon = usr.Oicon
			usr.overlays -= 'lotus.dmi'
			usr.overlays-='lotus2.dmi'
			usr.overlays-='gates.dmi'
			usr.verbs-= new /mob/Jutsu/verb/Gate2
			usr.verbs-= new /mob/Jutsu/verb/Gate3
			usr.verbs-= new /mob/Jutsu/verb/Gate4
			usr.verbs-= new /mob/Jutsu/verb/Gate5
			usr.verbs-= new /mob/Jutsu/verb/Gate6
			usr.verbs-= new /mob/Jutsu/verb/Gate7
			usr.verbs-= new /mob/Jutsu/verb/Gate8
			usr.verbs-= new /mob/Lee/verb/UraRenge
			usr.verbs-= new /mob/Lee/verb/OmoteRenge
			usr.verbs-= new /mob/Jutsu/verb/CloseGates
			usr.Death(usr)

mob/Jutsu/verb/CloseGates()
	set category="Taijutsu"
	set name="Close Gates"
	usr.icon_state=""
	usr.tai = usr.Mtai
	usr.chakra=0
	usr.shimon=0
	usr.kyomon=0
	usr.tomon=0
	usr.sheimon=0
	usr.keimon=0
	usr.gate1 = 0
	usr.inspecialstate = 0
	usr.gate3 = 0
	usr.shomon=0
	usr.kumon=0
	usr.kaimon=0
	usr.icon = usr.Oicon
	usr.overlays-='gates.dmi'
	usr.overlays-='lotus2.dmi'
	usr.overlays -= 'lotus.dmi'
	usr.seimon=0
	usr.verbs-= new /mob/Lee/verb/UraRenge
	usr.verbs-= new /mob/Lee/verb/OmoteRenge
	usr.verbs-= new /mob/Jutsu/verb/Gate2
	usr.verbs-= new /mob/Jutsu/verb/Gate3
	usr.verbs-= new /mob/Jutsu/verb/Gate4
	usr.verbs-= new /mob/Jutsu/verb/Gate5
	usr.verbs-= new /mob/Jutsu/verb/Gate6
	usr.verbs-= new /mob/Jutsu/verb/Gate7
	usr.verbs-= new /mob/Jutsu/verb/Gate8
	usr.verbs-= new /mob/Jutsu/verb/CloseGates
	usr<<"You Can't Move There Is Too Much Strain On Your Body...."
	usr.Frozen=1
	sleep(200)
	usr<<"You Start Feeling Movement Again!"
	usr.Frozen=0