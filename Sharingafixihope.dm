mob/uchiha
	verb
		Sharingan() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Sharingan"
			if(!usr.shari&&usr.sharingan1&&!usr.ST) // If the mob's firing var is one...
				usr.overlays += /obj/Sharingan1_1
				usr.overlays += /obj/Sharingan1_2
				usr.icon = 'sharingan.dmi'
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>S</FONT><FONT COLOR=#a0050f>h</FONT><FONT COLOR=#b40b1f>a</FONT><FONT COLOR=#c9102e>r</FONT><FONT COLOR=#dc143c>i</FONT><FONT COLOR=#ca1131>n</FONT><FONT COLOR=#b80d25>g</FONT><FONT COLOR=#a50818>a</FONT><FONT COLOR=#93040c>n</FONT><FONT COLOR=#800000>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Stage 1 Sharingan","chat")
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
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>S</FONT><FONT COLOR=#a0050f>h</FONT><FONT COLOR=#b40b1f>a</FONT><FONT COLOR=#c9102e>r</FONT><FONT COLOR=#dc143c>i</FONT><FONT COLOR=#ca1131>n</FONT><FONT COLOR=#b80d25>g</FONT><FONT COLOR=#a50818>a</FONT><FONT COLOR=#93040c>n</FONT><FONT COLOR=#800000>!</FONT>","chat")
				view()<<output("[usr]'s pupils dialate to form Stage 2 Sharingan","chat")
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
				if(usr.Mnin>=1000&&usr.Mgen>=700&&usr.Suses>=100)
					usr.sharingan3=0
					usr.mangekyou=1
				return
			if(!usr.shari&&usr.mangekyou&&!usr.ST&&usr.goingmange&&usr.MangekyouBrother)
				usr.overlays += /obj/MangekyouBrother1
				usr.overlays += /obj/MangekyouBrother2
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
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchi/verb/Counter
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/MangekyouBrother1
				usr.overlays -= /obj/MangekyouBrother2
				usr.overlays -= /obj/MangekyouBrother1
				usr.overlays -= /obj/MangekyouBrother2
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=64)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=85)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=108)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=132)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=165)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=178)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=198)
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
				if(usr.blindnessing >=207)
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
				if(usr.blindnessing >=231)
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
				if(usr.blindnessing >=256)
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
				if(usr.blindnessing >=287)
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
				if(usr.blindnessing >=298)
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
			if(!usr.shari&&usr.mangekyou&&!usr.ST&&usr.goingmange&&usr.MangekyouSasuke)
				usr.overlays += /obj/MangekyouSasuke1
				usr.overlays += /obj/MangekyouSasuke2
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
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchi/verb/Counter
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/MangekyouSasuke1
				usr.overlays -= /obj/MangekyouSasuke2
				usr.overlays -= /obj/MangekyouSasuke1
				usr.overlays -= /obj/MangekyouSasuke2
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=64)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=85)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=108)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=132)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=165)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=178)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=198)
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
				if(usr.blindnessing >=207)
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
				if(usr.blindnessing >=231)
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
				if(usr.blindnessing >=256)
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
				if(usr.blindnessing >=287)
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
				if(usr.blindnessing >=298)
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
			if(!usr.shari&&usr.mangekyou&&!usr.ST&&usr.goingmange&&usr.MangekyouMadara)
				usr.overlays += /obj/MangekyouMadara1
				usr.overlays += /obj/MangekyouMadara2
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
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchiha/verb/Utakata
				usr.verbs += /mob/uchi/verb/Counter
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/MangekyouMadara1
				usr.overlays -= /obj/MangekyouMadara2
				usr.overlays -= /obj/MangekyouMadara1
				usr.overlays -= /obj/MangekyouMadara2
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=64)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=85)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=108)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=132)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=165)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=178)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=198)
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
				if(usr.blindnessing >=207)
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
				if(usr.blindnessing >=231)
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
				if(usr.blindnessing >=256)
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
				if(usr.blindnessing >=287)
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
				if(usr.blindnessing >=298)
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
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=64)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=85)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=108)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=132)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=165)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=178)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=198)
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
				if(usr.blindnessing >=207)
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
				if(usr.blindnessing >=231)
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
				if(usr.blindnessing >=256)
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
				if(usr.blindnessing >=287)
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
				if(usr.blindnessing >=298)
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
			if(!usr.shari&&usr.mangekyou&&!usr.ST&&usr.goingmange&&usr.MangekyouCustom1)
				usr.overlays += /obj/MangekyouCustom1_1
				usr.overlays += /obj/MangekyouCustom1_2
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
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Amateratsu
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/MangekyouCustom1_1
				usr.overlays -= /obj/MangekyouCustom1_2
				usr.overlays -= /obj/MangekyouCustom1_1
				usr.overlays -= /obj/MangekyouCustom1_2
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=64)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=85)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=108)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=132)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=165)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=178)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=198)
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
				if(usr.blindnessing >=207)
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
				if(usr.blindnessing >=231)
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
				if(usr.blindnessing >=256)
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
				if(usr.blindnessing >=287)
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
				if(usr.blindnessing >=298)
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
			if(!usr.shari&&usr.mangekyou&&!usr.ST&&usr.goingmange&&usr.MangekyouCustom2)
				usr.overlays += /obj/MangekyouCustom2_1
				usr.overlays += /obj/MangekyouCustom2_2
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
				usr.verbs += /mob/uchiha/verb/Sharinganilluminate
				usr.verbs += /mob/uchiha/verb/Sharinganfreeze
				usr.verbs += /mob/uchiha/verb/Tsukiyomi
				usr.verbs += /mob/uchiha/verb/Susanoo
				usr.verbs += /mob/uchi/verb/Counter
				usr.verbs += /mob/uchiha/verb/Sharingan_Revert
				usr.see_invisible = 1
				sleep(15)
				usr.overlays -= /obj/MangekyouCustom2_1
				usr.overlays -= /obj/MangekyouCustom2_2
				usr.overlays -= /obj/MangekyouCustom2_1
				usr.overlays -= /obj/MangekyouCustom2_2
				if(usr.blindnessing >=16)
					usr.msblindstage1part1 = 1
					usr.Blindness_Stage1_Part_1()
				if(usr.blindnessing >=32)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 1
					usr.Blindness_Stage1_Part_2()
				if(usr.blindnessing >=64)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 1
					usr.Blindness_Stage1_Part_3()
				if(usr.blindnessing >=85)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 1
					usr.Blindness_Stage1_Part_4()
				if(usr.blindnessing >=108)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 1
					usr.Blindness_Stage1_Part_5()
				if(usr.blindnessing >=132)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 1
					usr.Blindness_Stage1_Part_6()
				if(usr.blindnessing >=165)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 1
					usr.Blindness_Stage1_Part_7()
				if(usr.blindnessing >=178)
					usr.msblindstage1part1 = 0
					usr.msblindstage1part2 = 0
					usr.msblindstage1part3 = 0
					usr.msblindstage1part4 = 0
					usr.msblindstage1part5 = 0
					usr.msblindstage1part6 = 0
					usr.msblindstage1part7 = 0
					usr.msblindstage2part1 = 1
					usr.Blindness_Stage2_Part_1()
				if(usr.blindnessing >=198)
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
				if(usr.blindnessing >=207)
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
				if(usr.blindnessing >=231)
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
				if(usr.blindnessing >=256)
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
				if(usr.blindnessing >=287)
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
				if(usr.blindnessing >=298)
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
