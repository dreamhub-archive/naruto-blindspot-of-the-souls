mob/proc/ClanL()
	if(src.Clan == "Uchiha")
		if(src.level>=800&&!src.learnedSharingan&&src.hassharinganalready <=0)
			src << "<B><font color = blue>Your sharingan has activated!!"
			src.verbs += new /mob/uchiha/verb/Sharingan()
			src.hassharinganalready += 1
			src.learnedSharingan = 1
		if(src.level>=600&&!src.learnedKatonGoukakyuu)
			src << "<B><font color = blue>You learned Katon Goukakyuu!!"
			src.verbs += new /mob/katon/verb/KatonGoukakyuu()
			src.learnedKatonGoukakyuu = 1
		if(src.level>=550&&!src.learnedKatonHousenka)
			src << "<B><font color = blue>You learned Katon Housenka no jutsu!!"
			src.verbs += new /mob/katon/verb/KatonHousenka()
			src.learnedKatonHousenka = 1
		if(src.level>=100&&!src.learnedKatonKaryuuEndan)
			src << "<B><font color = blue>You learned Katon Karyuu Endan!!"
			src.verbs += new /mob/katon/verb/KatonKaryuuEndan()
			src.learnedKatonKaryuuEndan = 1
		if(src.level>=1500&&!src.learnedKirin)
			src << "<B><font color = blue>You learned Chidori Nagashi!!"
			src.verbs += new /mob/uchiha/verb/Kirin()
			src.learnedKirin = 1
		if(src.level>=500&&!src.learnedChidoriSenbon)
			src << "<B><font color = blue>You learned Chidori Senbon!!"
			src.verbs += new /mob/Chidori/verb/ChidoriSenbon()
			src.learnedChidoriSenbon = 1
		if(src.level>=500&&!src.learnedCrowDepartGenjutsu)
			src << "<B><font color = blue>You learned Crow Depart Genjutsu!!"
			src.verbs += new /mob/uchiha/verb/CrowDepartGenjutsu()
			src.learnedCrowDepartGenjutsu = 1
		if(src.level>=1100&&!src.learnedMangekyouPrep&&src.Mnin >=1000&&src.hasmsalready <=0&&src.Mgen>=700&&src.kills>=1&&src.Suses>=100)
			src << "<B><font color = blue>You learned Mangekyou Sharingan!"
			src.verbs += new /mob/uchiha/verb/MangekyouPrep()
			src.hasmsalready += 1
			src.learnedMangekyouPrep = 1
			src.random = rand(1,6)
			if(random==1)
				src.MangekyouSasuke = 1
				src.SaveK()
			if(random==2)
				src.MangekyouMadara = 1
				src.SaveK()
			if(random==3)
				src.MangekyouItachi = 1
				src.SaveK()
			if(random==4)
				src.MangekyouBrother = 1
				src.SaveK()
			if(random==5)
				src.MangekyouCustom1 = 1
				src.SaveK()
			if(random==6)
				src.MangekyouCustom2 = 1
				src.SaveK()
		if(src.level>=35000&&!src.learnedmangekyoustealleft&&src.hasstealmsalready <=0&&src.kills>=0&&src.Suses>=100&&src.blindnessing>=0)
			src << "<B><font color = blue>You learned Steal Mangekyou Sharingan!"
			src.verbs += new /mob/uchiha/verb/mangekyoustealleft()
			src.hasstealmsalready += 1
			src.learnedmangekyoustealleft = 1
	if(src.Clan == "Gaara")
		if(src.level>=50&&!src.learnedSunaShuriken)
			src << "<B><font color = blue>You learned Suna Shuriken No Jutsu!"
			src.verbs += new /mob/gaara/verb/SunaShuriken()
			src.learnedSunaShuriken = 1
		if(src.level>=100&&!src.learnedSunaShushinNoJutsu)
			src << "<B><font color = blue>You learned Suna Shushin No Jutsu!!"
			src.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
			src.learnedSunaShushinNoJutsu = 1
		if(src.level>=1800&&!src.learnedSandSawarabi)
			src << "<B><font color = blue>You learned Sand Sawarabi!!"
			src.verbs += new /mob/gaara/verb/SandSawarabi()
			src.learnedSandSawarabi = 1
		if(src.level>=1000&&!src.learnedSandKyuuMonster)
			src << "<B><font color = blue>You learned Sand Kyuu Monster!"
			src.verbs += new /mob/Gaara/verb/SandKyuuMonster()
			src.learnedSandKyuuMonster = 1
		if(src.level>=800&&!src.learnedSandSphere)
			src << "<B><font color = blue>You learned Sand Sphere!"
			src.verbs += new /mob/gaara/verb/SandSphere()
			src.learnedSandSphere = 1
		if(src.level>=300&&!src.learnedSunaBunshinNoJutsu)
			src << "<B><font color = blue>You learned Suna Bunshin No Jutsu!"
			src.verbs += new /mob/gaara/verb/SunaBunshinNoJutsu()
			src.learnedSunaBunshinNoJutsu = 1
		if(src.level>=1000&&!src.learnedSabakuKyuu)
			src << "<B><font color = blue>You learned Sabaku Kyuu!"
			src.verbs += new /mob/gaara/verb/SabakuKyuu()
			src.learnedSabakuKyuu = 1
		if(src.level>=1250&&!src.learnedSabakuSousou)
			src << "<B><font color = blue>You learned Sabaku Sousou!"
			src.verbs += new /mob/gaara/verb/SabakuSousou()
			src.learnedSabakuSousou = 1
		if(src.level>=700&&!src.learnedSunaArmor)
			src << "<B><font color = blue>You learned Suna Armor!"
			src.verbs += new /mob/gaara/verb/SunaArmor()
			src.learnedSunaArmor = 1
		if(src.level>=2100&&!src.learnedSunaShower)
			src << "<B><font color = blue>You learned Suna Shigure!"
			src.verbs += new /mob/gaara/verb/SunaShower()
			src.learnedSunaShower = 1
		if(src.level>=2300&&!src.learnedSunaTsunami)
			src << "<B><font color = blue>You learned Ryuusa Bakuryuu!"
			src.verbs += new /mob/gaara/verb/SunaTsunami()
			src.learnedSunaTsunami = 1
		if(src.level>=2500&&!src.learnedShieldofShukaku)
			src << "<B><font color = blue>You learned Shield of Shukaku!"
			src.verbs += new /mob/gaara/verb/ShieldofShukaku()
			src.learnedShieldofShukaku = 1
		if(src.level>=1525&&!src.learnedMugenSajinDaitoppa)
			src << "<B><font color = blue>You learned Mugen Sajin Daitoppa!"
			src.verbs += new /mob/gaara/verb/MugenSajinDaitoppa()
			src.learnedMugenSajinDaitoppa = 1
		if(src.level>=3500&&!src.learnedGokusamaiso)
			src << "<B><font color = blue>You learned Gokusamaiso!"
			src.verbs += new /mob/gaara/verb/Gokusamaiso()
			src.learnedGokusamaiso = 1
	if(src.Clan == "Deidara")
		if(src.level>=1000&&!src.learnedClayKyuu)
			src << "<B><font color = blue>You learned Clay Kyuu!!"
			src.verbs += new /mob/Diedara/verb/ClayKyuu()
			src.learnedClayKyuu = 1
		if(src.level>=1100&&!src.learnedClaySousou)
			src << "<B><font color = blue>You learned Clay Sousou!!"
			src.verbs += new /mob/Diedara/verb/ClaySousou()
			src.learnedClaySousou = 1
		if(src.level>=500&&!src.learnedExplosiveClayBird)
			src << "<B><font color = blue>You learned Explosive Clay Bird!!"
			src.verbs += new /mob/Deidara/verb/ExplosiveClayBird()
			src.learnedExplosiveClayBird = 1
		if(src.level>=900&&!src.learnedExplosiveClaySpider)
			src << "<B><font color = blue>You learned Explosive Clay Spider!!"
			src.verbs += new /mob/Deidara/verb/ExplosiveClaySpider()
			src.learnedExplosiveClaySpider = 1
		if(src.level>=1500&&!src.learnedC1Summoning)
			src << "<B><font color = blue>You learned how to make C1 Summonings!!"
			src.verbs += new /mob/Deidara/verb/C1Summoning()
			src.learnedC1Summoning = 1
		if(src.level>=2500&&!src.learnedC2Summoning)
			src << "<B><font color = blue>You learned how to make C2 Summonings!!"
			src.verbs += new /mob/Deidara/verb/C2Summoning()
			src.learnedC2Summoning = 1
		if(src.level>=3500&&!src.learnedC3Summoning)
			src << "<B><font color = blue>You learned how to make C3 Summonings!!"
			src.verbs += new /mob/Deidara/verb/C3Summoning()
			src.learnedC3Summoning = 1
		if(src.level>=1200&&!src.learnedEyePiece)
			src << "<B><font color = blue>You learned EyePiece!!"
			src.verbs += new /mob/Deidara/verb/EyePiece()
			src.learnedEyePiece = 1
		if(src.level>=2200&&!src.learnedClayBodyBomb)
			src << "<B><font color = blue>You learned Clay Body Bomb!!"
			src.verbs += new /mob/Deidara/verb/ClayBodyBomb()
			src.learnedClayBodyBomb = 1
		if(src.level>=200&&!src.learnedFormClay)
			src << "<B><font color = blue>You learned to Form Clay!!"
			src.verbs += new /mob/Deidara/verb/FormClay()
			src.learnedFormClay = 1
		if(src.level>=450&&!src.learnedClayMine)
			src << "<B><font color = blue>You learned to Form Clay Mines!!"
			src.verbs += new /mob/Deidara/verb/ClayMine()
			src.learnedClayMine = 1
	if(src.Clan == "Haruno")
		if(src.level>=300&&!src.learnedShousen_Jutsu)
			src << "<B><font color = blue>You have acquired Shousen Jutsu!!"
			src.verbs += new /mob/medical/verb/Shousen_Jutsu()
			src.learnedShousen_Jutsu = 1
		if(src.level>=800&&!src.learnedChakraNoMesu)
			src << "<B><font color = blue>You have acquired Chakra No Mesu!!"
			src.verbs += new /mob/medical/verb/ChakraNoMesu()
			src.learnedChakraNoMesu = 1
		if(src.level>=1300&&!src.learnedChakraScalpals)
			src << "<B><font color = blue>You have acquired Mystical Palms!!"
			src.verbs += new /mob/medical/verb/ChakraScalpals()
			src.learnedChakraScalpals = 1
		if(src.level>=725&&!src.learnedChikatsu)
			src << "<B><font color = blue>You have acquired Chikatsu!!"
			src.verbs += new /mob/medical/verb/Chikatsu()
			src.learnedChikatsu = 1
		if(src.level>=1925&&!src.learnedCherryBlossomImpact)
			src << "<B><font color = blue>You have learned Cherry Blossom Impact!!"
			src.verbs += new /mob/Haruno/verb/CherryBlossomImpact()
			src.learnedCherryBlossomImpact = 1
	if(src.Clan == "Tsunade")
		if(src.level>=300&&!src.learnedShousen_Jutsu)
			src << "<B><font color = blue>You have acquired Shousen Jutsu!!"
			src.verbs += new /mob/medical/verb/Shousen_Jutsu()
			src.learnedShousen_Jutsu = 1
		if(src.level>=800&&!src.learnedChakraNoMesu)
			src << "<B><font color = blue>You have acquired Chakra No Mesu!!"
			src.verbs += new /mob/medical/verb/ChakraNoMesu()
			src.learnedChakraNoMesu = 1
		if(src.level>=1300&&!src.learnedChakraScalpals)
			src << "<B><font color = blue>You have acquired Mystical Palms!!"
			src.verbs += new /mob/medical/verb/ChakraScalpals()
			src.learnedChakraScalpals = 1
		if(src.level>=725&&!src.learnedChikatsu)
			src << "<B><font color = blue>You have acquired Chikatsu!!"
			src.verbs += new /mob/medical/verb/Chikatsu()
			src.learnedChikatsu = 1
		if(src.level>=1925&&!src.learnedCherryBlossomImpact)
			src << "<B><font color = blue>You have learned Cherry Blossom Impact!!"
			src.verbs += new /mob/Haruno/verb/CherryBlossomImpact()
			src.learnedCherryBlossomImpact = 1
		if(src.level>=900&&!src.learnedDokugiri)
			src << "<B><font color = blue>You have acquired Dokugiri!!"
			src.verbs += new /mob/medical/verb/Dokugiri()
			src.learnedDokugiri = 1
	if(src.Clan == "Medical")
		if(src.level>=300&&!src.learnedShousen_Jutsu)
			src << "<B><font color = blue>You have acquired Shousen Jutsu!!"
			src.verbs += new /mob/medical/verb/Shousen_Jutsu()
			src.learnedShousen_Jutsu = 1
		if(src.level>=800&&!src.learnedChakraNoMesu)
			src << "<B><font color = blue>You have acquired Chakra No Mesu!!"
			src.verbs += new /mob/medical/verb/ChakraNoMesu()
			src.learnedChakraNoMesu = 1
		if(src.level>=1300&&!src.learnedChakraScalpals)
			src << "<B><font color = blue>You have acquired Mystical Palms!!"
			src.verbs += new /mob/medical/verb/ChakraScalpals()
			src.learnedChakraScalpals = 1
		if(src.level>=725&&!src.learnedChikatsu)
			src << "<B><font color = blue>You have acquired Chikatsu!!"
			src.verbs += new /mob/medical/verb/Chikatsu()
			src.learnedChikatsu = 1
		if(src.level>=900&&!src.learnedDokugiri)
			src << "<B><font color = blue>You have acquired Dokugiri!!"
			src.verbs += new /mob/medical/verb/Dokugiri()
			src.learnedDokugiri = 1
	if(src.Clan == "Rokudou")
		if(src.level>=3000&&!src.learnedRinnegan)
			src << "<B><font color = blue>You have acquired Rin'negan!!"
			src.learnedRinnegan = 1
			src.random = rand(1,14)
			if(random==1)
				src.icon = 'rokudou base5.dmi'
				src.Oicon = 'rokudou base5.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyFive()
				src.SaveK()
			if(random==11)
				src.icon = 'rokudou base5.dmi'
				src.Oicon = 'rokudou base5.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyFive()
				src.SaveK()
			if(random==10)
				src.icon = 'rokudou base5.dmi'
				src.Oicon = 'rokudou base5.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyFive()
				src.SaveK()
			if(random==2)
				src.icon = 'rokudou base4.dmi'
				src.Oicon = 'rokudou base4.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyFour()
				src.SaveK()
			if(random==3)
				src.icon = 'rokudou base3.dmi'
				src.Oicon = 'rokudou base3.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyThree()
				src.SaveK()
			if(random==14)
				src.icon = 'rokudou base3.dmi'
				src.Oicon = 'rokudou base3.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyThree()
				src.SaveK()
			if(random==10)
				src.icon = 'rokudou base3.dmi'
				src.Oicon = 'rokudou base3.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/RinneganBodyThree()
				src.SaveK()
			if(random==13)
				src.icon = 'rokudou base2.dmi'
				src.Oicon = 'rokudou base2.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/ChakraBarrier()
				src.verbs += new /mob/pein/verb/RinneganBodyTwo()
				src.SaveK()
			if(random==12)
				src.icon = 'rokudou base2.dmi'
				src.Oicon = 'rokudou base2.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/ChakraBarrier()
				src.verbs += new /mob/pein/verb/RinneganBodyTwo()
				src.SaveK()
			if(random==4)
				src.icon = 'rokudou base2.dmi'
				src.Oicon = 'rokudou base2.dmi'
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/ChakraBarrier()
				src.verbs += new /mob/pein/verb/RinneganBodyTwo()
				src.SaveK()
			if(random==5)
				src.verbs += new /mob/pein/verb/RinneganBodyOne()
				src.verbs += new /mob/pein/verb/FormBlade()
				src.verbs += new /mob/pein/verb/BanshouTenin()
				src.icon = 'rokudou base1.dmi'
				src.Oicon = 'rokudou base1.dmi'
				src.SaveK()
			if(random==6)
				src.verbs += new /mob/pein/verb/Rinnegan()
				src.SaveK()
			if(random==7)
				src.verbs += new /mob/pein/verb/Rinnegan()
				src.SaveK()
			if(random==8)
				src.verbs += new /mob/pein/verb/Rinnegan()
				src.SaveK()
	if(src.Clan == "Chibi")
		if(src.level>=1200&&!src.learnedSoulSteal)
			src << "<B><font color = blue>You have acquired Soul Steal!!"
			src.verbs += new /mob/Chibi/verb/SoulSteal()
			src.learnedSoulSteal = 1
	if(src.Clan == "Puppet Master")
		if(src.level>=800&&!src.learnedTiteresHumanosTransformacion)
			src << "<B><font color = blue>You have acquired Titeres Humanos Transformacion!!"
			src.verbs += new /mob/marionet/verb/TiteresHumanosTransformacion()
			src.learnedTiteresHumanosTransformacion = 1
	if(src.Clan == "Human Puppet")
		if(src.level>=1500&&!src.learnedAkaHigiHyakkinoSoen)
			src << "<B><font color = blue>You have acquired Aka Higi Hyakki no Soen!!"
			src.verbs += new /obj/marionet/AkaHigiHyakkinoSoen/verb/AkaHigiHyakkinoSoen()
			src.learnedAkaHigiHyakkinoSoen = 1
		if(src.level>=800&&!src.learnedPuppetForm1)
			src << "<B><font color = blue>You have acquired Puppet Form 1!!"
			src.verbs += new /mob/marionet/verb/PuppetForm1()
			src.learnedPuppetForm1 = 1
		if(src.level>=1200&&!src.learnedGyroShield)
			src << "<B><font color = blue>You have acquired Gyro Shield!!"
			src.verbs += new /mob/marionet/verb/GyroShield()
			src.learnedGyroShield = 1
		if(src.level>=1800&&!src.learnedPuppetArms)
			src << "<B><font color = blue>You have acquired Puppet Arms!!"
			src.verbs += new /mob/marionet/verb/PuppetArms()
			src.learnedPuppetArms = 1
		if(src.level>=2400&&!src.learnedMultiplePuppetArms)
			src << "<B><font color = blue>You have acquired Multiple Puppet Arms!!"
			src.verbs += new /mob/marionet/verb/MultiplePuppetArms()
			src.learnedMultiplePuppetArms = 1
		if(src.level>=3200&&!src.learnedUltimatePuppetArms)
			src << "<B><font color = blue>You have acquired Ultimate Puppet Arms!!"
			src.verbs += new /mob/marionet/verb/UltimatePuppetArms()
			src.learnedUltimatePuppetArms = 1
		if(src.level>=1250&&!src.learnedPuppetWall)
			src << "<B><font color = blue>You have acquired Puppet Wall!!"
			src.verbs += new /mob/marionet/verb/PuppetWall()
			src.learnedPuppetWall = 1
		if(src.level>=1350&&!src.learnedHirukoShield&&src.Village=="Akatsuki")
			src << "<B><font color = blue>You have acquired Hiruko Shield!!"
			src.verbs += new /mob/marionet/verb/HirukoShield()
			src.learnedHirukoShield = 1
	if(src.Clan == "Lee")
		if(src.level>=1000&&!src.learnedGate1)
			src << "<B><font color = blue>You learned lotus!!"
			src.verbs += new /mob/Jutsu/verb/Gate1()
			src.learnedGate1 = 1
		if(src.level>=500&&!src.learnedKonohaReppu)
			src << "<B><font color = blue>You learned Konoha Renpuu!!"
			src.verbs += new /mob/Lee/verb/KonohaReppu()
			src.learnedKonohaReppu = 1
		if(src.level>=550&&!src.learnedKonohaSenpuu)
			src << "<B><font color = blue>You learned Konoha Senpuu!!"
			src.verbs += new /mob/Lee/verb/KonohaSenpuu()
			src.learnedKonohaSenpuu = 1
		if(src.level>=925&&!src.learnedKonohaGenkurikiSenpuu)
			src << "<B><font color = blue>You learned Konoha Genkuriki Senpuu!"
			src.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
			src.learnedKonohaGenkurikiSenpuu = 1
	if(src.Clan == "Jashin")
		if(src.level>=1000&&!src.learnedLifeRegain)
			src << "<B><font color = blue>You have acquired Life Regain!!"
			src.verbs += new /mob/Hidan/verb/LifeRegain()
			src.learnedLifeRegain = 1
		if(src.level>=400&&!src.learnedScytheHeral)
			src << "<B><font color = blue>You have acquired Scythe Heral!!"
			src.verbs += new /mob/Hidan/verb/ScytheHeral()
			src.learnedScytheHeral = 1
		if(src.level>=2000&&!src.learnedJujutsuShijihyouketsu)
			src << "<B><font color = blue>You have acquired Jujutsu-Shijihyouketsu!!"
			src.verbs += new /mob/hidan/verb/JujutsuShijihyouketsu()
			src.learnedJujutsuShijihyouketsu = 1
		if(src.level>=18000&&!src.learnedSelfHarm)
			src << "<B><font color = blue>You have acquired Self Harm!!"
			src.verbs += new /mob/hidan/verb/SelfHarm()
			src.learnedSelfHarm = 1
	if(src.Clan == "Kaguya (Diseased)")
		if(src.level>=1000&&!src.learnedCreateBoneSword)
			src << "<B><font color = blue>You learned a new dance!"
			src.verbs += new /mob/kaguyajutsu/verb/ClematisFlower()
			src.learnedCreateBoneSword = 1
		if(src.level>=700&&!src.learnedCreateSpineWhip)
			src << "<B><font color = blue>You learned a new dance!"
			src.verbs += new /mob/kaguyajutsu/verb/ClematisWhip()
			src.learnedCreateSpineWhip = 1
		if(src.level>=700&&!src.learnedLarch)
			src << "<B><font color = blue>You learned a new dance!"
			src.verbs += new /mob/kaguyajutsu/verb/Larch()
			src.learnedLarch = 1
		if(src.level>=1100&&!src.learnedYanagiNoMai)
			usr << "<B><font color = blue>You learned Yanagi No Mai!"
			usr.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
			src.learnedYanagiNoMai = 1
		if(src.level>=800&&!src.learnedTsubakiNoMai)
			src << "<B><font color = blue>You learned Tsubaki No Mai!"
			src.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
			src.learnedTsubakiNoMai = 1
		if(src.level>=900&&!src.learnedKaramatsuNoMai)
			src << "<B><font color = blue>You learned Karamatsu No Mai!"
			src.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
			src.learnedKaramatsuNoMai = 1
		if(src.level>=400&&!src.learnedTessenkaNoMai)
			src << "<B><font color = blue>You learned Tessenka No Mai!"
			src.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
			src.learnedTessenkaNoMai = 1
		if(src.level>=1300&&!src.learnedTeshiSendan)
			src << "<B><font color = blue>You learned Teshi Sendan!"
			src.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
			src.learnedTeshiSendan = 1
		if(src.level>=2000&&!src.learnedSawarabi)
			src << "<B><font color = blue>You learned Sawarabi No Mai!"
			src.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
			src.learnedSawarabi = 1
	if(src.Clan == "Kaguya")
		if(src.level>=1000&&!src.learnedCreateBoneSword)
			src << "<B><font color = blue>You learned a new dance!"
			src.verbs += new /mob/kaguyajutsu/verb/ClematisFlower2()
			src.learnedCreateBoneSword = 1
		if(src.level>=700&&!src.learnedCreateSpineWhip)
			src << "<B><font color = blue>You learned a new dance!"
			src.verbs += new /mob/kaguyajutsu/verb/ClematisWhip()
			src.learnedCreateSpineWhip = 1
		if(src.level>=1100&&!src.learnedYanagiNoMai)
			usr << "<B><font color = blue>You learned Yanagi No Mai!"
			usr.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
			src.learnedYanagiNoMai = 1
		if(src.level>=800&&!src.learnedTsubakiNoMai)
			src << "<B><font color = blue>You learned Tsubaki No Mai!"
			src.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
			src.learnedTsubakiNoMai = 1
		if(src.level>=900&&!src.learnedKaramatsuNoMai)
			src << "<B><font color = blue>You learned Karamatsu No Mai!"
			src.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
			src.learnedKaramatsuNoMai = 1
		if(src.level>=1300&&!src.learnedTeshiSendan)
			src << "<B><font color = blue>You learned Teshi Sendan!"
			src.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
			src.learnedTeshiSendan = 1
	if(src.Clan == "Hyuuga (Main-Branch)")
		if(src.level>=800&&!src.learnedHakkeshouKaiten)
			src<<"You learned Hakkeshou Kaiten."
			src.verbs += new /mob/Hyuuga/verb/HakkeshouKaiten()
			src.learnedHakkeshouKaiten = 1
		if(src.level>=400&&!src.learnedJyuken)
			usr<<"You learned the fighting style Jyuuken."
			usr.verbs += new /mob/hyuuga/verb/Jyuken()
			src.learnedJyuken = 1
		if(src.level>=200&&!src.learnedByakugan)
			src << "<B><font color = blue>Your byakugan has activated!!"
			src.verbs += new /mob/hyuuga/verb/Byakugan()
			src.learnedByakugan = 1
	if(src.Clan == "Hyuuga (Sub-Branch)")
		if(src.level>=400&&!src.learnedJyuken)
			usr<<"You learned the fighting style Jyuuken."
			usr.verbs += new /mob/hyuuga/verb/Jyuken()
			src.learnedJyuken = 1
		if(src.level>=600&&!src.learnedHakkeKuusho)
			usr<<"You learned Hakke Kuushou."
			usr.verbs += new /mob/hyuuga/verb/HakkeKuusho()
			src.learnedHakkeKuusho = 1
		if(src.level>=200&&!src.learnedByakugan)
			src << "<B><font color = blue>Your byakugan has activated!!"
			src.verbs += new /mob/hyuuga/verb/Byakugan()
			src.learnedByakugan = 1
	if(src.Clan == "Uzumaki")
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=300&&!src.learnedSennenGoroshi)
			src << "<B><font color = blue>You learned Sennen Goroshi!"
			src.verbs += new /mob/pain/verb/SennenGoroshi()
			src.learnedSennenGoroshi = 1
		if(src.level>=1700&&!src.learnedTajuuKageBunshinNoJutsu)
			src << "<B><font color = blue>You learned Tajuu Kage Bunshin No Jutsu!"
			src.verbs += new /mob/Uzumaki/verb/TajuuKageBunshinNoJutsu()
			src.learnedTajuuKageBunshinNoJutsu = 1
		if(src.level>=1000&&!src.learnedKageBunshinNoJutsu)
			src << "<B><font color = blue>You learned Kage Bunshin No Jutsu!"
			src.verbs += new /mob/Uzumaki/verb/KageBunshinNoJutsu()
			src.learnedKageBunshinNoJutsu = 1
	if(src.Clan == "Danzo")
		if(src.level>=50000&&src.level<=50090)
			src<< " <B><font color =blue> you learned Danzos Moves"
			src.verbs += new /mob/danzo/verb/Danzo_Sharingan()
			src.verbs += new /mob/danzo/verb/vacsphere()
			src.verbs += new /mob/danzo/verb/gsphere()
			src.verbs += new /mob/danzo/verb/serialwaves()
			src.verbs += new /mob/danzo/verb/vacwave()
			src.verbs += new /mob/danzo/verb/vacwave()

	if(src.Clan == "Minato")
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=1700&&src.sen==0)
			src << "<B><font color = blue>You learned Tajuu Kage Bunshin No Jutsu!"
			src.verbs += new /mob/Uzumaki/verb/TajuuKageBunshinNoJutsu()
		if(src.level>=1000&&!src.sen==0)
			src << "<B><font color = blue>You learned Kage Bunshin No Jutsu!"
			src.verbs += new /mob/Uzumaki/verb/KageBunshinNoJutsu()
			src.sen = 1
		if(src.level>=900&&!src.learnedNinjaShadow)
			src << "<B><font color = blue>You have acquired Ninja Shadow!!"
			src.verbs += new /mob/Hatake/verb/NinjaShadow()
			src.learnedNinjaShadow = 1
		if(src.level>=1200&&!src.learnedflashteleport)
			src << "<B><font color = blue>You have acquired Flash Teleport!!"
			src.verbs += new /mob/Hatake/verb/flashteleport()
			src.learnedflashteleport = 1
		if(src.level>=200&&!src.learnedKageShuriken)
			src << "<B><font color = blue>You learned Kage Shuriken No Jutsu!"
			src.verbs += new /mob/shurikenmove/verb/KageShuriken()
			src.learnedKageShuriken = 1
		if(src.level>=800&&!src.learnedMeleeShuriken)
			src << "<B><font color = blue>You learned Shuriken Melee!"
			src.verbs += new /mob/shurikenmove/verb/MeleeShuriken()
			src.learnedMeleeShuriken = 1
	if(src.Clan == "Raikage")
		if(src.level>=1500&&!src.learnedKirin)
			src << "<B><font color = blue>You learned Chidori Nagashi!!"
			src.verbs += new /mob/uchiha/verb/Kirin()
			src.learnedKirin = 1
		if(src.level>=500&&!src.learnedChidoriSenbon)
			src << "<B><font color = blue>You learned Chidori Senbon!!"
			src.verbs += new /mob/Chidori/verb/ChidoriSenbon()
			src.learnedChidoriSenbon = 1
		if(src.level>=300&&!src.learnedRaikyuu)
			src << "<B><font color = blue>You learned Raikyuu No Jutsu!"
			src.verbs += new /mob/rai/verb/Raikyuu()
			src.learnedRaikyuu = 1
		if(src.level>=700&&!src.learnedRairyuuNoTatsumaki)
			src << "<B><font color = blue>You learned Rairyuu No Tatsumaki!"
			src.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			src.learnedRairyuuNoTatsumaki = 1
		if(src.level>=1300&&!src.learnedRairyuuNoTatsumaki)
			src << "<B><font color = blue>You learned Rairyuu No Tatsumaki!"
			src.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			src.learnedRairyuuNoTatsumaki = 1
		if(src.level>=1200&&!src.learnedChidori)
			src << "<B><font color = blue>You learned Chidori!!"
			src.verbs += new /mob/jutsu/verb/Chidori()
			src.learnedChidori = 1
		if(src.level>=2200&&!src.learnedRaikiri&&src.ChidoriU>=25)
			src << "<B><font color = blue>You learned Raikiri!!"
			src.verbs += new /mob/jutsu/verb/Raikiri()
			src.learnedRaikiri = 1
		if(src.level>=3200&&!src.learnedDoubleRaikiri&&src.RaikiriU>=75)
			src << "<B><font color = blue>You learned Double Raikiri!!"
			src.verbs += new /mob/jutsu/verb/DoubleRaikiri()
			src.learnedDoubleRaikiri = 1
	if(src.Clan == "Non-Clan")
		if(src.level>=1000&&!src.learnedGate1)
			src << "<B><font color = blue>You learned lotus!!"
			src.verbs += new /mob/Jutsu/verb/Gate1()
			src.learnedGate1 = 1
		if(src.level>=500&&!src.learnedKonohaReppu)
			src << "<B><font color = blue>You learned Konoha Renpuu!!"
			src.verbs += new /mob/Lee/verb/KonohaReppu()
			src.learnedKonohaReppu = 1
		if(src.level>=550&&!src.learnedKonohaSenpuu)
			src << "<B><font color = blue>You learned Konoha Senpuu!!"
			src.verbs += new /mob/Lee/verb/KonohaSenpuu()
			src.learnedKonohaSenpuu = 1
		if(src.level>=925&&!src.learnedKonohaGenkurikiSenpuu)
			src << "<B><font color = blue>You learned Konoha Genkuriki Senpuu!"
			src.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
			src.learnedKonohaGenkurikiSenpuu = 1
	if(src.Clan == "Yotsuki")
		if(src.level>=300&&!src.learnedRaitonArmor)
			src << "<B><font color = blue>You learned raiton armor!"
			src.verbs += new /mob/Killerbee/verb/Raiton_Armor()
			src.learnedRaitonArmor = 1
	if(src.Clan == "Akimichi")
		if(src.level>=300&&!src.learnedBaikaNoJutsu)
			src << "<B><font color = blue>You learned Baika No Jutsu!"
			src.verbs += new /mob/Akimichi/verb/BaikaNoJutsu()
			src.learnedBaikaNoJutsu = 1
		if(src.level>=500&&!src.learnedNikudanHariSensha)
			src << "<B><font color = blue>You learned Nikudan Hari Sensha!"
			src.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
			src.learnedNikudanHariSensha = 1
		if(src.level>=800&&!src.learnedBabunBaikaNoJutsu)
			src << "<B><font color = blue>You learned Babun Baika No Jutsu!"
			src.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
			src.learnedBabunBaikaNoJutsu = 1
		if(src.level>=1000&&!src.learnedNikudanSensha)
			src << "<B><font color = blue>You learned Nikudan Sensha!!"
			src.verbs += new /mob/Akimichi/verb/NikudanSensha()
			src.learnedNikudanSensha = 1
		if(src.level>=800&&!src.learnedCurryPill)
			src << "<B><font color = blue>You get the Curry Pill!!"
			src.verbs += new /mob/Akimichi/verb/CurryPill()
			src.learnedCurryPill = 1
		if(src.level>=400&&!src.learnedSpinachPill)
			src << "<B><font color = blue>You get the Spinach Pill!!"
			src.verbs += new /mob/Akimichi/verb/SpinachPill()
			src.learnedSpinachPill = 1
		if(src.level>=1200&&!src.learnedChillPepperPill)
			src << "<B><font color = blue>You get the Chill Pepper Pill!!"
			src.verbs += new /mob/Akimichi/verb/ChillPepperPill()
			src.learnedChillPepperPill = 1
	if(src.Clan == "Aburame")
		if(src.level>=300&&!src.learnedKekkaiKonchuuBunshinnoJutsu)
			src << "<B><font color = blue>You learned Kekkai Konchuu Bunshin No Jutsu!"
			src.verbs += new /obj/bunshins/KekkaiKonchuuBunshinnoJutsu/verb/KekkaiKonchuuBunshinnoJutsu()
			src.learnedKekkaiKonchuuBunshinnoJutsu = 1
		if(src.level>=900&&!src.learnedKonchuuOptions)
			src << "<B><font color = blue>You learned your Konchuu options!"
			src.verbs += new /mob/aburame/verb/summonkonchuu()
			src.verbs += new /mob/aburame/verb/Placekonchuu()
			src.verbs += new /mob/aburame/verb/DestroyKonchuu()
			src.learnedKonchuuOptions = 1
		if(src.level>=1000&&!src.learnedExplodeKonchuu)
			src << "<B><font color = blue>You learned how to explode your Konchuu!"
			src.verbs += new /mob/aburame/verb/ExplodeKonchuu()
			src.learnedExplodeKonchuu = 1
		if(src.level>=1600&&!src.learnedBugShield)
			src << "<B><font color = blue>You learned Bug Shield!"
			src.verbs += new /mob/Aburame/verb/BugShield()
			src.learnedBugShield = 1
	if(src.Clan == "Inuzuka")
		if(src.level>=300&&!src.learnedTame)
			src << "<B><font color = blue>You learned how to Tame Dogs!"
			src.verbs += new /mob/inuzuka/verb/Tame()
			src.learnedTame = 1
		if(src.level>=500&&!src.learnedGatsuuga)
			src << "<B><font color = blue>You learned Tsuuga!!"
			src.verbs += new /mob/Inuzuka/verb/Gatsuuga()
			src.learnedGatsuuga = 1
		if(src.level>=400&&!src.learnedJuujinBunshin)
			src << "<B><font color = blue>You learned Juujin Bunshin!!"
			src.verbs += new /mob/Inuzuka/verb/JuujinBunshin()
			src.learnedJuujinBunshin = 1
		if(src.level>=700&&!src.learnedSoutourou)
			src << "<B><font color = blue>You learned Soutourou!!"
			src.verbs += new /mob/Inuzuka/verb/Soutourou()
			src.learnedSoutourou = 1
		if(src.level>=900&&!src.learnedGarouga)
			src << "<B><font color = blue>You learned Garouga!!"
			src.verbs += new /mob/Inuzuka/verb/Garouga()
			src.learnedGarouga = 1
		if(src.level>=1100&&!src.learnedGatsuuga1)
			src << "<B><font color = blue>You learned Gatsuuga!"
			src.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
			src.learnedGatsuuga1 = 1
	if(src.Clan == "Nara")
		if(src.level>=800&&!src.learnedkageshibari)
			src << "<B><font color = blue>You learned Kage Shibari No Jutsu!"
			src.verbs += new /mob/nara/verb/kageshibari()
			src.learnedkageshibari = 1
		if(src.level>=1200&&!src.learnedKageKubiShibaru)
			src << "<B><font color = blue>You learned Kage Kubi Shibaru!"
			src.verbs += new /mob/nara/verb/KageKubiShibaru()
			src.learnedKageKubiShibaru = 1
		if(src.level>=1600&&!src.learnedKageShibariWeb)
			src << "<B><font color = blue>You learned Kage Shibari Web!"
			src.verbs += new /mob/nara/verb/KageShibariWeb()
			src.learnedKageShibariWeb = 1
		if(src.level>=400&&!src.learnedMeditate)
			src << "<B><font color = blue>You learned Meditate!"
			src.verbs += new /mob/Nara/verb/Meditate()
			src.learnedMeditate = 1
	if(src.Clan == "Haku")
		if(src.level>=400&&!src.learnedSensatsuSuishou)
			src << "<B><font color = blue>You have learned Sensatsu Suishou!"
			src.verbs += new /mob/haku/verb/SensatsuSuishou()
			src.learnedSensatsuSuishou = 1
		if(src.level>=700&&!src.learnedKirigakurenoJutsu)
			src<<"<b><font color=blue> You have learned Kirigakure!"
			src.verbs += new /mob/mist/verb/KirigakurenoJutsu()
			src.learnedKirigakurenoJutsu = 1
		if(src.level>=900&&!src.learnedMakyouHyoushou)
			src << "<B><font color = blue>You learned Makyou Hyoushou!"
			src.verbs += new /mob/haku/verb/MakyouHyoushou()
			src.learnedMakyouHyoushou = 1
	if(src.Clan == "Momochi")
		if(src.level>=700&&!src.learnedKirigakurenoJutsu)
			src<<"<b><font color=blue> You have learned Kirigakure!"
			src.verbs += new /mob/mist/verb/KirigakurenoJutsu()
			src.learnedKirigakurenoJutsu = 1
		if(src.level>=400&&!src.learnedSuironoJutsu)
			src<<"<b><font color=blue> You have learned Suiro No Jutsu!"
			src.verbs += new /mob/Momochi/verb/SuironoJutsu()
			src.learnedSuironoJutsu = 1
		if(src.level>=1200&&!src.learnedDaibakufuNoJutsu)
			src<<"<b><font color=blue> You have learned Daibakufu No Jutsu!"
			src.verbs += new /mob/Momochi/verb/DaibakufuNoJutsu()
			src.learnedDaibakufuNoJutsu = 1
		if(src.level>=800&&!src.learnedSuiryudanNoJutsu)
			src<<"<b><font color=blue> You have learned Suiryudan No Jutsu!"
			src.verbs += new /mob/Momochi/verb/SuiryudanNoJutsu()
			src.learnedSuiryudanNoJutsu = 1
	if(src.Clan == "Oki")
		if(src.level>=1200&&!src.learnedDaibakufuNoJutsu)
			src<<"<b><font color=blue> You have learned Daibakufu No Jutsu!"
			src.verbs += new /mob/Momochi/verb/DaibakufuNoJutsu()
			src.learnedDaibakufuNoJutsu = 1
		if(src.level>=800&&!src.learnedSuiryudanNoJutsu)
			src<<"<b><font color=blue> You have learned Suiryudan No Jutsu!"
			src.verbs += new /mob/Momochi/verb/SuiryudanNoJutsu()
			src.learnedSuiryudanNoJutsu = 1
	if(src.Clan == "Sai")
		if(src.level>=1200&&!src.learnedInkMistTechnique)
			src<<"<b><font color=blue> You have learned Ink Mist Technique!"
			src.verbs += new /mob/Sai/verb/InkMistTechnique()
			src.learnedInkMistTechnique = 1
		if(src.level>=1483&&!src.learnedInkBodyStruct)
			src<<"<b><font color=blue> You have learned Ink Body Struct!"
			src.verbs += new /mob/Sai/verb/InkBodyStruct()
			src.learnedInkBodyStruct = 1
	if(src.Clan == "Setsuna")
		if(src.level>=1400&&!src.learnedDaikamaitachinoJutsu)
			src << "<B><font color = blue>You learned Daikamaitachi no Jutsu!"
			src.verbs += new /mob/Temari/verb/DaikamaitachinoJutsu()
			src.learnedDaikamaitachinoJutsu = 1
	if(src.Clan == "Suigetsu")
		if(src.level>=1200&&!src.learnedDaibakufuNoJutsu)
			src<<"<b><font color=blue> You have learned Daibakufu No Jutsu!"
			src.verbs += new /mob/Momochi/verb/DaibakufuNoJutsu()
			src.learnedDaibakufuNoJutsu = 1
		if(src.level>=1300&&!src.learnedBakusuiShoha)
			src<<"<b><font color=blue> You have learned Bakusui Shoha!"
			src.verbs += new /mob/Hoshigaki/verb/BakusuiShoha()
			src.learnedBakusuiShoha = 1
		if(src.level>=650&&!src.learnedSuikodannoJutsu)
			src<<"<b><font color=blue> You have learned Suikodan no Jutsu!"
			src.verbs += new /mob/Hoshigaki/verb/SuikodannoJutsu()
			src.learnedSuikodannoJutsu = 1
		if(src.level>=3550&&!src.learnedWaterEngulpment)
			src<<"<b><font color=blue> You have learned Water Engulpment!"
			src.verbs += new /mob/Suigetsu/verb/WaterEngulpment()
			src.learnedWaterEngulpment = 1
	if(src.Clan == "Hoshigaki")
		if(src.level>=700&&!src.learnedKirigakurenoJutsu)
			src<<"<b><font color=blue> You have learned Kirigakure!"
			src.verbs += new /mob/mist/verb/KirigakurenoJutsu()
			src.learnedKirigakurenoJutsu = 1
		if(src.level>=400&&!src.learnedSuironoJutsu)
			src<<"<b><font color=blue> You have learned Suiro No Jutsu!"
			src.verbs += new /mob/Momochi/verb/SuironoJutsu()
			src.learnedSuironoJutsu = 1
		if(src.level>=1200&&!src.learnedDaibakufuNoJutsu)
			src<<"<b><font color=blue> You have learned Daibakufu No Jutsu!"
			src.verbs += new /mob/Momochi/verb/DaibakufuNoJutsu()
			src.learnedDaibakufuNoJutsu = 1
		if(src.level>=800&&!src.learnedSuiryudanNoJutsu)
			src<<"<b><font color=blue> You have learned Suiryudan No Jutsu!"
			src.verbs += new /mob/Momochi/verb/SuiryudanNoJutsu()
			src.learnedSuiryudanNoJutsu = 1
		if(src.level>=1300&&!src.learnedBakusuiShoha)
			src<<"<b><font color=blue> You have learned Bakusui Shoha!"
			src.verbs += new /mob/Hoshigaki/verb/BakusuiShoha()
			src.learnedBakusuiShoha = 1
		if(src.level>=650&&!src.learnedSuikodannoJutsu)
			src<<"<b><font color=blue> You have learned Suikodan no Jutsu!"
			src.verbs += new /mob/Hoshigaki/verb/SuikodannoJutsu()
			src.learnedSuikodannoJutsu = 1
	if(src.Clan == "Hatake")
		if(src.level>=2500&&!src.learnedHatake_Mangekyou&&src.learnedHatakeSharingan&&src.learnedUse_Sharingan)
			src << "<B><font color = blue>Your sharingan eye forms a wierd shape!!"
			src.verbs += new /mob/hatake/verb/Hatake_Mangekyou()
			src.learnedHatake_Mangekyou = 1
		if(src.level>=1000&&!src.learnedNinDogs)
			src << "<B><font color = blue>You have acquired Ninja Dogs!!"
			src.verbs += new /mob/hatake/verb/NinDogs()
			src.learnedNinDogs = 1
		if(src.level>=900&&!src.learnedNinjaShadow)
			src << "<B><font color = blue>You have acquired Ninja Shadow!!"
			src.verbs += new /mob/Hatake/verb/NinjaShadow()
			src.learnedNinjaShadow = 1
		if(src.level>=1200&&!src.learnedflashteleport)
			src << "<B><font color = blue>You have acquired Flash Teleport!!"
			src.verbs += new /mob/Hatake/verb/flashteleport()
			src.learnedflashteleport = 1
	if(src.Clan == "Tenten")
		if(src.level>=200&&!src.learnedKageShuriken)
			src << "<B><font color = blue>You learned Kage Shuriken No Jutsu!"
			src.verbs += new /mob/shurikenmove/verb/KageShuriken()
			src.learnedKageShuriken = 1
		if(src.level>=800&&!src.learnedMeleeShuriken)
			src << "<B><font color = blue>You learned Shuriken Melee!"
			src.verbs += new /mob/shurikenmove/verb/MeleeShuriken()
			src.learnedMeleeShuriken = 1
	if(src.Clan == "Jiongu")
		if(src.level>=600&&!src.learnedStealHeart)
			src << "<B><font color = blue>You learned how to Steal Hearts!"
			src.verbs += new /mob/kakuzu/verb/StealHeart()
			src.learnedStealHeart = 1
		if(src.level>=500&&!src.learnedCheckHeart)
			src << "<B><font color = blue>You learned how to Check someones Heart Type!"
			src.verbs += new /mob/kakuzu/verb/CheckHeart()
			src.learnedCheckHeart = 1
		if(src.level>=400&&!src.learnedHeartArmShot)
			src << "<B><font color = blue>You learned Heart Arm Shot!"
			src.verbs += new /mob/kakuzu/verb/HeartArmShot()
			src.learnedHeartArmShot = 1
	if(src.Clan == "Konan")
		if(src.level>=300&&!src.learnedPaperWings)
			src << "<B><font color = blue>You learned Paper Wings!"
			src.verbs += new /mob/konan/verb/PaperWings()
			src.learnedPaperWings = 1
		if(src.level>=500&&!src.learnedPaperShuriken)
			src << "<B><font color = blue>You learned Paper Shuriken!"
			src.verbs += new /mob/konan/verb/PaperShuriken()
			src.learnedPaperShuriken = 1
		if(src.level>=900&&!src.learnedPaperShrowd)
			src << "<B><font color = blue>You learned Paper Shrowd!"
			src.verbs += new /mob/konan/verb/PaperShrowd()
			src.learnedPaperShrowd = 1
		if(src.level>=700&&!src.learnedShikigamiNoMaiScatter)
			src << "<B><font color = blue>You learned Shikigami No Mai(Scatter)!"
			src.verbs += new /mob/konan/verb/ShikigamiNoMaiScatter()
			src.learnedShikigamiNoMaiScatter = 1
		if(src.level>=2000&&!src.learnedShikigamiNoMaiFullScatter)
			src << "<B><font color = blue>You learned Shikigami No Mai (Full Scatter)!"
			src.verbs += new /mob/konan/verb/ShikigamiNoMaiFullScatter()
			src.learnedShikigamiNoMaiFullScatter = 1
	if(src.Clan == "Temari")
		if(src.level>=300&&!src.learnedKamaitachinoJutsu)
			src << "<B><font color = blue>You learned Kamaitachi no Jutsu!"
			src.verbs += new /mob/Temari/verb/KamaitachinoJutsu()
			src.learnedKamaitachinoJutsu = 1
		if(src.level>=1000&&!src.learnedKirikiriMai)
			src << "<B><font color = blue>You learned Kirikiri Mai!"
			src.verbs += new /mob/Temari/verb/KirikiriMai()
			src.learnedKirikiriMai = 1
		if(src.level>=1400&&!src.learnedDaikamaitachinoJutsu)
			src << "<B><font color = blue>You learned Daikamaitachi no Jutsu!"
			src.verbs += new /mob/Temari/verb/DaikamaitachinoJutsu()
			src.learnedDaikamaitachinoJutsu = 1
		if(src.level>=1800&&!src.learnedFanFlight)
			src << "<B><font color = blue>You learned Fan Flight!"
			src.verbs += new /mob/Temari/verb/FanFlight()
			src.learnedFanFlight = 1
	if(src.Clan == "Sakon/Ukon")
		if(src.level>=400&&!src.learnedMultiFistBarrage)
			src << "<B><font color = blue>You learned Multi Fist Barrage!"
			src.verbs += new /mob/SakonandUkon/verb/MultiFistBarrage()
			src.learnedMultiFistBarrage = 1
		if(src.level>=700&&!src.learnedRashomon)
			src << "<B><font color = blue>You learned Rashomon!"
			src.verbs += new /mob/SakonandUkon/verb/Rashomon()
			src.learnedRashomon = 1
		if(src.level>=800&&!src.learnedKiseiKikainoJutsu)
			src << "<B><font color = blue>You learned Kisei Kikai no Jutsu!"
			src.verbs += new /mob/SakonandUkon/verb/KiseiKikainoJutsu()
			src.learnedKiseiKikainoJutsu = 1
	if(src.Clan == "Tayuya")
		if(src.level>=800&&!src.learnedMateki)
			src << "<B><font color = blue>You learned Mateki!"
			src.verbs += new /mob/Tayuya/verb/Mateki()
			src.learnedMateki = 1
		if(src.level>=400&&!src.learnedMateki2)
			src << "<B><font color = blue>You learned Mateki Style2!"
			src.verbs += new /mob/Tayuya/verb/Mateki2()
			src.learnedMateki2 = 1
		if(src.level>=900&&!src.learnedMugenOnsaSoulSwipe)
			src << "<B><font color = blue>You learned Mugen Onsa Soul Swipe!"
			src.verbs += new /mob/Tayuya/verb/MugenOnsaSoulSwipe()
			src.learnedMugenOnsaSoulSwipe = 1
		if(src.level>=1400&&!src.learnedSummoningOne)
			src << "<B><font color = blue>You learned Summoning One !"
			src.verbs += new /mob/Tayuya/verb/SummoningOne()
			src.learnedSummoningOne = 1
		if(src.level>=2400&&!src.learnedSummoningTwo)
			src << "<B><font color = blue>You learned Summoning Two!"
			src.verbs += new /mob/Tayuya/verb/SummoningTwo()
			src.learnedSummoningTwo = 1
		if(src.level>=3400&&!src.learnedSummoningThree)
			src << "<B><font color = blue>You learned Summoning Three!"
			src.verbs += new /mob/Tayuya/verb/SummoningThree()
			src.learnedSummoningThree = 1
	if(src.Clan == "Jiroubou")
		if(src.level>=300&&!src.learnedHouShou)
			src << "<B><font color = blue>You learned HouShou!"
			src.verbs += new /mob/Jiroubou/verb/HouShou()
			src.learnedHouShou = 1
		if(src.level>=500&&!src.learnedAtsuShou)
			src << "<B><font color = blue>You learned AtsuShou!"
			src.verbs += new /mob/Jiroubou/verb/AtsuShou()
			src.learnedAtsuShou = 1
		if(src.level>=700&&!src.learnedShouGekiShou)
			src << "<B><font color = blue>You learned ShouGekiShou!"
			src.verbs += new /mob/Jiroubou/verb/ShouGekiShou()
			src.learnedShouGekiShou = 1
		if(src.level>=1000&&!src.learnedGanGeki)
			src << "<B><font color = blue>You learned GanGeki!"
			src.verbs += new /mob/Jiroubou/verb/GanGeki()
			src.learnedGanGeki = 1
		if(src.level>=1600&&!src.learnedDorodomu)
			src << "<B><font color = blue>You learned Dorodomu!"
			src.verbs += new /mob/Jiroubou/verb/Dorodomu()
			src.learnedDorodomu = 1
	if(src.Clan == "Fudou")
		if(src.level>=300&&!src.learnedHouShou)
			src << "<B><font color = blue>You learned HouShou!"
			src.verbs += new /mob/Jiroubou/verb/HouShou()
			src.learnedHouShou = 1
		if(src.level>=1600&&!src.learnedDorodomu)
			src << "<B><font color = blue>You learned Dorodomu!"
			src.verbs += new /mob/Jiroubou/verb/Dorodomu()
			src.learnedDorodomu = 1
	if(src.Clan == "Kidomaru")
		if(src.level>=300&&!src.learnedKumoNento)
			src << "<B><font color = blue>You learned Kumo Nento!"
			src.verbs += new /mob/Kidomaru/verb/KumoNento()
			src.learnedKumoNento = 1
		if(src.level>=600&&!src.learnedKumoNenkin1)
			src << "<B><font color = blue>You learned Kumo Nenkin1!"
			src.verbs += new /mob/Kidomaru/verb/KumoNenkin1()
			src.learnedKumoNenkin1 = 1
		if(src.level>=900&&!src.learnedKumoMayu)
			src << "<B><font color = blue>You learned Kumo Mayu!"
			src.verbs += new /mob/Kidomaru/verb/KumoMayu()
			src.learnedKumoMayu = 1
		if(src.level>=1200&&!src.learnedKumoSoiki)
			src << "<B><font color = blue>You learned Kumo Soiki!"
			src.verbs += new /mob/Kidomaru/verb/KumoSoiki()
			src.learnedKumoSoiki = 1
		if(src.level>=1350&&!src.learnedAmagumo)
			src << "<B><font color = blue>You learned Amagumo!"
			src.verbs += new /mob/Kidomaru/verb/Amagumo()
			src.learnedAmagumo = 1
		if(src.level>=1150&&!src.learnedGoldenArmor)
			src << "<B><font color = blue>You learned Golden Armor!"
			src.verbs += new /mob/Kidomaru/verb/GoldenArmor()
			src.learnedGoldenArmor = 1
		if(src.level>=750&&!src.learnedGoldenBow)
			src << "<B><font color = blue>You learned Golden Bow!"
			src.verbs += new /mob/Kidomaru/verb/GoldenBow()
			src.learnedGoldenBow = 1
	if(src.Clan == "Yoroi")
		if(src.level>=300&&!src.learnedChakuraKyuinJutsu)
			src << "<B><font color = blue>You learned Chakura Kyuin Jutsu!"
			src.verbs += new /mob/Yoroi/verb/ChakuraKyuinJutsu()
			src.learnedChakuraKyuinJutsu = 1
	if(src.Clan == "Toad Sage")
		if(src.level>=1200&&!src.learnedYomiNuma)
			src << "<B><font color = blue>You learned Yomi Numa!"
			src.verbs += new /mob/ToadSage/verb/YomiNuma()
			src.learnedYomiNuma = 1
		if(src.level>=600&&!src.learnedHariJizo)
			src << "<B><font color = blue>You learned Hari Jizo!"
			src.verbs += new /mob/ToadSage/verb/HariJizo()
			src.learnedHariJizo = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=1300&&!src.learnedOodamaRasengan&&RasenganU>=50)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
	if(src.Clan == "Chakra")
		if(src.level>=300&&!src.learnedChakuraKyuinJutsu)
			src << "<B><font color = blue>You learned Chakura Kyuin Jutsu!"
			src.verbs += new /mob/Yoroi/verb/ChakuraKyuinJutsu()
			src.learnedChakuraKyuinJutsu = 1
		if(src.level>=1200&&!src.learnedYomiNuma)
			src << "<B><font color = blue>You learned Yomi Numa!"
			src.verbs += new /mob/ToadSage/verb/YomiNuma()
			src.learnedYomiNuma = 1
		if(src.level>=600&&!src.learnedHariJizo)
			src << "<B><font color = blue>You learned Hari Jizo!"
			src.verbs += new /mob/ToadSage/verb/HariJizo()
			src.learnedHariJizo = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=1300&&!src.learnedOodamaRasengan&&RasenganU>=0)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
	if(src.Clan == "Orochimaru")
		if(src.level>=1700&&!src.learnedFushiTensei)
			src << "<B><font color = blue>You learned Fushi Tensei!"
			src.verbs += new /mob/Orochimaru/verb/FushiTensei()
			src.learnedFushiTensei = 1
		if(src.level>=700&&!src.learnedDaitoppa)
			src << "<B><font color = blue>You learned Daitoppa!"
			src.verbs += new /mob/Orochimaru/verb/Daitoppa()
			src.learnedDaitoppa = 1
		if(src.level>=700&&!src.learnedLegendaryKusangi)
			src << "<B><font color = blue>You learned to use the Legendary Kusangi!"
			src.verbs += new /mob/Orochimaru/verb/LegendaryKusangi()
			src.learnedLegendaryKusangi = 1
		if(src.level>=1200&&!src.learnedRashomon)
			src << "<B><font color = blue>You learned Rashomon!"
			src.verbs += new /mob/SakonandUkon/verb/Rashomon()
			src.learnedRashomon = 1
	if(src.Clan == "Zetsu")
		if(src.level>=700&&!src.learnedBambooWall)
			src << "<B><font color = blue>You learned Bamboo Wall!"
			src.verbs += new /mob/zetsu/verb/BambooWall()
			src.learnedBambooWall = 1
		if(src.level>=400&&!src.learnedBambooStrike)
			src << "<B><font color = blue>You learned Bamboo Strike!"
			src.verbs += new /mob/zetsu/verb/BambooStrike()
			src.learnedBambooStrike = 1
		if(src.level>=1200&&!src.learnedVineTrap)
			src << "<B><font color = blue>You learned how to set Vine Traps!"
			src.verbs += new /mob/zetsu/verb/VineTrap()
			src.learnedVineTrap = 1
		if(src.level>=1400&&!src.learnedVineKyuu)
			src << "<B><font color = blue>You learned Vine Kyuu!"
			src.verbs += new /mob/zetsu/verb/VineKyuu()
			src.learnedVineKyuu = 1
		if(src.level>=1600&&!src.learnedVineSousou)
			src << "<B><font color = blue>You learned Vine Sousou!"
			src.verbs += new /mob/zetsu/verb/VineSousou()
			src.learnedVineSousou = 1
		if(src.level>=1800&&!src.learnedGoUnderground)
			src << "<B><font color = blue>You learned how to go underground!"
			src.verbs += new /mob/zetsu/verb/GoUnderground()
			src.learnedGoUnderground = 1
		if(src.level>=2350&&!src.learnedVineField)
			src << "<B><font color = blue>You learned how to create a Vine Field!"
			src.verbs += new /mob/zetsu/verb/VineField()
			src.learnedVineField = 1
	if(src.Clan == "Yuuhi")
		if(src.level>=700&&!src.learnedJubakuSatsu)
			src << "<B><font color = blue>You learned Jubaku Satsu!"
			src.verbs += new /mob/Yuuhi/verb/JubakuSatsu()
			src.learnedJubakuSatsu = 1
		if(src.level>=900&&!src.learnedPetalEscape)
			src << "<B><font color = blue>You learned Petal Escape!"
			src.verbs += new /mob/Yuuhi/verb/PetalEscape()
			src.learnedPetalEscape = 1
		if(src.level>=1400&&!src.learnedPetalDissolve)
			src << "<B><font color = blue>You learned Petal Dissolve!"
			src.verbs += new /mob/Yuuhi/verb/PetalDissolve()
			src.learnedPetalDissolve = 1
	if(src.Clan == "Gurin")
		if(src.level>=1500&&!src.learnedCrystalSummoning)
			src << "<B><font color = blue>You learned Crystal Summoning!"
			src.verbs += new /mob/Gurin/verb/CrystalSummoning()
			src.learnedCrystalSummoning = 1
		if(src.level>=900&&!src.learnedCrystalBlade)
			src << "<B><font color = blue>You learned Crystal Blade!"
			src.verbs += new /mob/Gurin/verb/CrystalBlade()
			src.learnedCrystalBlade = 1
		if(src.level>=2300&&!src.learnedCrystalStrike)
			src << "<B><font color = blue>You learned Crystal Strike!"
			src.verbs += new /mob/Gurin/verb/CrystalStrike()
			src.learnedCrystalStrike = 1
		if(src.level>=1300&&!src.learnedCrystalKyuu)
			src << "<B><font color = blue>You learned Crystal Kyuu!"
			src.verbs += new /mob/Gurin/verb/CrystalKyuu()
			src.learnedCrystalKyuu = 1
	if(src.Clan == "Fuuma")
		if(src.level>=500&&!src.learnedChakraStrings)
			src << "<B><font color = blue>You learned Chakra Strings!"
			src.verbs += new /mob/fuuma/verb/ChakraStrings()
			src.learnedChakraStrings = 1
		if(src.level>=4500&&!src.learnedChakraCoffin)
			src << "<B><font color = blue>You learned Chakra Coffin!"
			src.verbs += new /mob/fuuma/verb/ChakraCoffin()
			src.learnedChakraCoffin = 1
	if(src.Clan == "Sora")
		if(src.level>=8500&&!src.learnedWindPalm)
			src << "<B><font color = blue>You learned Wind Palm!"
			src.verbs += new /mob/sora/verb/WindPalm()
			src.learnedWindPalm = 1
		if(src.level>=2500&&!src.learnedWavePalm)
			src << "<B><font color = blue>You learned Wave Palm!"
			src.verbs += new /mob/sora/verb/WavePalm()
			src.learnedWavePalm = 1
		if(src.level>=4500&&!src.learnedFlyingSwallow)
			src << "<B><font color = blue>You learned Flying Swallow!"
			src.verbs += new /mob/sora/verb/FlyingSwallow()
			src.learnedFlyingSwallow = 1
	if(src.Clan == "Juugo")
		if(src.level>=1500&&!src.learnedGroundCrash)
			src << "<B><font color = blue>You learned Ground Crashing Palm!"
			src.verbs += new /mob/juugo/verb/GroundCrash()
			src.learnedGroundCrash = 1
		if(src.level>=2500&&!src.learnedPalmRam)
			src << "<B><font color = blue>You learned Palm Raming Spin!"
			src.verbs += new /mob/juugo/verb/PalmRam()
			src.learnedPalmRam = 1
	if(src.Clan == "Nadare")
		if(src.level>=2000&&!src.learnedIceWhale)
			src << "<B><font color = blue>You learned Ice Whale!"
			src.verbs += new /mob/Nadare/verb/IceWhale()
			src.learnedIceWhale = 1
	if(src.Clan == "Karin")
		if(src.level>=1500&&!src.learnedSence)
			src << "<B><font color = blue>You learned to Sence others locations!"
			src.verbs += new /mob/Karin/verb/Sence()
			src.learnedSence = 1
		if(src.level>=2500&&!src.learnedSmellChakra)
			src << "<B><font color = blue>You learned to Smell Chakra and others locations!"
			src.verbs += new /mob/Karin/verb/SmellChakra()
			src.learnedSmellChakra = 1
		if(src.level>=3000&&!src.learnedChakraDestruct)
			src << "<B><font color = blue>You learned Chakra Destruct!"
			src.verbs += new /mob/Karin/verb/ChakraDestruct()
			src.learnedChakraDestruct = 1
	if(src.Clan == "Amachi")
		if(src.level>=1500&&!src.learnedKaimaForm)
			src << "<B><font color = blue>You learned Kaima Form!"
			src.verbs += new /mob/Amachi/verb/KaimaForm()
			src.learnedKaimaForm = 1
		if(src.level>=800&&!src.learnedSuiryudanNoJutsu)
			src<<"<b><font color=blue> You have learned Suiryudan No Jutsu!"
			src.verbs += new /mob/Momochi/verb/SuiryudanNoJutsu()
			src.learnedSuiryudanNoJutsu = 1
		if(src.level>=1300&&!src.learnedBakusuiShoha)
			src<<"<b><font color=blue> You have learned Bakusui Shoha!"
			src.verbs += new /mob/Hoshigaki/verb/BakusuiShoha()
			src.learnedBakusuiShoha = 1
		if(src.level>=650&&!src.learnedSuikodannoJutsu)
			src<<"<b><font color=blue> You have learned Suikodan no Jutsu!"
			src.verbs += new /mob/Hoshigaki/verb/SuikodannoJutsu()
			src.learnedSuikodannoJutsu = 1
	if(src.Clan == "Baki")
		if(src.level>=2850&&!src.learnedBladeofWind)
			src<<"<b><font color=blue> You have learned Blade of Wind!"
			src.verbs += new /mob/Baki/verb/BladeofWind()
			src.learnedBladeofWind = 1
		if(src.level>=1850&&!src.learnedBladeHurricane)
			src<<"<b><font color=blue> You have learned Blade of Wind Hurricane!"
			src.verbs += new /mob/Baki/verb/BladeHurricane()
			src.learnedBladeHurricane = 1
	if(src.Clan == "Fuka")
		if(src.level>=2850&&!src.learnedShikiTenshin)
			src<<"<b><font color=blue> You have learned Shiki Tenshin!"
			src.verbs += new /mob/Fuka/verb/ShikiTenshin()
			src.learnedShikiTenshin = 1
		if(src.level>=1850&&!src.learnedMudIndulgence)
			src<<"<b><font color=blue> You have learned Mud Indulgence!"
			src.verbs += new /mob/Fuka/verb/MudIndulgence()
			src.learnedMudIndulgence = 1

mob/proc/FirstElementCheck()
	if(src.FirstElement == "Suiton")
		if(src.level>=300&&!src.learnedSuitonSuiryuudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suiryuudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuiryuudannoJutsu()
			src.learnedSuitonSuiryuudannoJutsu = 1
		if(src.level>=700&&!src.learnedSuitonDaibakufunoJutsu)
			src << "<B><font color = blue>You learned Suiton Daibakufu no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
			src.learnedSuitonDaibakufunoJutsu = 1
		if(src.level>=1300&&!src.learnedSuitonSuikoudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suikoudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
			src.learnedSuitonSuikoudannoJutsu = 1
		if(src.level>=1700&&!src.learnedSuitonSummmoning)
			src << "<B><font color = blue>You learned Suiton Summmoning!"
			src.verbs += new /mob/suiton/verb/SuitonSummmoning()
			src.learnedSuitonSummmoning = 1
	if(src.FirstElement == "Fuuton")
		if(src.level>=300&&!src.learnedFuutonKazeDangan)
			src << "<B><font color = blue>You learned Fuuton Kaze Dangan!"
			src.verbs += new /mob/fuuton/verb/FuutonKazeDangan()
			src.learnedFuutonKazeDangan = 1
		if(src.level>=700&&!src.learnedFuutonRenkuudan)
			src << "<B><font color = blue>You learned Fuuton Renkuudan!"
			src.verbs += new /mob/fuuton/verb/FuutonRenkuudan()
			src.learnedFuutonRenkuudan = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=1300&&!src.learnedFuuton_Daitoppa)
			src << "<B><font color = blue>You learned Fuuton Daitoppa!"
			src.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
			src.learnedFuuton_Daitoppa = 1
		if(src.level>=1800&&!src.learnedOodamaRasengan&&RasenganU>=50)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
		if(src.level>=1200&&!src.learnedRasenRengan&&RasenganU>=25)
			src << "<B><font color = blue>You learned Rasen Rengan!!"
			src.verbs += new /mob/jutsu/verb/RasenRengan()
			src.learnedRasenRengan = 1
		if(src.level>=3200&&!src.learnedFuutonRasengan&&RasenRenganU>=85)
			src << "<B><font color = blue>You learned Fuuton Rasengan!!"
			src.verbs += new /mob/jutsu/verb/FuutonRasengan()
			src.learnedFuutonRasengan = 1
	if(src.FirstElement == "Doton")
		if(src.level>=300&&!src.learnedDotonDoryoDango)
			src << "<B><font color = blue>You learned Doton Doryo Dango!"
			src.verbs += new /mob/doton/verb/DotonDoryoDango()
			src.learnedDotonDoryoDango = 1
		if(src.level>=700&&!src.learnedDotonDoryuuheki)
			src << "<B><font color = blue>You learned Doton Doryuuheki!"
			src.verbs += new /mob/doton/verb/DotonDoryuuheki()
			src.learnedDotonDoryuuheki = 1
		if(src.level>=1300&&!src.learnedDotonDoryuudan)
			src << "<B><font color = blue>You learned Doton Doryuudan!"
			src.verbs += new /mob/doton/verb/DotonDoryuudan()
			src.learnedDotonDoryuudan = 1
	if(src.FirstElement == "Raiton")
		if(src.level>=300&&!src.learnedRaikyuu)
			src << "<B><font color = blue>You learned Raikyuu No Jutsu!"
			src.verbs += new /mob/rai/verb/Raikyuu()
			src.learnedRaikyuu = 1
		if(src.level>=700&&!src.learnedRairyuuNoTatsumaki)
			src << "<B><font color = blue>You learned Rairyuu No Tatsumaki!"
			src.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			src.learnedRairyuuNoTatsumaki = 1
		if(src.level>=1300&&!src.learnedRairyuuNoTatsumaki)
			src << "<B><font color = blue>You learned Rairyuu No Tatsumaki!"
			src.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			src.learnedRairyuuNoTatsumaki = 1
		if(src.level>=1200&&!src.learnedChidori)
			src << "<B><font color = blue>You learned Chidori!!"
			src.verbs += new /mob/jutsu/verb/Chidori()
			src.learnedChidori = 1
		if(src.level>=2200&&!src.learnedRaikiri&&src.ChidoriU>=25)
			src << "<B><font color = blue>You learned Raikiri!!"
			src.verbs += new /mob/jutsu/verb/Raikiri()
			src.learnedRaikiri = 1
		if(src.level>=3200&&!src.learnedDoubleRaikiri&&src.RaikiriU>=75)
			src << "<B><font color = blue>You learned Double Raikiri!!"
			src.verbs += new /mob/jutsu/verb/DoubleRaikiri()
			src.learnedDoubleRaikiri = 1
	if(src.FirstElement == "Katon")
		if(src.level>=300&&!src.learnedKatonGoukakyuu)
			src << "<B><font color = blue>You learned Katon Goukakyuu!"
			src.verbs += new /mob/katon/verb/KatonGoukakyuu()
			src.learnedKatonGoukakyuu = 1
		if(src.level>=700&&!src.learnedKatonHousenka)
			src << "<B><font color = blue>You learned Katon Housenka!"
			src.verbs += new /mob/katon/verb/KatonHousenka()
			src.learnedKatonHousenka = 1
		if(src.level>=1300&&!src.learnedKatonRyuukanoJutsu)
			src << "<B><font color = blue>You learned Katon Ryuuka no Jutsu!"
			src.verbs += new /mob/Katon/verb/KatonRyuukanoJutsu()
			src.learnedKatonRyuukanoJutsu = 1
		if(src.level>=1700&&!src.learnedKatonKaryuuEndan)
			src << "<B><font color = blue>You learned Katon Karyuu Endan!"
			src.verbs += new /mob/katon/verb/KatonKaryuuEndan()
			src.learnedKatonKaryuuEndan = 1

mob/proc/SecondElementCheck()
	if(src.SecondElement == "Katon")
		if(src.level>=300&&!src.learnedKatonGoukakyuu)
			src << "<B><font color = blue>You learned Katon Goukakyuu!"
			src.verbs += new /mob/katon/verb/KatonGoukakyuu()
			src.learnedKatonGoukakyuu = 1
		if(src.level>=700&&!src.learnedKatonHousenka)
			src << "<B><font color = blue>You learned Katon Housenka!"
			src.verbs += new /mob/katon/verb/KatonHousenka()
			src.learnedKatonHousenka = 1
		if(src.level>=1300&&!src.learnedKatonRyuukanoJutsu)
			src << "<B><font color = blue>You learned Katon Ryuuka no Jutsu!"
			src.verbs += new /mob/Katon/verb/KatonRyuukanoJutsu()
			src.learnedKatonRyuukanoJutsu = 1
		if(src.level>=1700&&!src.learnedKatonKaryuuEndan)
			src << "<B><font color = blue>You learned Katon Karyuu Endan!"
			src.verbs += new /mob/katon/verb/KatonKaryuuEndan()
			src.learnedKatonKaryuuEndan = 1
	if(src.SecondElement == "Raiton")
		if(src.level>=300&&!src.learnedRaikyuu)
			src << "<B><font color = blue>You learned Raikyuu No Jutsu!"
			src.verbs += new /mob/rai/verb/Raikyuu()
			src.learnedRaikyuu = 1
		if(src.level>=700&&!src.learnedRairyuuNoTatsumaki)
			src << "<B><font color = blue>You learned Rairyuu No Tatsumaki!"
			src.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			src.learnedRairyuuNoTatsumaki = 1
		if(src.level>=1300&&!src.learnedRairyuuNoTatsumaki)
			src << "<B><font color = blue>You learned Rairyuu No Tatsumaki!"
			src.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			src.learnedRairyuuNoTatsumaki = 1
		if(src.level>=1200&&!src.learnedChidori)
			src << "<B><font color = blue>You learned Chidori!!"
			src.verbs += new /mob/jutsu/verb/Chidori()
			src.learnedChidori = 1
		if(src.level>=3200&&!src.learnedDoubleRaikiri&&src.RaikiriU>=75)
			src << "<B><font color = blue>You learned Double Raikiri!!"
			src.verbs += new /mob/jutsu/verb/DoubleRaikiri()
			src.learnedDoubleRaikiri = 1
		if(src.level>=2200&&!src.learnedRaikiri&&src.ChidoriU>=25)
			src << "<B><font color = blue>You learned Raikiri!!"
			src.verbs += new /mob/jutsu/verb/Raikiri()
			src.learnedRaikiri = 1
	if(src.SecondElement == "Doton")
		if(src.level>=300&&!src.learnedDotonDoryoDango)
			src << "<B><font color = blue>You learned Doton Doryo Dango!"
			src.verbs += new /mob/doton/verb/DotonDoryoDango()
			src.learnedDotonDoryoDango = 1
		if(src.level>=700&&!src.learnedDotonDoryuuheki)
			src << "<B><font color = blue>You learned Doton Doryuuheki!"
			src.verbs += new /mob/doton/verb/DotonDoryuuheki()
			src.learnedDotonDoryuuheki = 1
		if(src.level>=1300&&!src.learnedDotonDoryuudan)
			src << "<B><font color = blue>You learned Doton Doryuudan!"
			src.verbs += new /mob/doton/verb/DotonDoryuudan()
			src.learnedDotonDoryuudan = 1
	if(src.SecondElement == "Fuuton")
		if(src.level>=300&&!src.learnedFuutonKazeDangan)
			src << "<B><font color = blue>You learned Fuuton Kaze Dangan!"
			src.verbs += new /mob/fuuton/verb/FuutonKazeDangan()
			src.learnedFuutonKazeDangan = 1
		if(src.level>=700&&!src.learnedFuutonRenkuudan)
			src << "<B><font color = blue>You learned Fuuton Renkuudan!"
			src.verbs += new /mob/fuuton/verb/FuutonRenkuudan()
			src.learnedFuutonRenkuudan = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=1300&&!src.learnedFuuton_Daitoppa)
			src << "<B><font color = blue>You learned Fuuton Daitoppa!"
			src.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
			src.learnedFuuton_Daitoppa = 1
		if(src.level>=1800&&!src.learnedOodamaRasengan&&RasenganU>=50)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
		if(src.level>=1200&&!src.learnedRasenRengan&&RasenganU>=25)
			src << "<B><font color = blue>You learned Rasen Rengan!!"
			src.verbs += new /mob/jutsu/verb/RasenRengan()
			src.learnedRasenRengan = 1
		if(src.level>=3200&&!src.learnedFuutonRasengan&&RasenRenganU>=85)
			src << "<B><font color = blue>You learned Fuuton Rasengan!!"
			src.verbs += new /mob/jutsu/verb/FuutonRasengan()
			src.learnedFuutonRasengan = 1
	if(src.SecondElement == "Suiton")
		if(src.level>=300&&!src.learnedSuitonSuiryuudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suiryuudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuiryuudannoJutsu()
			src.learnedSuitonSuiryuudannoJutsu = 1
		if(src.level>=700&&!src.learnedSuitonDaibakufunoJutsu)
			src << "<B><font color = blue>You learned Suiton Daibakufu no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
			src.learnedSuitonDaibakufunoJutsu = 1
		if(src.level>=1700&&!src.learnedSuitonSummmoning)
			src << "<B><font color = blue>You learned Suiton Summmoning!"
			src.verbs += new /mob/suiton/verb/SuitonSummmoning()
			src.learnedSuitonSummmoning = 1
		if(src.level>=1300&&!src.learnedSuitonSuikoudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suikoudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
			src.learnedSuitonSuikoudannoJutsu = 1

mob/proc/ThirdElementCheck()
	if(src.ThirdElement == "Suiton")
		if(src.level>=700&&!src.learnedSuitonDaibakufunoJutsu)
			src << "<B><font color = blue>You learned Suiton Daibakufu no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
			src.learnedSuitonDaibakufunoJutsu = 1
		if(src.level>=1700&&!src.learnedSuitonSummmoning)
			src << "<B><font color = blue>You learned Suiton Summmoning!"
			src.verbs += new /mob/suiton/verb/SuitonSummmoning()
			src.learnedSuitonSummmoning = 1
		if(src.level>=1300&&!src.learnedSuitonSuikoudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suikoudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
			src.learnedSuitonSuikoudannoJutsu = 1
	if(src.ThirdElement == "Fuuton")
		if(src.level>=1300&&!src.learnedFuuton_Daitoppa)
			src << "<B><font color = blue>You learned Fuuton Daitoppa!"
			src.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
			src.learnedFuuton_Daitoppa = 1
		if(src.level>=1800&&!src.learnedOodamaRasengan&&RasenganU>=50)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=1200&&!src.learnedRasenRengan&&RasenganU>=25)
			src << "<B><font color = blue>You learned Rasen Rengan!!"
			src.verbs += new /mob/jutsu/verb/RasenRengan()
			src.learnedRasenRengan = 1
		if(src.level>=3200&&!src.learnedFuutonRasengan&&RasenRenganU>=85)
			src << "<B><font color = blue>You learned Fuuton Rasengan!!"
			src.verbs += new /mob/jutsu/verb/FuutonRasengan()
			src.learnedFuutonRasengan = 1
	if(src.ThirdElement == "Doton")
		if(src.level>=1300&&!src.learnedDotonDoryuudan)
			src << "<B><font color = blue>You learned Doton Doryuudan!"
			src.verbs += new /mob/doton/verb/DotonDoryuudan()
			src.learnedDotonDoryuudan = 1
	if(src.ThirdElement == "Raiton")
		if(src.level>=300&&!src.learnedRaikyuu)
			src << "<B><font color = blue>You learned Raikyuu No Jutsu!"
			src.verbs += new /mob/rai/verb/Raikyuu()
			src.learnedRaikyuu = 1
		if(src.level>=1200&&!src.learnedChidori)
			src << "<B><font color = blue>You learned Chidori!!"
			src.verbs += new /mob/jutsu/verb/Chidori()
			src.learnedChidori = 1
		if(src.level>=3200&&!src.learnedDoubleRaikiri&&src.RaikiriU>=75)
			src << "<B><font color = blue>You learned Double Raikiri!!"
			src.verbs += new /mob/jutsu/verb/DoubleRaikiri()
			src.learnedDoubleRaikiri = 1
		if(src.level>=2200&&!src.learnedRaikiri&&src.ChidoriU>=25)
			src << "<B><font color = blue>You learned Raikiri!!"
			src.verbs += new /mob/jutsu/verb/Raikiri()
			src.learnedRaikiri = 1
	if(src.ThirdElement == "Katon")
		if(src.level>=300&&!src.learnedKatonGoukakyuu)
			src << "<B><font color = blue>You learned Katon Goukakyuu!"
			src.verbs += new /mob/katon/verb/KatonGoukakyuu()
			src.learnedKatonGoukakyuu = 1
		if(src.level>=700&&!src.learnedKatonHousenka)
			src << "<B><font color = blue>You learned Katon Housenka!"
			src.verbs += new /mob/katon/verb/KatonHousenka()
			src.learnedKatonHousenka = 1

mob/proc/ForthElementCheck()
	if(src.ForthElement == "Suiton")
		if(src.level>=700&&!src.learnedSuitonDaibakufunoJutsu)
			src << "<B><font color = blue>You learned Suiton Daibakufu no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
			src.learnedSuitonDaibakufunoJutsu = 1
		if(src.level>=1700&&!src.learnedSuitonSummmoning)
			src << "<B><font color = blue>You learned Suiton Summmoning!"
			src.verbs += new /mob/suiton/verb/SuitonSummmoning()
			src.learnedSuitonSummmoning = 1
		if(src.level>=1300&&!src.learnedSuitonSuikoudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suikoudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
			src.learnedSuitonSuikoudannoJutsu = 1
	if(src.ForthElement == "Fuuton")
		if(src.level>=1300&&!src.learnedFuuton_Daitoppa)
			src << "<B><font color = blue>You learned Fuuton Daitoppa!"
			src.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
			src.learnedFuuton_Daitoppa = 1
		if(src.level>=1800&&!src.learnedOodamaRasengan&&RasenganU>=50)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
		if(src.level>=1200&&!src.learnedRasenRengan&&RasenganU>=25)
			src << "<B><font color = blue>You learned Rasen Rengan!!"
			src.verbs += new /mob/jutsu/verb/RasenRengan()
			src.learnedRasenRengan = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=3200&&!src.learnedFuutonRasengan&&RasenRenganU>=85)
			src << "<B><font color = blue>You learned Fuuton Rasengan!!"
			src.verbs += new /mob/jutsu/verb/FuutonRasengan()
			src.learnedFuutonRasengan = 1
	if(src.ForthElement == "Doton")
		if(src.level>=1300&&!src.learnedDotonDoryuudan)
			src << "<B><font color = blue>You learned Doton Doryuudan!"
			src.verbs += new /mob/doton/verb/DotonDoryuudan()
			src.learnedDotonDoryuudan = 1
	if(src.ForthElement == "Raiton")
		if(src.level>=300&&!src.learnedRaikyuu)
			src << "<B><font color = blue>You learned Raikyuu No Jutsu!"
			src.verbs += new /mob/rai/verb/Raikyuu()
			src.learnedRaikyuu = 1
		if(src.level>=1200&&!src.learnedChidori)
			src << "<B><font color = blue>You learned Chidori!!"
			src.verbs += new /mob/jutsu/verb/Chidori()
			src.learnedChidori = 1
		if(src.level>=3200&&!src.learnedDoubleRaikiri&&src.RaikiriU>=75)
			src << "<B><font color = blue>You learned Double Raikiri!!"
			src.verbs += new /mob/jutsu/verb/DoubleRaikiri()
			src.learnedDoubleRaikiri = 1
		if(src.level>=2200&&!src.learnedRaikiri&&src.ChidoriU>=25)
			src << "<B><font color = blue>You learned Raikiri!!"
			src.verbs += new /mob/jutsu/verb/Raikiri()
			src.learnedRaikiri = 1
	if(src.ForthElement == "Katon")
		if(src.level>=300&&!src.learnedKatonGoukakyuu)
			src << "<B><font color = blue>You learned Katon Goukakyuu!"
			src.verbs += new /mob/katon/verb/KatonGoukakyuu()
			src.learnedKatonGoukakyuu = 1
		if(src.level>=700&&!src.learnedKatonHousenka)
			src << "<B><font color = blue>You learned Katon Housenka!"
			src.verbs += new /mob/katon/verb/KatonHousenka()
			src.learnedKatonHousenka = 1

mob/proc/FifthElementCheck()
	if(src.FifthElement == "Suiton")
		if(src.level>=700&&!src.learnedSuitonDaibakufunoJutsu)
			src << "<B><font color = blue>You learned Suiton Daibakufu no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
			src.learnedSuitonDaibakufunoJutsu = 1
		if(src.level>=1700&&!src.learnedSuitonSummmoning)
			src << "<B><font color = blue>You learned Suiton Summmoning!"
			src.verbs += new /mob/suiton/verb/SuitonSummmoning()
			src.learnedSuitonSummmoning = 1
		if(src.level>=1300&&!src.learnedSuitonSuikoudannoJutsu)
			src << "<B><font color = blue>You learned Suiton Suikoudan no Jutsu!"
			src.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
			src.learnedSuitonSuikoudannoJutsu = 1
	if(src.FifthElement == "Fuuton")
		if(src.level>=1300&&!src.learnedFuuton_Daitoppa)
			src << "<B><font color = blue>You learned Fuuton Daitoppa!"
			src.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
			src.learnedFuuton_Daitoppa = 1
		if(src.level>=1800&&!src.learnedOodamaRasengan&&RasenganU>=50)
			src << "<B><font color = blue>You learned Oodama Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Oodama_Rasengan()
			src.learnedOodamaRasengan = 1
		if(src.level>=1200&&!src.learnedRasenRengan&&RasenganU>=25)
			src << "<B><font color = blue>You learned Rasen Rengan!!"
			src.verbs += new /mob/jutsu/verb/RasenRengan()
			src.learnedRasenRengan = 1
		if(src.level>=800&&!src.learnedRasengan)
			src << "<B><font color = blue>You learned Rasengan!!"
			src.verbs += new /mob/jutsu/verb/Rasengan()
			src.learnedRasengan = 1
		if(src.level>=3200&&!src.learnedFuutonRasengan&&RasenRenganU>=85)
			src << "<B><font color = blue>You learned Fuuton Rasengan!!"
			src.verbs += new /mob/jutsu/verb/FuutonRasengan()
			src.learnedFuutonRasengan = 1
	if(src.FifthElement == "Doton")
		if(src.level>=1300&&!src.learnedDotonDoryuudan)
			src << "<B><font color = blue>You learned Doton Doryuudan!"
			src.verbs += new /mob/doton/verb/DotonDoryuudan()
			src.learnedDotonDoryuudan = 1
	if(src.FifthElement == "Raiton")
		if(src.level>=300&&!src.learnedRaikyuu)
			src << "<B><font color = blue>You learned Raikyuu No Jutsu!"
			src.verbs += new /mob/rai/verb/Raikyuu()
			src.learnedRaikyuu = 1
		if(src.level>=1200&&!src.learnedChidori)
			src << "<B><font color = blue>You learned Chidori!!"
			src.verbs += new /mob/jutsu/verb/Chidori()
			src.learnedChidori = 1
		if(src.level>=3200&&!src.learnedDoubleRaikiri&&src.RaikiriU>=75)
			src << "<B><font color = blue>You learned Double Raikiri!!"
			src.verbs += new /mob/jutsu/verb/DoubleRaikiri()
			src.learnedDoubleRaikiri = 1
		if(src.level>=2200&&!src.learnedRaikiri&&src.ChidoriU>=25)
			src << "<B><font color = blue>You learned Raikiri!!"
			src.verbs += new /mob/jutsu/verb/Raikiri()
			src.learnedRaikiri = 1
	if(src.FifthElement == "Katon")
		if(src.level>=300&&!src.learnedKatonGoukakyuu)
			src << "<B><font color = blue>You learned Katon Goukakyuu!"
			src.verbs += new /mob/katon/verb/KatonGoukakyuu()
			src.learnedKatonGoukakyuu = 1
		if(src.level>=700&&!src.learnedKatonHousenka)
			src << "<B><font color = blue>You learned Katon Housenka!"
			src.verbs += new /mob/katon/verb/KatonHousenka()
			src.learnedKatonHousenka = 1
mob/proc/JutsuCheck()
	if(src.level>=1500&&!src.learnedMieMie)
		if(prob(50))
			src << "<B><font color = blue>You learned Mei Mei No Jutsu!!"
			src.verbs += new /mob/jutsu/verb/MieMie()
			src.learnedMieMie = 1
		else
			src<<"<b><font color=red>You failed to learn Mei Mei No Jutsu.</font>"
			src.learnedMieMie=1
	if(src.level>=250&&!src.learnedNemurihane)
		if(prob(50))
			src << "<B><font color = blue>You learned Nemurihane!!"
			src.verbs += new /mob/jutsu/verb/Nemurihane()
			src.learnedNemurihane = 1
		else
			src<<"<b><font color=red>You failed to learn Nemurihane.</font>"
			src.learnedNemurihane=1

mob/var
	learnedSharingan =0
	learnedKatonGoukakyuu = 0
	learnedKatonHousenka = 0
	learnedKatonKaryuuEndan = 0
	learnedKirin = 0
	learnedCrowDepartGenjutsu = 0
	learnedMangekyouPrep = 0
	learnedmangekyoustealleft = 0
	learnedSunaShuriken = 0
	learnedSunaShushinNoJutsu = 0
	learnedSandSawarabi = 0
	learnedSandSphere = 0
	learnedSunaBunshinNoJutsu = 0
	learnedSabakuKyuu = 0
	learnedSabakuSousou = 0
	learnedSunaArmor = 0
	learnedSunaShower = 0
	learnedSunaTsunami = 0
	learnedClayKyuu = 0
	learnedClaySousou = 0
	learnedExplosiveClayBird = 0
	learnedExplosiveClaySpider = 0
	learnedEyePiece = 0
	learnedShousen_Jutsu = 0
	learnedChakraNoMesu = 0
	learnedChakraScalpals = 0
	learnedRinnegan = 0
	learnedSoulSteal = 0
	learnedTiteresHumanosTransformacion = 0
	learnedAkaHigiHyakkinoSoen = 0
	learnedPuppetForm1 = 0
	learnedGate1 = 0
	learnedKonohaReppu = 0
	learnedKonohaSenpuu = 0
	learnedKonohaGenkurikiSenpuu = 0
	learnedLifeRegain = 0
	learnedScytheHeral = 0
	learnedCreateBoneSword = 0
	learnedCreateSpineWhip = 0
	learnedYanagiNoMai = 0
	learnedTsubakiNoMai = 0
	learnedKaramatsuNoMai = 0
	learnedTessenkaNoMai = 0
	learnedTeshiSendan = 0
	learnedSawarabi = 0
	learnedHakkeshouKaiten = 0
	learnedJyuken = 0
	learnedHakkeKuusho = 0
	learnedByakugan = 0
	learnedRasengan = 0
	learnedSennenGoroshi = 0
	learnedTajuuKageBunshinNoJutsu = 0
	learnedRaitonArmor = 0
	learnedBaikaNoJutsu = 0
	learnedNikudanHariSensha = 0
	learnedBabunBaikaNoJutsu = 0
	learnedNikudanSensha = 0
	learnedKekkaiKonchuuBunshinnoJutsu = 0
	learnedKonchuuOptions = 0
	learnedExplodeKonchuu = 0
	learnedTame = 0
	learnedGatsuuga = 0
	learnedJuujinBunshin = 0
	learnedSoutourou = 0
	learnedGarouga = 0
	learnedGatsuuga1 = 0
	learnedkageshibari = 0
	learnedKageKubiShibaru = 0
	learnedSensatsuSuishou = 0
	learnedKirigakurenoJutsu = 0
	learnedMakyouHyoushou = 0
	learnedUse_Sharingan = 0
	learnedHatake_Mangekyou = 0
	learnedWarp = 0
	learnedNinDogs = 0
	learnedAnticipate = 0
	learnedNinjaShadow = 0
	learnedflashteleport = 0
	learnedMieMie = 0
	learnedKageShuriken = 0
	learnedMeleeShuriken = 0
	learnedHeartArmShot = 0
	learnedPaperWings = 0
	learnedPaperShuriken = 0
	learnedJujutsuShijihyouketsu = 0
	learnedSuitonSuiryuudannoJutsu = 0
	learnedSuitonDaibakufunoJutsu = 0
	learnedSuitonSuikoudannoJutsu = 0
	learnedFuutonKazeDangan = 0
	learnedFuutonRenkuudan = 0
	learnedFuuton_Daitoppa = 0
	learnedDotonDoryoDango = 0
	learnedDotonDoryuuheki = 0
	learnedDotonDoryuudan = 0
	learnedRaikyuu = 0
	learnedRairyuuNoTatsumaki = 0
	learnedKatonRyuukanoJutsu = 0
	learnedPaperShrowd = 0
	learnedShikigamiNoMaiScatter = 0
	learnedShikigamiNoMaiFullScatter = 0
	learnedSuironoJutsu = 0
	learnedDaibakufuNoJutsu = 0
	learnedSuiryudanNoJutsu = 0
	learnedBakusuiShoha = 0
	learnedSuikodannoJutsu = 0
	learnedKamaitachinoJutsu = 0
	learnedKirikiriMai = 0
	learnedMultiFistBarrage = 0
	learnedSplit = 0
	learnedRashomon = 0
	learnedKiseiKikainoJutsu = 0
	learnedMateki = 0
	learnedMateki2 = 0
	learnedHouShou = 0
	learnedShouGekiShou = 0
	learnedGanGeki = 0
	learnedAtsuShou = 0
	learnedKumoNento = 0
	learnedKumoNenkin1 = 0
	learnedKumoMayu = 0
	learnedKumoSoiki = 0
	learnedClayBodyBomb = 0
	learnedGyroShield = 0
	learnedShieldofShukaku = 0
	learnedAmagumo = 0
	learnedChikatsu = 0
	learnedDaikamaitachinoJutsu = 0
	learnedChakuraKyuinJutsu = 0
	learnedCurryPill = 0
	learnedSpinachPill = 0
	learnedChillPepperPill = 0
	learnedDokugiri = 0
	learnedDorodomu = 0
	learnedYomiNuma = 0
	learnedFormClay = 0
	learnedFushiTensei = 0
	learnedDaitoppa = 0
	learnedMugenSajinDaitoppa = 0
	learnedGokusamaiso = 0
	learnedHariJizo = 0
	learnedSenninMode = 1
	learnedStealHeart = 0
	learnedNemurihane = 0
	learnedLarch = 0
	learnedChidoriSenbon = 0
	learnedGoldenArmor = 0
	learnedGoldenBow = 0
	learnedPuppetArms = 0
	learnedKageBunshinNoJutsu = 0
	learnedMultiplePuppetArms = 0
	learnedUltimatePuppetArms = 0
	learnedMugenOnsaSoulSwipe = 0
	learnedOodamaRasengan = 0
	learnedRasenRengan = 0
	learnedFormBlade = 0
	learnedClayMine = 0
	learnedPuppetWall = 0
	learnedCheckHeart = 0
	learnedBambooWall = 0
	learnedBambooStrike = 0
	learnedVineTrap = 0
	learnedVineKyuu = 0
	learnedVineSousou = 0
	learnedLegendaryKusangi = 0
	learnedJubakuSatsu = 0
	learnedPetalEscape = 0
	learnedPetalDissolve = 0
	learnedGoUnderground = 0
	learnedHirukoShield = 0
	learnedKageShibariWeb = 0
	learnedFuutonRasengan = 0
	learnedChidori = 0
	learnedRaikiri = 0
	learnedVineField = 0
	learnedSummoningOne = 0
	learnedSummoningTwo = 0
	learnedSummoningThree = 0
	learnedBugShield = 0
	learnedMeditate = 0
	learnedFanFlight = 0
	learnedDoubleRaikiri = 0
	learnedSuitonSummmoning = 0
	learnedCrystalSummoning = 0
	learnedCrystalBlade = 0
	learnedCrystalStrike = 0
	learnedCrystalKyuu = 0
	learnedC1Summoning = 0
	learnedSandKyuuMonster = 0
	learnedC2Summoning = 0
	learnedC3Summoning = 0
	learnedChakraStrings = 0
	learnedChakraCoffin = 0
	learnedWindPalm = 0
	learnedWavePalm = 0
	learnedFlyingSwallow = 0
	learnedGroundCrash = 0
	learnedPalmRam = 0
	learnedArmSoundWaves = 0
	learnedHatakeSharingan = 0
	learnedIceDragon = 0
	learnedIceWhale = 0
	learnedWaterEngulpment = 0
	learnedSmellChakra = 0
	learnedSence = 0
	learnedChakraDestruct = 0
	learnedKaimaForm = 0
	learnedBladeofWind = 0
	learnedBladeHurricane = 0
	learnedShikiTenshin = 0
	learnedMudIndulgence = 0
	learnedCherryBlossomImpact = 0
	learnedChakraEnhancedStength = 0
	learnedInkMistTechnique = 0
	learnedInkBodyStruct = 0
	learnedSelfHarm = 0
