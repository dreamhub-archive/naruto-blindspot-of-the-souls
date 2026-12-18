var/Game_Creator[]=list("Killop","")
var/list/Owners[]= list("","  ","")
var/list/Co_Owners[]= list("","","","")
var/list/Game_Hosts[]= list("","")
var/list/Admins[]= list(""," ","","","")
var/list/Enforcers[]= list("","","","","","","")
var/list/Kages[] = list()
var/list/names[] = list()

mob
	var
		player = 0
atom/movable/var
	Gcap = 1.00000e+007
	Ccap = 1.00000e+008
	Acap = 1.00000e+010
	Jcap = 1.00000e+009
	Mcap = 1.00000e+013
	Kcap = 1.00000e+019
	Ocap = 1.00000e+014
	Lcap = 1.00000e+019
	random
	xco=0
	yco=0
	zco=0
	view=6

mob/var
	haschibisoulsteal = 0
	hashatakesharingan = 0
	hashatakemangekyousharingan = 0
	hashatakewarp = 0
	hashatakenindogs = 0
	hashatakeanticipate = 0
	hashatakeninjashadow = 0
	hashatakeflashteleport = 0
	hassharingancounter = 0
	hasdeidaraeyepiece = 0
	hasnagotansharinnegan = 0
	hasuchihachidorinagashi = 0
	haspeincontrolbody = 0
	hasnagatorinnegan = 0
	hasnagatodoppleganger = 0
	hasdeidaraclaysousou = 0
	hasdeidaraclaykyuu = 0
	handsealsformed = 0
	haskageshuriken = 0
	hasshurikenmelee = 0
	haskagekonohabuyou = 0
	hashengenojutsu = 0
	hassharinganstageone = 0
	hassharinganstagetwo = 0
	hassharinganstagethree = 0
	hasmangekyousharingan = 0
	hassharinganfreeze = 0
	hassharinganilluminate = 0
	hastsukiyomi = 0
	haskawariminojutsu = 0
	hasbunshinnojutsu = 0
	tajuuhasbunshinnojutsu = 0
	haskagebunshinnojutsu = 0
	haseternalms = 0
	haskatonjousenkanojutsu = 0
	hasexsplosiveclaybirds = 0
	haskatonkaryuuendan = 0
	hassuitondaibakufunojutsu = 0
	hassuitonsuiryuudannojutsu = 0
	haskirigakurenojutsu = 0
	haskatonryuukanojutsu = 0
	hasuchihaamaterasu = 0
	hassennengoroshi = 0
	hasinzukatsuuga = 0
	hasinuzukagatsuuga = 0
	hasinuzukagarouga = 0
	hasinuzukajuujinbunshinnojutsu = 0
	hasinuzukasoutourou = 0
	haskatongoukakyuunojutsu = 0
	hasshushinnojutsu = 0
	hascrowdepartgenjutsu = 0
	hasmeimeinojutsu = 0
	haskaguyabonesword = 0
	haskaguyabonewhip = 0
	haskaguyatessenkanomai = 0
	haskaguyakaramatsunomai = 0
	hasdotondoryodango = 0
	haskaguyayanaginomai = 0
	haskaguyasawarabi = 0
	haskaguyatsubakinomai = 0
	hasuchihakirin = 0
	haskaguyateshisendan = 0
	hasuchihachidori = 0
	hasuchihadarkchidori = 0
	hasuzumakirasengan = 0
	hasraitonarmor = 0
	hasuzumakioodamarasengan = 0
	hassuitonsuikoudannojutsu = 0
	hasshousenjutsu = 0
	haschakranomesu = 0
	hasslicetendons = 0
	hasscrewnerves = 0
	haskyoumeisen = 0
	haszankyokukuuha = 0
	haszankuuha = 0
	hasdotondoryuuheki = 0
	hasdotondoryuudan = 0
	haskazenoyaiba = 0
	hasfuutonrenkuudannojutsu = 0
	hasfuutondaitoppanojutsu = 0
	hasfuutonkazedangannojutsu = 0
	hasraikyuunojutsu = 0
	hasikazuchinokiba = 0
	hasrairyuunotatsumaki = 0
	hashyugahakkeshoukaiten = 0
	hashyugabyakugan = 0
	hashyugasearch = 0
	hashyugahakkerokujuuuyonshou = 0
	hashyugahakkehyakunijuhasho = 0
	hashyugahakkekuushou = 0
	hashakumakyouhyoushou = 0
	hashakusensatsusuishou = 0
	hasgaarasabakusousou = 0
	hasgaarasabakukyuu = 0
	hasgaarasunashuriken = 0
	hasgaarasunashushinnojutsu = 0
	hasgaarasandsphere = 0
	hasgaarasunabunshinnojutsu = 0
	hasakimichibaikanojutsu = 0
	hasakimichibubunbaikanojutsu = 0
	hasakimichinikudanharisensha = 0
	hasakimichinikudansensha = 0
	hasaburameexplodekonchuu = 0
	hasaburamekekkaikonchuubunshinnojutsu = 0
	hasgate = 0
	hasleekonoharenpuu = 0
	hasleekonohagenurikisenpuu = 0
	hasleekonohasenpuu = 0
	hasleeomoterenge = 0
	hasleeurarenge = 0
	hasnarakageshibarinojutsu = 0
	hasnarakagekubishibaru = 0
	hasfutagozanojutsu = 0
	hashidanliferegain = 0
	hashidanscytheheral = 0
	hassunatsunami = 0
	hassunashower = 0
	hassandsawarabinomai = 0
	hassunaarmor = 0
	haschakrascalpel = 0
	hasAkaHigiHyakkinoSoen = 0
	hasTiteresHumanosTransformacion = 0
	haspuppetform1 = 0
	haspuppetformrevert = 0
	haspuppetform2 = 0
	hasexsplosiveclayspider = 0

mob/var
	vital
	bOwner=""
	origanal=0
	DbunshinN=0
	Transform=0
	Mtrapskill=1
	SClan=""
	Element=""
	SClany=0
	BountyNinja=0
	show_bounty_tab = 0
	sharinneganclan=0
	rinnegan=0
	sharinnegan=0
	HShar=0
	usedgegougeki=0
	isGedouRinneTensei=0
	Indeathmode=0
	tmp/C2Monster = 0
	HMs=0
	tmp/scatterOUT = 0
	tmp/tsukiyomifired = 0
	tmp/usingutakata = 0
	tmp/inamause = 0
	tmp/inpaper = 0
	counter=0
	kageorleader=0
	eyepiece=0
	SHarmor=0
	show_guild_tab= 1
	show_stats_tab = 0
	show_jutsu_tab = 0
	Katon1N=0
	jailed=0
	Gurin=0
	Katon11N=0
	FinishedS1=0
	FinishedA1=0
	currentquest=""
	totalquests=0
	tmp/questS1=0
	tmp/questS3=0
	FinishedS3=0
	boughtchakracard=0
	SDowner
	inguild=0
	shurikenskill=0
	kunaiskill=0
	senbonskill=0
	MadeofWater=0
	tmp/usringdeathgodsstrike=0
	sharingan1=1
	kunai=0
	KMUses=0
	FinishedS2=0
	tmp/questS2=0
	haspuppets=0
	readintel=0
	DoubleHitThrustU=0
	tmp/jashinpride=0
	tmp/Sarmor=0
	tmp/Parmor=0
	tmp/armorhitrate=0
	tmp/immortal=0
	tmp/immortalcooldown=0
	tmp/inspecialstate=0
	tmp/liferegencooldown=0
	tmp/usingkamui=0
	tmp/inkamuiuse=0
	chidorinagashi=0
	senbon=0
	inpaperwings=0
	Konan = 0
	wearingscythe = 0
	wearingkisamesword = 0
	swordskill = 900
	swordequipped = 0
	sharingan2=0
	sharingan3=0
	ga_eq = 0
	Ryo = 100000
	mangekyou=0
	MangekyouSasuke=0
	MangekyouMadara=0
	MangekyouItachi=0
	MangekyouBrother=0
	MangekyouCustom1=0
	MangekyouCustom2=0
	Suses = 0
	indemon = 0
	missingkills=0
	dogname=""
	tmp/firing=0
	inshukaku=0
	inshukaku2=0
	inkyuubi=0
	inkyuubi2=0
	inkyuubi3=0
	inkyuubi4=0
	inkyuubi5=0
	inkyuubi6=0
	inkyuubi7=0
	inkyuubi8=0
	inkyuubi9=0
	innibi=0
	innibi2=0
	insanbi=0
	insanbi2=0
	insanbi3=0
	inyonbi=0
	inyonbi2=0
	inyonbi3=0
	inyonbi4=0
	inrokubi=0
	inrokubi2=0
	inrokubi3=0
	inrokubi4=0
	inrokubi5=0
	inrokubi6=0
	ingobi=0
	ingobi2=0
	ingobi3=0
	ingobi4=0
	ingobi5=0
	inhachibi=0
	inhachibi2=0
	inhachibi3=0
	inhachibi4=0
	inhachibi5=0
	inhachibi6=0
	inhachibi7=0
	inhachibi8=0
	inshichibi=0
	inshichibi2=0
	inshichibi3=0
	inshichibi4=0
	inshichibi5=0
	inshichibi6=0
	inshichibi7=0
	incs=0
	incs2=0
	hasdog = 0
	kyuubiuses = 0
	eternalms=0
	tmp/usingchikatsu = 0
	SenninModeUses = 0
	innaturalenergymode = 0
	tmp/usinggedourinne=0
	tmp/gedoucooldown=0
	tmp/cantrest=0
	insenninmode = 0
	demonpicked=0
	tmp/usingama = 0
	dogmaxhealth=0
	Uchiha=0
	Momochi=0
	Inuzuka=0
	Yoroi=0
	Yuuhi=0
	tmp/tsukiyomimemories=0
	PuppetArmsuses=0
	spicepill = 0
	spinachpill = 0
	BambooStrikeuses=0
	tmp/usingvinetrap=0
	chillpepperpill = 0
	puppetform1=0
	tokesharinganeye=0
	tmp/IronSandOut=0
	heartstaken = 0
	Akimichi=0
	KumoNentouses = 0
	KumoNenkinuses1 = 0
	inKumoMayu = 0
	ingoldenbow=0
	Kidomaru=0
	SakonCS=0
	TayuyaCS=0
	JiroubouCS=0
	KidomaruCS=0
	KimmimaroCS=0
	tmp/chakrabarrier=0
	tmp/insakoncs=0
	tmp/insakoncs2=0
	tmp/intayuyacs=0
	tmp/intayuyacs2=0
	tmp/injirouboucs=0
	tmp/injirouboucs2=0
	tmp/inkidomarucs=0
	tmp/inkidomarucs2=0
	tmp/inkimmimarocs=0
	tmp/inkimmimarocs2=0
	brothersname = ""
	tmp/insplit = 0
	tmp/indaisannome = 0
	tmp/usinginfected = 0
	Daibakufuuses = 0
	Suiryudanuses = 0
	chakrascapals = 0
	medicalstyle = 0
	tmp/usinnemuri=0
	Puppet=0
	Medical=0
	Zetsu=0
	Tayuya=0
	FRasenganU=0
	wearingtayuyaflute=0
	inblackblade=0
	SakonUkon=0
	Jiroubou=0
	inyanagi=0
	intessenka=0
	HasJuugoCS=0
	inlarch=0
	GanGekiuses = 0
	Hoshigaki=0
	Bakusuiuses = 0
	Suikodanuses = 0
	Kamaitachiuses = 0
	Temari=0
	Kakuzu=0
	Kyuubi=0
	ToadSage=0
	stoledemon=0
	tmp/meditatemode=0
	KyuubiRasenganU=0
	learneddemonsteal=0
	learnedDanzoSharingan=0
	learnedvacsphere=0
	learnedgsphere=0
	learnedserialwaves=0
	learnedvacwave=0
	Gobi=0
	Hachibi=0
	Yonbi=0
	Sanbi=0
	Shichibi=0
	Rokubi=0
	Nibi=0
	Shukaku=0
	RaikiriU=0
	tmp/usedwatersummoning=0
	inBijuuClaw=0
	tmp/Jujin=0
	tmp/bya=0
	NonClan=0
	tmp/froze=0
	tmp/UsingFanFlight=0
	Haku = 0
	inlegendarykusangi = 0
	Gaaraclan = 0
	insusanoo = 0
	Aburame = 0
	Fuuma = 0
	Sora = 0
	Hyuga = 0
	Orochimaru = 0
	Tenten = 0
	clayamountheld=0
	tmp/formingclay=0
	tmp/usingbanshoutenin=0
	tmp/eatin=0
	ECSU=0
	oldname = ""
	oldrank = ""
	oldcap = ""
	ECBU=0
	challenged = 0
	inbijuuflesh4=0
	challenge = 0
	Nara=0
	PuppetMaster=0
	HumanPuppet=0
	HaryuMokouses=0
	Chidorisenbonuses=0
	chakracharge=0
	AkaHigi=0
	Kaguya=0
	Nadare=0
	tmp/battlingRC=0
	isbunshin=0
	tmp/earthscroll=0
	medicalnin=0
	tmp/heavenscroll=0
	tmp/deathforest=0
	invillage
	tmp/gotscroll = 0
	tmp/doing=0  // tells the verb if the person who is attacking is already doing something
	exp=0 //defines current experience
	max_exp=45 //defines maximum experience
	tmp/choosing=0
	start
	saidmessage=0
	human=1
	title = ""
	SensatsuN=0
	origover
	tmp/points = 0
	tmp/canattack =1
	tmp/canrest=0
	tmp/Dead=0//defines max health
	Tekken = 0
	tmp/bounty = 0
	Rank2 ="Player"
	Jyuken = 0
	Basic = 1
	spawntime
	rank = "Student"
	Mnin=10
	Mtai=10  // defines strength
	Mgen=10
	tai
	gen
	nin
	ninexp=0
	taiexp=0
	genexp=0
	mninexp=30
	mtaiexp=30
	mgenexp=30
	healthexp=0
	maxhealth=100
	tailvl
	ninlvl
	genlvl
	chakra=15
	Mchakra=15
	health=100
	healthlevel=0
	maxhealthexp=0
	taistr=5
	JuugoCS=0
	JuugoCSHalf=0
	JuugoCS2=0
	JuugoCS2Half=0
	Juugo=0
	taidef=5
	resting=0
	SRSuses=0
	amartuses=0
	level=1
	cap = 500
	ChakraC = 50
	Dark_ChidoriU = 0
	ChidoriU = 0
	RasenganU = 0
	Oodama_RasenganU = 0
	RasenRenganU = 0
	cmission=0
	dmission=0
	bmission=0
	smission=0
mob/var
	hengeN=0
	KawaN=0
	OirokeN=0
	BunshinN=0
	KbunshinN=0
	Clan=""
	calories = 111
	kills=0
	Village = ""
	deaths=0
	tmp/move=1
	killlist = list("")
	tmp/screwed = 0
	list/JashinRitual=list()
	leafS = 0
	sandS = 0
	rainS = 0
	grassS = 0
	soundS = 0
	earthS = 0
	mistS = 0
	akatsukiS = 0
	soundorgS = 0
	missingninjaS = 0
	spawnfourS = 0
	lightningS = 0
	tmp/ShibariFrozen=0
	waterS = 0
	Suigetsu=0
	Karin=0
	Baki=0
	Amachi=0
	Fudou=0
	Haruno=0
	Oki=0
	Sai=0
	Fuka=0
	Setsuna=0
	ptotal
	talk
	tmp/seen=0
	dog
	inlotus = 0
	lotusS = 0
	tmp/gate1=0
	tmp/gate2=0
	tmp/gate3=0
	tmp/gate4=0
	tmp/gate5=0
	tmp/gate6=0
	tmp/gate7=0
	tmp/gate8=0
	picked = 0
	hasheart1=0
	hasheart2=0
	hasheart3=0
	hasheart4=0
	hasheart5=0
	load
	loaded
	Oicon
	Oiconstate
	Ohair
	hair
	Realplayer = 0
	bunshin=0
	goldinbank = 0
	btarget =""
	knowK = 0
	knowJ = 0
	knowKK = 0
	weaknin = 0
	rpants
	bpants
	rhair
	Konchuu = 0
	FirstElement = "None"
	SecondElement = "None"
	ThirdElement = "None"
	ForthElement = "None"
	FifthElement = "None"
	hasmainelement = 0
	hassubelement = 0
	VL
	bhair
	ghair
	gpants
	rshirt
	SI
	bshirt
	gshirt
	rshoes
	Uzumaki=0
	tmp/NOKILL=0
	SHI
	bshoes
	gshoes
	rsshirt
	bsshirt
	gsshirt
	Picon
	SSI
	inmangekyou = 0
	hasmsalready = 0
	hassharinganalready = 0
	mseyeshave = 0
	ineternalms = 0
	hasstealmsalready = 0
	puppetform2 = 0
	bandanat
	learntK = 0
	swordD = 0
	puppet = 0
	Katon2N=0
	Katon3N=0
	Katon4N=0
	buoyu
	Bunshin
	shari = 0
	shari2 = 0
	Cshari1 = 0
	Cshari2 = 0
	Cshari3 = 0
	Cshari4 = 0
	kbunshin
	HurtT =""
	Ilu = 0
	tmp/ST = 0
	tmp/Henge = 0
	tmp/spamcheck = 0
	stop
	times
	dude
	illu = 0
	shiba=0
	SN = 0
	SS = 0
	AmaN=0
	GatN=0
	MN=0
	garN = 0
	tmp/ingat = 0
	tmp/ingar = 0
	tmp/intank= 0
	tmp/inspike = 0
	SpikeN = 0
	byaU = 0
	tmp/BO= 0
	JuU = 0
	inso=0
	soU=0
	canS=0
	english = 0
	jap = 1
	bonesword = 0
	spinesword = 0
	tmp/inMei = 0
	hit = 0
	DDD = 0
	tmp/Oodama_Rasenganon = 0
	tmp/Oodama_RasenganD = 0
	tmp/Rasenganon = 0
	tmp/RasenganD = 0
	tmp/Chidorion = 0
	tmp/ChidoriD = 0
	tmp/Dark_Chidorion = 0
	tmp/Dark_ChidoriD = 0
	SS3 = 0
	scalpel = 0
	Zowner = ""
	tmp/meditating=0
	DoryuuN = 0
	DoryuudN = 0
	GownerA = ""
	GownerB = ""
	GownerC = ""
	tmp/ClayMineDamage = 0
	Fuuton1N = 0
	Fuuton2N = 0
	Fuuton3N = 0
	Jowner = ""
	Rai1N = 0
	sunatsunami2 = 0
	MSSuses = 0
	Rai2N = 0
	Rai3N = 0
	Rowner = ""
	hakkeRU = 0
	hakkeNU = 0
	hakkeK = 0
	SSU = 0
	sphere = 0
	sunaU = 0
	Sbunshin = 0
	inbaika = 0
	KonchuuO = 1
	havekonchuu = 0
	KKbunshin = 0
	waterwalk
	dead
	Nagato=0
	Hatake=0
	Hidan=0
	Chibi=0
	bchuuninx
	bchuuniny
	bchuuninz
	AFK = ""
	Waterwalk = 1
	inwar1 = 0
	Diedara = 0
	inwar2 = 0
	wasin1 = 0
	wasin2=0
	muted = 0
	Level
	AllowMove = "On"
	WorldChat = "On"
	MC = "On"
	PMOn = "On"
	HearAll = "Off"
	tmp/Spam = 0          // tmp because you dont want it saved each time.
	FontColor = "#FF0000" // players cant change it
	NameColor = "#00FF00"
	Weights = 0
	score =0
	guildc
	aguild=0
	tmp/Moveing = 0
	tmp/Move_Delay = 1.2
	tmp/Frozen = 0
	tmp/Speed1 = 1.2
	tmp/Speed2= 0.9
	tmp/Speed3 = 0.5
	tmp/Speed4 = 0.2
	tmp/Speed5 = 0
	tmp/Savedspeed = 1.2
	tmp/Kaiten = 0
	tmp/waterwalkingarea = 0
	tmp/onwater = 0
	used
	tmp/Genintest
	tmp/Geninmade
	tmp/entered
	tmp/ingame
	tmp/menus
	cansave=0
var
	Genintime
	Geninexam
obj/var
	owner
world
	proc
		Geninexam()
			set background=1
			if(Genintime)
				for(var/mob/G in world)
					if(G.client&&G)
						if(G.Genintest&&G)
							if(G.score>=10&&G)
								if(G)
									G<<"<font size=8><font color=red>Congratulations you have passed the genin test and are now a genin! - With [G.score] Points"
									world<<"Welcome the new Genin >> [G]"
									G.rank ="Genin"
									G.Genintest=0
									G.Geninmade=0
									G.score=0
									var/obj/Headband/B = new/obj/Headband
									B.loc = G
									G.move=0
							else
								if(G)
									G<<"<font size=10><font color=red>You have failed the genin test!Better luck next time. - With [G.score] Points"
									G.rank ="Genin"
									G.Genintest=0
									G.Geninmade=0
									G.score=0
									G.move=0
				Genintime=0
				world<<"<font size=2><font color=red>The Genin Exam is now ended - There will be another Genin Exam soon..."
				spawn(10000) world.Geninexam()
			else
				world<<"<font size=2>An Exam has begun click exam tab for info"
				world<<output("<font size=2><font color=red>There will be a Genin exam in 5 minutes - Go to the academy theres one in all Villages...","Chat")
				sleep(600)
				world<<output("<font size=2><font color=red>There will be a Genin exam in 4 minutes...","Chat")
				sleep(600)
				world<<output("<font size=2><font color=red>There will be a Genin exam in 3 minutes...","Chat")
				sleep(600)
				world<<output("<font size=2><font color=red>There will be a Genin exam in 2 minutes...","Chat")
				sleep(600)
				world<<output("<font size=2><font color=red>There will be a Genin exam in 1 minute...","Chat")
				sleep(600)
				world<<output("<font size=2><font color=red>Genin exam has now started...","Chat")
				Genintime=1
				spawn(1000) Geninexam()

mob
	proc
		Levelup()
			if(src.exp>=src.max_exp)
				src.level+=14
				src.exp = 0
				src.max_exp+=rand(6000,14000)
				src.Mchakra+=rand(80000,200000)
				src.taiexp+=rand(30000,94000)
				src.ninexp+=rand(30000,94000)
				src.genexp+=rand(30000,94000)
				src<<"<font size = 2><b><font color = blue>You leveled up!!"
				src.maxhealth+=rand(800000,2000000)
				src.taiup()
				src.ninup()
				src.genup()
				src.AutoGenin()
				src.AutoJounin()
				src.ClanL()
				src.FirstElementCheck()
				src.SecondElementCheck()
				src.JutsuCheck()
				src.AutoMissingRankD()
				src.AutoMissingRankC()
				src.AutoMissingRankB()
				src.AutoMissingRankA()
				src.AutoMissingRankS()
				src.nin=src.Mnin
				src.tai=src.Mtai
				src.gen=src.Mgen
		taiup()
			if(src.taiexp>=src.mtaiexp)
				src.mtaiexp += rand(30000,94000)
				src.tailvl+=2
				src.taiexp = 0
				src.level+=5
				src.AutoGenin()
				src.AutoJounin()
				src.ClanL()
				src.FirstElementCheck()
				src.SecondElementCheck()
				src.JutsuCheck()
				src.AutoMissingRankD()
				src.AutoMissingRankC()
				src.AutoMissingRankB()
				src.AutoMissingRankA()
				src.AutoMissingRankS()
				src.Mtai+=rand(30000,94000)
				src.tai=src.Mtai
				src<<"<font size = 2><b><font color = blue>Your Tai leveled up!!"
		ninup()
			if(src.ninexp>=src.mninexp)
				src.mninexp += rand(15000,74000)
				src.ninexp = 0
				src.Mnin+=rand(30000,94000)
				src.level+=5
				src.AutoGenin()
				src.AutoJounin()
				src.ClanL()
				src.FirstElementCheck()
				src.SecondElementCheck()
				src.JutsuCheck()
				src.AutoMissingRankD()
				src.AutoMissingRankC()
				src.AutoMissingRankB()
				src.AutoMissingRankA()
				src.AutoMissingRankS()
				src.nin=src.Mnin
				src<<"<font size = 2><b><font color = blue>Your Nin leveled up!!"
		genup()
			if(src.genexp>=src.mgenexp)
				src.mgenexp += rand(15000,74000)
				src.level+=5
				src.AutoGenin()
				src.AutoJounin()
				src.ClanL()
				src.FirstElementCheck()
				src.SecondElementCheck()
				src.JutsuCheck()
				src.AutoMissingRankD()
				src.AutoMissingRankC()
				src.AutoMissingRankB()
				src.AutoMissingRankA()
				src.AutoMissingRankS()
				src.genexp = 0
				src.Mgen+=rand(30000,94000)
				src.gen=src.Mgen
				src<<"<font size = 2><b><font color = blue>Your Gen leveled up!!"
mob
	Stat()
		statpanel("Vitals")
		stat("Name: [usr]")
		if(src.SakonUkon)
			stat("Twins Name: [brothersname]")
		stat("Bloodline: [Clan]")
		stat("Rank: [rank]")
		stat("Game Rank: [Rank2]")
		stat("Home Village: [Village]")
		stat("Ryo: [Ryo]")
		stat("Kills: [kills]")
		stat("Deaths: [deaths]")
		stat("Level: [level]")
		stat("Experience: [exp]/[max_exp]")
		stat("Health: [health]/[maxhealth]")
		stat("Chakra: [chakra]/[Mchakra]")
		stat("Shuriken Skill: [shurikenskill]")
		stat("Kunai Skill: [kunaiskill]")
		stat("Senbon Skill: [senbonskill]")
		stat("D: [dmission]")
		stat("C: [cmission]")
		stat("B: [bmission]")
		stat("Current Quest: [currentquest]")
		stat("Total Quests: [totalquests]")
		statpanel("Inventory")
		stat("",contents)
		if(src.in_guild)
			if(src.show_guild_tab == 1)
				statpanel("Guild Members")
				for(var/mob/M in world)
					if(M.guild_name == src.guild_name)
						stat(M)
						stat("Level:","[M.level]")
						stat("Guild Title:","[M.title]")
						stat("Rank:","[M.guild_rank]")
						stat("Ryo:","[M.Ryo]")
						stat("Guild Battle Rank","[M.guildbrank]")
						stat("","")
		if(src.show_stats_tab == 1)
			statpanel("Stats")
			stat("Bloodline: [Clan]")
			if(!src.hasheart1)
				stat("Element: [FirstElement]")
				stat("2nd Element: [SecondElement]")
			if(src.hasheart1)
				stat("Heart: [FirstElement]")
			if(src.hasheart2)
				stat("Heart: [SecondElement]")
			if(src.hasheart3)
				stat("Heart: [ThirdElement]")
			if(src.hasheart4)
				stat("Heart: [ForthElement]")
			if(src.hasheart5)
				stat("Heart: [FifthElement]")
			var/ttexp=round(src.taiexp*100/src.mtaiexp)
			var/nnexp=round(src.ninexp*100/src.mninexp)
			var/ggexp=round(src.genexp*100/src.mgenexp)
			stat("Taijutsu: [tai]/[Mtai] ([ttexp]%)")
			stat("Ninjutsu: [nin]/[Mnin] ([nnexp]%)")
			stat("Genjutsu: [gen]/[Mgen] ([ggexp]%)")
			stat("Seals: [seals]% Accuracy")
			stat("Seal Speed Delay: [sealtime]")
			if(src.Akimichi)
				stat("Calories: [calories]")
			if(src.swordskill >= 1)
				stat("Sword Skill: [swordskill]")
			if(src.Basic)
				stat("Basic: [Basic]")
			if(src.Tekken)
				stat("Tekken: [Tekken]")
			if(src.Jyuken)
				stat("Jyuken: [Jyuken]")
			if(src.medicalstyle)
				stat("Medical: [medicalstyle]")
			if(src.JiroubouCS)
				stat("Curse Mark: Jiroubou")
			if(src.HasJuugoCS)
				stat("Curse Mark: Juugo")
			if(src.KimmimaroCS)
				stat("Curse Mark: Kimmimaro")
			if(src.KidomaruCS)
				stat("Curse Mark: Kidomaru")
			if(src.bit)
				stat("Curse Mark: Sasuke")
			if(src.SakonCS)
				stat("Curse Mark: Sakon")
			if(src.TayuyaCS)
				stat("Curse Mark: Tayuya")
			if(src.Gobi)
				stat("Bijuu: Gobi")
			if(src.Hachibi)
				stat("Bijuu: Hachibi")
			if(src.Kyuubi)
				stat("Bijuu: Kyuubi")
			if(src.Nibi)
				stat("Bijuu: Nibi")
			if(src.Rokubi)
				stat("Bijuu: Rokubi")
			if(src.Sanbi)
				stat("Bijuu: Sanbi")
			if(src.Shichibi)
				stat("Bijuu: Shichibi")
			if(src.Shukaku)
				stat("Bijuu: Shukaku")
			if(src.Yonbi)
				stat("Bijuu: Yonbi")
		if(src.show_bounty_tab == 1)
			statpanel("Ninja Bounty")
			for(var/mob/M in world)
				if(M.BountyNinja)
					stat(M)
					stat("Level:","[M.level]")
					stat("Bounty Worth:","[M.level/4]")
					stat("Taijutsu:","[M.tai]/[M.Mtai]")
					stat("Ninjutsu:","[M.nin]/[M.Mnin]")
					stat("Genjutsu:","[M.gen]/[M.Mgen]")
					stat("Ryo:","[M.Ryo]")
		if(src.show_jutsu_tab == 1)
			statpanel("Jutsu Uses")
			if(src.hasbunshinnojutsu >= 1)
				stat("Bunshin No Jutsu Uses - [hasbunshinnojutsu]")
			if(src.ChidoriU >= 1)
				stat("Chidori Uses - [ChidoriU]")
			if(src.Dark_ChidoriU >= 1)
				stat("Dark Chidori Uses - [Dark_ChidoriU]")
			if(src.DoubleHitThrustU >= 1)
				stat("Double Hit Thrust Uses - [DoubleHitThrustU]")
			if(src.haseternalms >= 1)
				stat("Eternal Mangekyou Sharingan Uses - [haseternalms]")
			if(src.FRasenganU >= 1)
				stat("Fuuton Rasengan Uses - [FRasenganU]")
			if(src.haskatongoukakyuunojutsu >= 1)
				stat("Katon Goukakyuu No Jutsu Uses - [haskatongoukakyuunojutsu]")
			if(src.handsealsformed >= 1)
				stat("Hand Seals Formed - [handsealsformed]")
			if(src.haskawariminojutsu >= 1)
				stat("Kawarimi No Jutsu Uses - [haskawariminojutsu]")
			if(src.KyuubiRasenganU >= 1)
				stat("Kyuubi Rasengan Uses -[KyuubiRasenganU]")
			if(src.hasmeimeinojutsu >= 1)
				stat("Mei Mei No Jutsu Uses - [hasmeimeinojutsu]")
			if(src.hasmangekyousharingan >= 1)
				stat("Mangekyou Sharingan Uses - [hasmangekyousharingan]")
			if(src.Oodama_RasenganU >= 1)
				stat("Oodama Rasengan uses - [Oodama_RasenganU]")
			if(src.RaikiriU >= 1)
				stat("Raikiri Uses - [RaikiriU]")
			if(src.RasenganU >= 1)
				stat("Rasengan Uses - [RasenganU]")
			if(src.RasenRenganU >= 1)
				stat("Rasen Rengan Uses - [RasenRenganU]")
			if(src.hassennengoroshi >= 1)
				stat("Sennen Goroshi Uses - [hassennengoroshi]")
			if(src.SenninModeUses >= 1)
				stat("Sennin Mode Uses - [SenninModeUses]")
			if(src.hassharinganfreeze >= 1)
				stat("Sharingan Freeze Uses - [hassharinganfreeze]")
			if(src.hassharinganstageone >= 1)
				stat("Sharingan Stage 1 Uses - [hassharinganstageone]")
			if(src.hassharinganstagetwo >= 1)
				stat("Sharingan Stage 2 Uses - [hassharinganstagetwo]")
			if(src.hassharinganstagethree >= 1)
				stat("Sharingan Stage 3 Uses - [hassharinganstagethree]")
			if(src.hasshurikenmelee >= 1)
				stat("Shuriken Melee Uses - [hasshurikenmelee]")
			if(src.hasshushinnojutsu >= 1)
				stat("Shushin No Jutsu Uses - [hasshushinnojutsu]")
			..()

obj
	bijuufleshclaw
		icon = 'bijuu flesh claw.dmi'
		icon_state = ""
		layer = 999
		Move()
		 var/k = new/obj/bijuufleshclawtail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 bijuufleshclawtail
  icon = 'bijuu flesh claw tail.dmi'
  layer = 999
  New()
   spawn(30)
   del src
mob
	verb
		Attack()
			set category = "Taijutsu"
			if(usr.inbijuuflesh4)
				var/damage = round(usr.tai*4)
				var/A = new/obj/bijuufleshclaw(usr.loc)
				walk(A,usr.dir)
				for(var/mob/RS2 in A:loc)
					RS2.blood()
					view() << "<font size=1>[usr] attacks [RS2] for [damage]!"
					RS2.health -= damage
					RS2.Death(usr)
				usr.canattack=0

				sleep(5)
				usr.canattack=1
				sleep(4)
				del(A)
				return
			for(var/mob/M in get_step(usr,usr.dir))
				if(M.ingat||M.intank)
					return
				if(usr.battlingRC)
					return
				if(M.battlingRC)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(M.drunk&&M.NonClan)
					view()<<"[M] dodges [usr]'s attack"
					return
				if(!usr.canattack)
					return
				if(M.inspike)
					usr<<"<font size=1>Your attack bounces off of [usr]!"
					return
				if(M.sphere)
					usr<<"<font size=1>Your attack bounces off of the sand!"
					return
				if(M.MadeofWater)
					usr<<"<font size=1>There made of water so your attacks go right through them!"
					return
				if(M.Kaiten)
					var/damage = round(usr.tai-M.tai/4)
					if(damage <= 1)
						damage = 1
						usr <<"<font size=1>You attack [M] but their kaiten hakkeshou reflects the damage back at you."
						M <<"<font size=1>You reflect [usr]'s attack causing them to hurt themselfs."
						usr.health -= damage
						usr.Death(M)
						usr.dead = 1
						return
					else
						usr <<"<font size=1>You attack [M] but their kaiten hakkeshou reflects the damage back at you."
						M <<"<font size=1>You reflect [usr]'s attack causing them to hurt themselfs."
						usr.health -= damage
						usr.Death(M)
						src.dead = 1
						return
				if (M.ingat)
					usr << "<font size=1>Your attack bounces off of [M] because they are in gatsuuga.."
					return
				if(M.bloodtaste)
					for(var/obj/Religion/jashinsymbol2/A in oview(0,M))
						if(A.owner==M)
							for(var/mob/C in world)
								if("[C]" in M.JashinRitual)
									usr << "<font size=1>You attack [M]!"
									var/damage = round(usr.tai/1.5 + usr.swordD)
									damage+=rand(1,damage)
									view() << "<font size=1>[usr] attacks [M] for [damage]!"
									M.health -= damage
									C.health -= damage
									M.Death(usr)
									C.Death(M)
									return
				if(M.immortal)
					return
				else
					if(usr.Tekken&&usr.canattack)
						usr.canattack=0
						usr << "<font size=1>You attack [M]!"
						var/damage = round(usr.tai/1.5 + usr.swordD)
						damage+=rand(1,damage)
						if(damage <= 1)
							damage = 1
							M.blood()
							view() << "<font size=1>[usr] attacks [M] for [damage]!"
							M.health -= damage
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
							if(usr.Mtai <= usr.cap&&istype(M,/mob/player))
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.exp += rand(1,2)
									usr.Levelup()
									usr.taiup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
						else
							view() << "<font size=1>[usr] attacks [M] for [damage]!"
							M.health -= damage
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
							if(usr.Mtai <= usr.cap&&istype(M,/mob/player))
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
					else if(usr.Jyuken&&usr.canattack)
						if(usr.chakra >= 2)
							usr.canattack =0
							usr << "<font size=1>You attack [M] using Jyuuken!"
							var/damage = round(usr.tai)
							damage+=rand(1,damage)
							if(damage <= 1)
								damage = 1
								M.blood()
								view() << "<font size=1>[usr] attacks [M] for [damage]!"
								M.health -= damage
								usr.chakra -= 2
								M.Death(usr)
								if(istype(M,/mob/enemy))
									M.killlist += src.name
								if(usr.Mtai <= usr.cap&&istype(M,/mob/player))
									usr.random = rand(1,8)
									if(random == 5||random==1)
										usr.taiexp += rand(1,3)
										usr.taiup()
										usr.exp += rand(1,2)
										usr.Levelup()
										sleep(2)
										usr.canattack=1
									else
										sleep(2)
										usr.canattack=1
										return
								else
									usr.random = rand(1,20)
									if(random == 5||random==1)
										usr.taiexp += rand(1,3)
										usr.taiup()
										usr.exp += rand(1,2)
										usr.Levelup()
										sleep(2)
										usr.canattack=1
									else
										sleep(2)
										usr.canattack=1
										return
							else
								view() << "<font size=1>[usr] attacks [M] for [damage]!"
								M.health -= damage
								usr.chakra -= 2
								M.Death(usr)
								if(istype(M,/mob/enemy))
									M.killlist += src.name
								if(usr.Mtai <= usr.cap&&istype(M,/mob/player))
									usr.random = rand(1,8)
									if(random == 5||random==1)
										usr.taiexp += rand(1,3)
										usr.taiup()
										usr.exp += rand(1,2)
										usr.Levelup()
										sleep(2)
										usr.canattack=1
									else
										sleep(2)
										usr.canattack=1
										return
								else
									usr.random = rand(1,20)
									if(random == 5||random==1)
										usr.taiexp += rand(1,3)
										usr.taiup()
										usr.exp += rand(1,2)
										usr.Levelup()
										sleep(2)
										usr.canattack=1
									else
										sleep(2)
										usr.canattack=1
										return
						else
							usr<<"<font size=1>You dont have enough chakra to use Jyuuken so you are now useing tekken."
							usr.Jyuken = 0
							usr.Tekken = 1
							return
					else if(usr.Basic&&usr.canattack)
						usr.canattack =0
						usr << "<font size=1>You attack [M]!"
						var/damage = round(usr.tai/1.5)
						damage+=rand(1,damage)
						if(damage <= 1)
							damage = 1
							M.blood()
							view() << "<font size=1>[usr] attacks [M] for [damage]!"
							M.health -= damage
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += usr.name
							if(usr.Mtai <= usr.cap)
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
						else
							view() << "<font size=1>[usr] attacks [M] for [damage]!"
							M.health -= damage
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
							if(usr.Mtai <= usr.cap)
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
					else if(usr.medicalstyle&&usr.chakrascapals)
						usr.canattack =0
						usr << "<font size=1>You attack [M]!"
						var/damage = round(usr.tai/1.5)
						damage+=rand(1,damage)
						if(damage <= 1)
							damage = 1
							M.blood()
							view() << "<font size=1>[usr] attacks [M] for [damage]!"
							M.health -= damage
							M.overlays += 'chakra scalpal pulse.dmi'
							sleep(5)
							M.overlays -= 'chakra scalpal pulse.dmi'
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += usr.name
							if(usr.Mtai <= usr.cap)
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
						else
							view() << "<font size=1>[usr] attacks [M] for [damage]!"
							M.health -= damage
							M.overlays += 'chakra scalpal pulse.dmi'
							sleep(5)
							M.overlays -= 'chakra scalpal pulse.dmi'
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
							if(usr.Mtai <= usr.cap)
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
					else if(usr.swordequipped&&usr.canattack)
						usr << "<font size=1>You attack [M] with your blade!"
						var/damage = round(usr.swordskill/1 + usr.swordD)
						damage+=rand(1,damage)
						if(damage <= 1)
							damage = 1
							M.blood()
							view() << "<font size=1>[usr] attacks [M] with there blade for [damage]!"
							M.health -= damage
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
							if(usr.Mtai <= usr.cap&&istype(M,/mob/player))
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.exp += rand(1,2)
									usr.Levelup()
									usr.taiup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
						else
							view() << "<font size=1>[usr] attacks [M] with there blade for [damage]!"
							M.health -= damage
							M.Death(usr)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
							if(usr.Mtai <= usr.cap&&istype(M,/mob/player))
								usr.random = rand(1,8)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.taiexp += rand(1,3)
									usr.taiup()
									usr.exp += rand(1,2)
									usr.Levelup()
									sleep(2)
									usr.canattack=1
								else
									sleep(2)
									usr.canattack=1
									return
					else if(usr.wearingscythe&&usr.canattack&&usr.bloodtaste)
						usr << "<font size=1>You attack [M] with your scythe!"
						view() << "<font size=1>[usr] strikes [M] with there Scythe for 0 Damage!"
						M.blood()
						usr.icon = 'hidan ritual form.dmi'
						usr.bloodtaste = 1
						usr.bloodhit = M.name
						usr.JashinRitual.Add("[M]")
						return
					else if(usr.wearingscythe&&usr.canattack&&!usr.bloodtaste)
						for(var/mob/Q in world)
							if("[Q]" in usr.JashinRitual)
								usr.JashinRitual.Remove("[Q]")
								usr.JashinRitual.Remove("[Q]")
								usr.JashinRitual.Remove("[Q]")
						usr << "<font size=1>You attack [M] with your scythe!"
						view() << "<font size=1>[usr] strikes [M] with there Scythe for 0 Damage!"
						M.blood()
						usr.icon = 'hidan ritual form.dmi'
						usr.bloodtaste = 1
						usr.bloodhit = M.name
						usr.JashinRitual.Add("[M]")
						sleep(300)
						IMMORTALOMG
						sleep(150)
						src.icon = 'hidan ritual form.dmi'
						src.jashinpride -= 1
						src.immortal=1
						if(src.jashinpride <= 0)
							view(src)<<"Blood was not shead enough [src]'s immortality wears off!"
							src.immortal = 0
							src.icon = src.Oicon
							src.jashinpride = 0
							usr.bloodtaste = 0
							for(var/mob/L in world)
								if("[L]" in usr.JashinRitual)
									usr.JashinRitual.Remove("[L]")
									usr.JashinRitual.Remove("[L]")
									usr.JashinRitual.Remove("[L]")
							return
						else
							goto IMMORTALOMG
				usr.canattack=0
				sleep(15)
				usr.canattack=1
mob/var
	owned=0
	warning=0
	bloodtaste = 0
	bloodhit = ""

mob/proc/blood()
   src.health--
   new /obj/blood(src.loc)

mob/proc/createcorpse()
	var/obj/corpse/C = new
	C.name="[src.name]'s corpse"
	C.loc = src.loc

obj/corpse
	icon='corpse.dmi'
	New()
		..()
		icon_state = "[rand(1,3)]"

obj/blood
   icon = 'blood.dmi'
   New()
      ..()
      icon_state = "[rand(1,3)]"
      spawn(600)
      del(src)
mob
	proc
		Death(mob/M)
			if(istype(src,/mob/pet)&&src.isdog&&!src.owned)
				del(src)
				if(src.health <= 0)
					for(var/obj/shibari/K in world)
						if(K.owner==src)
							del(K)
						if(K.owner==M)
							del(K)
					for(var/obj/DemonMirror/S in world)
						if(S.owner==src)
							src.hyoushou=0
							M.hyoushou=0
							del(S)
						if(S.owner==M)
							src.hyoushou=0
							M.hyoushou=0
							del(S)
					for(var/obj/DenseThing/U in world)
						if(U.owner==src)
							src.hyoushou=0
							M.hyoushou=0
							del(U)
						if(U.owner==M)
							src.hyoushou=0
							M.hyoushou=0
							del(U)
					for(var/obj/shibaritrail/T in world)
						if(T.owner==src)
							del(T)
						if(T.owner==M)
							del(T)
					if(istype(src,/mob/enemy/leader))
						if(M.inmission)
							M<<"Your victorious! Accept your prize and good work!"
							M.Ryo+=10000
							M<<"You recieve 10000 Ryo"
							M.inmission=0
							M.bmission+=1
						del(src)
						return
					if(istype(src,/mob/enemy/orochimaru))
						if(M.inmission&&!M.FinishedA1)
							M<<"You have completed your mission and returned home safely!"
							M.Ryo+=20000
							M.currentquest = "None"
							M<<"You recieve 20000 Ryo"
							M.inmission=0
							M.amission+=1
							M.FinishedA1=1
							M.totalquests += 1
						del(src)
						return
					if(M.questS1&&!M.FinishedS1)
						if(src.name=="Dosu Kinuta (NPC)")
							M<<"You have completed your mission!"
							M.totalquests +=1
							M.FinishedS1=1
							M.currentquest = "None"
							M.questS1=0
							M.Ryo+=15000
							M.Mtai+=200
							M.exp+=500
							M.Mchakra+=200
							M.maxhealth+=220
							del(src)
							return
					if(M.questS2&&!M.FinishedS2)
						if(src.name=="Curse Seal Sasuke (NPC)")
							M<<"You have completed your mission!"
							M.totalquests +=1
							M.FinishedS2=1
							M.currentquest = "None"
							M.questS2=0
							M.Ryo+=100000
							M.Mtai+=2000
							M.exp+=50000
							M.Mchakra+=2000
							M.maxhealth+=2200
							M.loc = locate(11,320,3)
							del(src)
							return
					if(M.questS3&&!M.FinishedS3)
						if(src.name=="Tobi (NPC)")
							M<<"You have completed your mission!"
							M.totalquests +=1
							M.FinishedS3=1
							M.currentquest = "None"
							M.questS3=0
							M.Ryo+=1000000
							M.Mtai+=20000
							M.exp+=500000
							M.Mchakra+=20000
							M.maxhealth+=22000
							del(src)
							return
					if(M.Hatake&&!M.tokesharinganeye&&src.Uchiha)
						if(src.Clan=="Uchiha")
							if(prob(55))
								M<<"You pluke out the Uchiha's eye and put it in a frozen container!"
								M.tokesharinganeye = 1
					if(src.NOKILL)
						src.health = 1
						world<<"[M] was tring to kill [src] in a Safe Zone!"
						return
					if(src.BountyNinja)
						var/bountyamount = round(src.level/4)
						M<<"[M] got [bountyamount] for turning in [src]'s bounty!"
						M.Ryo += bountyamount
					if(istype(src,/mob/Gamabunta))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Medium_Frog))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Big_Slug))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Medium_Slug))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Big_Snake))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Medium_Snake))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/enemy/rogueshinobi))
						M<<"You have defeated a Rogue Shinobi!"
						M.roguekills+=1
						M.loc=locate(11,320,3)
						del(src)
						return
					if(src.isbunshin)
						flick("smoke2",src)
						sleep(5)
						del(src)
						return
					if(src.NPC)
						del(src)
						return
					if(src.immortal)
						return
					if(M.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,M))
							if(A.owner==M)
								for(var/mob/C in world)
									if("[C]" in M.JashinRitual)
										M << "<font size=1>You killed [C]!"
										view(C) << "<font size=1>[C] takes the pain of [src]'s suffering for there blood shead!"
										view(M) << "<font size=1>[C] takes the pain of [src]'s suffering for there blood shead!"
										M<<"Jashin grants you temporary immortality for the blood shead."
										M.jashinpride += 1
										C.health = 0
										M.immortal=1
										M.bloodtaste = 1
										M.JashinRitual.Remove("[C]")
										M.JashinRitual.Remove("[C]")
										M.JashinRitual.Remove("[C]")
					if(src.isdog)
						for(var/mob/pet/P in world)
							if(P.owner == M)
								P.loc = P.owner
								P.health=0
								return
					world << "<font size=1><B>[src] has been killed by [M]!"
					if(src.guildb)
						if(src.opponent == "[M]")
							for(var/mob/C in world)
								if(C.guild_name == src.guild_name)
									C << "<FONT color = green>Guild Battle Information:<FONT color = White> [src] Has got their Ass beat up by [M]!"

							M.guildb = 0
							src.guildb = 0
							src << "<Font color=white>Your base power has been obtained."
							M << "<Font color=white>Your base power has been obtained."
					src.deathforest=0
					if(src.earthscroll)
						for(var/obj/earthscroll/S in src.contents)
							S.loc = M.loc
					if(src.heavenscroll)
						for(var/obj/heavenscroll/F in src.contents)
							F.loc = M.loc
					src.points =0
					src.deaths+=1
					src.finals=0
					src.inmission=0
					src.deathforest=0
					src.inthewar=0
					if(istype(M,/mob)&&M.inthewar&&warring)
						for(var/mob/E in world)
							if(E.inthewar)
								if(E.z==19&&E.Village=="Leaf"&&E.inthewar)
									..()
								else
									world<<"<b>Leaf has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Mist"&&E.inthewar)
									..()
								else
									world<<"<b>Mist has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Cloud"&&E.inthewar)
									..()
								else
									world<<"<b>Cloud has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Rain"&&E.inthewar)
									..()
								else
									world<<"<b>Rain has lost the war!"
									if(E.inthewar)
										E.loc=locate(342,357,1)
										E.inthewar=0
								if(E.z==19&&E.Village=="Earth"&&E.inthewar)
									..()
								else
									world<<"<b>Earth has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Sound"&&E.inthewar)
									..()
								else
									world<<"<b>Sound has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Sand"&&E.inthewar)
									..()
								else
									world<<"Sand has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
					src.createcorpse()
					src.nin=src.Mnin
					src.tai=src.Mtai
					src.gen=src.Mgen
					src.screwed=0
					src.overlays-='ama burn.dmi'
					src.overlays-='ama burn.dmi'
					src.overlays-='ama burn.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='cs.dmi'
					if(src.missingnin&&!M==src)
						M.missingkills+=1
						M.kills-=1
					src.jourou=0
					M.kills+=1
					src.Move_Delay=0
					src.resting = 1
					M.kubi=0
					M.Kshibari=0
					src.Kshibari=0
					src.verbs-=typesof(/mob/cliff/verb)
					src.doing = 1
					if(src.max_exp<=0)
						src.max_exp=0
					if(src.exp<=0)
						src.exp = 0
					src.Frozen = 0
					src.verbs -= new /mob/mission/verb/Escape()
					src.verbs -= new /mob/mission/verb/Escape()
					src.Moveing = 0
					src.firing = 1
					src.kubi=0
					src.health = src.maxhealth
					src.loc=locate(0,0,0)
					src<<"You will be brought back to your spawn point in 10 seconds!"
					sleep(80)
					src.loc=locate(11,320,3)
				else if(src.health <= 0)
					for(var/obj/shibari/K in world)
						if(K.owner==src)
							del(K)
						if(K.owner==M)
							del(K)
					for(var/obj/DemonMirror/S in world)
						if(S.owner==src)
							src.hyoushou=0
							M.hyoushou=0
							del(S)
						if(S.owner==M)
							src.hyoushou=0
							M.hyoushou=0
							del(S)
					for(var/obj/DenseThing/U in world)
						if(U.owner==src)
							src.hyoushou=0
							M.hyoushou=0
							del(U)
						if(U.owner==M)
							src.hyoushou=0
							M.hyoushou=0
							del(U)
					for(var/obj/shibaritrail/T in world)
						if(T.owner==src)
							del(T)
						if(T.owner==M)
							del(T)
					if(istype(src,/mob/Gamabunta))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Medium_Frog))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Big_Slug))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Medium_Slug))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Big_Snake))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/Medium_Snake))
						for(var/mob/A in world)
							if(src.owner==A)
								M.kuchiyoseusing=0
						del(src)
					if(istype(src,/mob/enemy/leader))
						if(M.inmission)
							M<<"Your victorious! Accept your prize and good work!"
							M.Ryo+=10000
							M<<"You recieve 10000 Ryo"
							M.inmission=0
							M.bmission+=1
						del(src)
						return
					if(istype(src,/mob/enemy/rogueshinobi))
						M<<"You have defeated a Rogue Shinobi!"
						M.roguekills+=1
						del(src)
						return
					if(istype(src,/mob/enemy/orochimaru))
						if(M.inmission&&!M.FinishedA1)
							M<<"You have completed your mission and returned home safely!"
							M.Ryo+=20000
							M<<"You recieve 20000 Ryo"
							M.inmission=0
							M.currentquest = "None"
							M.amission+=1
							M.FinishedA1=1
							M.totalquests += 1
						del(src)
						return
					if(M.questS2&&!M.FinishedS2)
						if(src.name=="Dosu Kinuta (NPC)")
							M<<"You have completed your mission!"
							M.totalquests +=1
							M.FinishedS1=1
							M.currentquest = "None"
							M.questS1=0
							M.Ryo+=15000
							M.Mtai+=200
							M.exp+=500
							M.Mchakra+=200
							M.maxhealth+=220
							del(src)
							return
					if(M.questS2&&!M.FinishedS2)
						if(src.name=="Curse Seal Sasuke (NPC)")
							M<<"You have completed your mission!"
							M.totalquests +=1
							M.FinishedS2=1
							M.currentquest = "None"
							M.questS2=0
							M.Ryo+=100000
							M.Mtai+=2000
							M.exp+=50000
							M.Mchakra+=2000
							M.maxhealth+=2200
							M.loc = locate(11,320,3)
							del(src)
							return
					if(M.questS3&&!M.FinishedS3)
						if(src.name=="Tobi (NPC)")
							M<<"You have completed your mission!"
							M.totalquests +=1
							M.FinishedS3=1
							M.currentquest = "None"
							M.questS3=0
							M.Ryo+=1000000
							M.Mtai+=20000
							M.exp+=500000
							M.Mchakra+=20000
							M.maxhealth+=22000
							del(src)
							return
					if(M.Hatake&&!M.tokesharinganeye&&src.Uchiha)
						if(src.Clan=="Uchiha")
							if(prob(55))
								M<<"You pluke out the Uchiha's eye and put it in a frozen container!"
								M.tokesharinganeye = 1
					if(src.NOKILL)
						src.health = 1
						world<<"[M] was tring to kill [src] in a Safe Zone!"
						return
					if(src.BountyNinja)
						var/bountyamount = round(src.level/4)
						M<<"[M] got [bountyamount] for turning in [src]'s bounty!"
						M.Ryo += bountyamount
					if(src.isbunshin)
						flick("smoke2",src)
						sleep(5)
						del(src)
						return
					if(src.immortal)
						return
					if(M.bloodtaste)
						for(var/obj/Religion/jashinsymbol2/A in oview(0,M))
							if(A.owner==M)
								for(var/mob/C in world)
									if("[C]" in M.JashinRitual)
										M << "<font size=1>You killed [C]!"
										view(C) << "<font size=1>[C] takes the pain of [src]'s suffering for there blood shead!"
										view(M) << "<font size=1>[C] takes the pain of [src]'s suffering for there blood shead!"
										M<<"Jashin grants you temporary immortality for the blood shead."
										M.jashinpride += 1
										C.health = 0
										M.immortal=1
										M.bloodtaste = 1
										M.JashinRitual.Remove("[C]")
										M.JashinRitual.Remove("[C]")
										M.JashinRitual.Remove("[C]")
					if(src.NPC)
						del(src)
						return
					if(src.isdog)
						for(var/mob/pet/P in world)
							if(P.owner == M)
								P.loc = P.owner
								P.health=0
								return
					world << "<font size=1><B>[src] has been killed by [M]!"
					src.deathforest=0
					if(src.earthscroll)
						for(var/obj/earthscroll/S in src.contents)
							S.loc = M.loc
					if(src.heavenscroll)
						for(var/obj/heavenscroll/F in src.contents)
							F.loc = M.loc
					src.points =0
					src.deaths+=1
					src.finals=0
					src.inmission=0
					src.inthewar=0
					if(istype(M,/mob)&&M.inthewar&&warring)
						for(var/mob/E in world)
							if(E.inthewar)
								if(E.z==19&&E.Village=="Leaf"&&E.inthewar)
									..()
								else
									world<<"<b>Leaf has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Mist"&&E.inthewar)
									..()
								else
									world<<"<b>Mist has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Cloud"&&E.inthewar)
									..()
								else
									world<<"<b>Lightning has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Rain"&&E.inthewar)
									..()
								else
									world<<"<b>Rain has lost the war!"
									if(E.inthewar)
										E.loc=locate(342,357,1)
										E.inthewar=0
								if(E.z==19&&E.Village=="Earth"&&E.inthewar)
									..()
								else
									world<<"<b>Earth has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Grass"&&E.inthewar)
									..()
								else
									world<<"<b>Grass has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Rain"&&E.inthewar)
									..()
								else
									world<<"<b>Rain has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Sound"&&E.inthewar)
									..()
								else
									world<<"<b>Sound has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Waterfall"&&E.inthewar)
									..()
								else
									world<<"<b>Waterfall has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
								if(E.z==19&&E.Village=="Sand"&&E.inthewar)
									..()
								else
									world<<"Sand has lost the war!"
									if(E.inthewar)
										E.loc=locate(11,320,3)
										E.inthewar=0
					src.createcorpse()
					src.deathforest=0
					src.nin=src.Mnin
					src.tai=src.Mtai
					src.gen=src.Mgen
					src.screwed=0
					src.overlays-='ama burn.dmi'
					src.overlays-='ama burn.dmi'
					src.overlays-='ama burn.dmi'
					src.overlays-='kyuubi.dmi'
					src.overlays-='kyuubi.dmi'
					src.overlays-='kyuubi.dmi'
					src.overlays-='kyuubi.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='cs.dmi'
					src.overlays-='sharingan.dmi'
					src.overlays-='sharingan.dmi'
					src.overlays-='sharingan.dmi'
					src.overlays-='sharingan.dmi'
					if(src.missingnin&&!M==src)
						M.missingkills+=1
						M.kills-=1
					src.jourou=0
					M.kills+=1
					src.Move_Delay=0
					src.resting = 1
					M.kubi=0
					M.Kshibari=0
					src.Kshibari=0
					src.verbs-=typesof(/mob/cliff/verb)
					src.doing = 1
					if(src.max_exp<=0)
						src.max_exp=0
					if(src.exp<=0)
						src.exp = 0
					src.Frozen = 0
					src.verbs -= new /mob/mission/verb/Escape()
					src.verbs -= new /mob/mission/verb/Escape()
					src.Moveing = 0
					src.firing = 1
					src.kubi=0
					src.health = src.maxhealth
					src.loc=locate(0,0,0)
					src<<"You will be brought back to your spawn point in 10 seconds!"
					sleep(80)
					src.loc=locate(11,320,3)
			else if(src.health <= 0)
				for(var/obj/shibari/K in world)
					if(src&&K.owner==src)
						del(K)
					if(M&&K.owner==M)
						del(K)
				for(var/obj/DemonMirror/S in world)
					if(S.owner==src)
						src.hyoushou=0
						M.hyoushou=0
						del(S)
					if(S.owner==M)
						src.hyoushou=0
						M.hyoushou=0
						del(S)
				for(var/obj/DenseThing/U in world)
					if(U.owner==src)
						src.hyoushou=0
						M.hyoushou=0
						del(U)
					if(U.owner==M)
						src.hyoushou=0
						M.hyoushou=0
						del(U)
				for(var/obj/shibaritrail/T in world)
					if(T.owner==src)
						del(T)
					if(T.owner==M)
						del(T)
				if(istype(src,/mob/enemy/leader))
					if(M.inmission)
						M<<"Your victorious! Accept your prize and good work!"
						M.Ryo+=5000
						M<<"You recieve 5000 Ryo"
						M.inmission=0
						M.bmission+=1
					del(src)
					return
				if(istype(src,/mob/enemy/orochimaru))
					if(M.inmission&&!M.FinishedA1)
						M<<"You have completed your mission and returned home safely!"
						M.Ryo+=9000
						M<<"You recieve 9000 Ryo"
						M.inmission=0
						M.amission+=1
						M.currentquest = "None"
						M.totalquests += 1
						M.FinishedA1=1
					del(src)
					return
				if(M.questS1&&!M.FinishedS1)
					if(src.name=="Dosu Kinuta (NPC)")
						M<<"You have completed your mission!"
						M.totalquests +=1
						M.FinishedS1=1
						M.currentquest = "None"
						M.questS1=0
						M.Ryo+=15000
						M.Mtai+=200
						M.exp+=500
						M.Mchakra+=200
						M.maxhealth+=220
						del(src)
						return
				if(M.questS2&&!M.FinishedS2)
					if(src.name=="Curse Seal Sasuke (NPC)")
						M<<"You have completed your mission!"
						M.totalquests +=1
						M.FinishedS2=1
						M.currentquest = "None"
						M.questS2=0
						M.Ryo+=100000
						M.Mtai+=2000
						M.exp+=50000
						M.Mchakra+=2000
						M.maxhealth+=2200
						M.loc = locate(11,320,3)
						del(src)
						return
				if(M.questS3&&!M.FinishedS3)
					if(src.name=="Tobi (NPC)")
						M<<"You have completed your mission!"
						M.totalquests +=1
						M.FinishedS3=1
						M.currentquest = "None"
						M.questS3=0
						M.Ryo+=1000000
						M.Mtai+=20000
						M.exp+=500000
						M.Mchakra+=20000
						M.maxhealth+=22000
						del(src)
						return
				if(M.Hatake&&!M.tokesharinganeye&&src.Uchiha)
					if(src.Clan=="Uchiha")
						if(prob(55))
							M<<"You pluke out the Uchiha's eye and put it in a frozen container!"
							M.tokesharinganeye = 1
				if(src.NOKILL)
					src.health = 1
					world<<"[M] was tring to kill [src] in a Safe Zone!"
					return
				if(src.BountyNinja)
					var/bountyamount = round(src.level/4)
					M<<"[M] got [bountyamount] for turning in [src]'s bounty!"
					M.Ryo += bountyamount
				if(istype(src,/mob/Gamabunta))
					for(var/mob/A in world)
						if(src.owner==A)
							M.kuchiyoseusing=0
					del(src)
				if(istype(src,/mob/Medium_Frog))
					for(var/mob/A in world)
						if(src.owner==A)
							M.kuchiyoseusing=0
					del(src)
				if(istype(src,/mob/Big_Slug))
					for(var/mob/A in world)
						if(src.owner==A)
							M.kuchiyoseusing=0
					del(src)
				if(istype(src,/mob/Medium_Slug))
					for(var/mob/A in world)
						if(src.owner==A)
							M.kuchiyoseusing=0
					del(src)
				if(istype(src,/mob/Big_Snake))
					for(var/mob/A in world)
						if(src.owner==A)
							M.kuchiyoseusing=0
					del(src)
				if(istype(src,/mob/Medium_Snake))
					for(var/mob/A in world)
						if(src.owner==A)
							M.kuchiyoseusing=0
					del(src)
				if(istype(src,/mob/enemy/rogueshinobi))
					if(M&&src)
						M<<"You have defeated a Rogue Shinobi!"
						M.roguekills+=1
						del(src)
						return
				if(src.isbunshin)
					flick("smoke2",src)
					sleep(5)
					del(src)
					return
				if(src.immortal)
					return
				if(M.bloodtaste)
					for(var/obj/Religion/jashinsymbol2/A in oview(0,M))
						if(A.owner==M)
							for(var/mob/C in world)
								if("[C]" in M.JashinRitual)
									M << "<font size=1>You killed [C]!"
									view(C) << "<font size=1>[C] takes the pain of [src]'s suffering for there blood shead!"
									view(M) << "<font size=1>[C] takes the pain of [src]'s suffering for there blood shead!"
									M<<"Jashin grants you temporary immortality for the blood shead."
									M.jashinpride += 1
									C.health = 0
									M.immortal=1
									M.bloodtaste = 1
									M.JashinRitual.Remove("[C]")
									M.JashinRitual.Remove("[C]")
									M.JashinRitual.Remove("[C]")
				if(src.NPC)
					del(src)
					return
				if(src.isdog)
					for(var/mob/pet/P in world)
						if(P.owner == M)
							P.loc = P.owner
							P.health=0
							return
				world << "<font size=1><B>[src] has been killed by [M]!"
				src.deathforest=0
				if(src.earthscroll)
					for(var/obj/earthscroll/S in src.contents)
						S.loc = M.loc
				if(src.heavenscroll)
					for(var/obj/heavenscroll/F in src.contents)
						F.loc = M.loc
				src.points =0
				src.deaths+=1
				src.finals=0
				src.inmission=0
				src.deathforest=0
				src.inthewar=0
				if(global.roleplay)
					if(src.name=="Kyuubi (NPC)")
						if(!src.Kyuubi)
							if(prob(25))
								src<<"You have killed the kyuubi and it has been sealed inside you."
								M.verbs += /mob/Demon/verb/DKyuubi
								src<<"<b><font color=red>You gained the Kyuubi</font>"
								world<<"<b><font color=yellow>Kyuubi has been sealed into [M]!</font></b>"
								roleplay=0
								M.Kyuubi=1
								del(src)
							else
								world<<"<b><font color=yellow>Kyuubi has failed to have been sealed into [M] and has escaped!</font></b>"
								roleplay=0
								del(src)
					if(src.name=="Shukaku (NPC)")
						if(!src.Shukaku)
							if(prob(25))
								src<<"You have killed the Shukaku and it has been sealed inside you."
								M.verbs += /mob/Demon/verb/DShukaku
								src<<"<b><font color=red>You gained Shukaku</font>"
								world<<"<b><font color=yellow>Shukaku has been sealed into [M]!</font></b>"
								roleplay=0
								M.Shukaku=1
								del(src)
							else
								world<<"<b><font color=yellow>Shukaku has failed to have been sealed into [M] and has escaped!</font></b>"
								roleplay=0
								del(src)
					if(src.name=="Sanbi (NPC)")
						if(!src.Sanbi)
							if(prob(25))
								src<<"You have killed the Sanbi and it has been sealed inside you."
								M.verbs += /mob/Demon/verb/DSanbi
								src<<"<b><font color=red>You gained Sanbi</font>"
								world<<"<b><font color=yellow>Sanbi has been sealed into [M]!</font></b>"
								roleplay=0
								M.Sanbi=1
								del(src)
							else
								world<<"<b><font color=yellow>Sanbi has failed to have been sealed into [M] and has escaped!</font></b>"
								roleplay=0
								del(src)
					if(src.name=="Hachibi (NPC)")
						if(!src.Hachibi)
							if(prob(25))
								src<<"You have killed the Hachibi and it has been sealed inside you."
								M.verbs += /mob/Demon/verb/DHachibi
								src<<"<b><font color=red>You gained Hachibi</font>"
								world<<"<b><font color=yellow>Hachibi has been sealed into [M]!</font></b>"
								roleplay=0
								M.Hachibi=1
								del(src)
							else
								world<<"<b><font color=yellow>Hachibi has failed to have been sealed into [M] and has escaped!</font></b>"
								roleplay=0
								del(src)
					if(src.name=="Nibi (NPC)")
						if(!src.Nibi)
							if(prob(25))
								src<<"You have killed the Nibi and it has been sealed inside you."
								M.verbs += /mob/Demon/verb/DNibi
								src<<"<b><font color=red>You gained Nibi</font>"
								world<<"<b><font color=yellow>Nibi has been sealed into [M]!</font></b>"
								roleplay=0
								M.Nibi=1
								del(src)
							else
								world<<"<b><font color=yellow>Nibi has failed to have been sealed into [M] and has escaped!</font></b>"
								roleplay=0
								del(src)
					if(src.name=="Gobi (NPC)")
						if(!src.Gobi)
							if(prob(25))
								src<<"You have killed the Gobi and it has been sealed inside you."
								M.verbs += /mob/Demon/verb/DGobi
								src<<"<b><font color=red>You gained Gobi</font>"
								world<<"<b><font color=yellow>Gobi has been sealed into [M]!</font></b>"
								roleplay=0
								M.Gobi=1
								del(src)
							else
								world<<"<b><font color=yellow>Gobi has failed to have been sealed into [M] and has escaped!</font></b>"
								roleplay=0
								del(src)
				if(istype(M,/mob)&&M.inthewar&&warring)
					for(var/mob/E in world)
						if(E.inthewar)
							if(E.z==19&&E.Village=="Leaf"&&E.inthewar)
								..()
							else
								world<<"<b>Leaf has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Mist"&&E.inthewar)
								..()
							else
								world<<"<b>Mist has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Cloud"&&E.inthewar)
								..()
							else
								world<<"<b>Lightning has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Rain"&&E.inthewar)
								..()
							else
								world<<"<b>Rain has lost the war!"
								if(E.inthewar)
									E.loc=locate(342,357,1)
									E.inthewar=0
							if(E.z==19&&E.Village=="Earth"&&E.inthewar)
								..()
							else
								world<<"<b>Earth has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Grass"&&E.inthewar)
								..()
							else
								world<<"<b>Grass has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Rain"&&E.inthewar)
								..()
							else
								world<<"<b>Rain has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Sound"&&E.inthewar)
								..()
							else
								world<<"<b>Sound has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Waterfall"&&E.inthewar)
								..()
							else
								world<<"<b>Waterfall has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
							if(E.z==19&&E.Village=="Sand"&&E.inthewar)
								..()
							else
								world<<"Sand has lost the war!"
								if(E.inthewar)
									E.loc=locate(11,320,3)
									E.inthewar=0
									warring=0
				src.createcorpse()
				src.nin=src.Mnin
				src.tai=src.Mtai
				src.overlays-='kyuubi.dmi'
				src.overlays-='kyuubi.dmi'
				src.overlays-='kyuubi.dmi'
				src.overlays-='ama burn.dmi'
				src.overlays-='ama burn.dmi'
				src.overlays-='ama burn.dmi'
				src.overlays-='cs.dmi'
				src.overlays-='cs.dmi'
				src.CS=0
				src.overlays-='cs.dmi'
				src.overlays-='cs.dmi'
				src.gen=src.Mgen
				src.screwed=0
				if(src.missingnin&&!M==src)
					M.missingkills+=1
					M.kills-=1
				src.jourou=0
				if(M)
					M.kills+=1
					M.kubi=0
					M.Kshibari=0
				src.Move_Delay=0
				src.resting = 1
				src.Kshibari=0
				src.verbs-=typesof(/mob/cliff/verb)
				src.doing = 1
				if(src.max_exp<=0)
					src.max_exp=0
				if(src.exp<=0)
					src.exp = 0
				src.Frozen = 0
				src.verbs -= new /mob/mission/verb/Escape()
				src.verbs -= new /mob/mission/verb/Escape()
				src.Moveing = 0
				src.firing = 1
				src.kubi=0
				src.health = src.maxhealth
				src.loc=locate(0,0,0)
				src<<"You will be brought back to your spawn point in 10 seconds!"
				sleep(80)
				src.loc=locate(11,320,3)
	proc/thingy()
		src.deaths+=1
		src.Frozen = 0
		src.Moveing = 0
		src.firing = 0
		src.doing = 0
mob
	proc
		DeathCheck6(mob/M)
			if(src.NPC)
				del(M)
			if (M.health <= 0)
				world << "<font size=1><b>[M] has drowned!"
				M.dead=1
				M.deathforest=0
				if(M.earthscroll==1)
					src.earthscroll=1
				if(M.heavenscroll==1)
					src.heavenscroll=1
				M.deaths+=1
				M.loc=locate(11,320,3)
				M.health = src.maxhealth
				M.chakra = src.Mchakra
				M.Frozen = 0
				M.verbs-=typesof(/mob/cliff/verb)
				M.Moveing = 0
				M.Move_Delay=0
				M.Kshibari=0
				M.kubi=0
				M.firing = 1
				if(M.max_exp<=0)
					M.max_exp=0
				if(M.exp<=0)
					M.exp = 0
				M.doing = 1
				for(var/mob/npcs/Bunshin/B)
					B.Die()
					del(B)
				for(var/mob/npcs/KBunshin/K)
					K.Die()
					del(K)
				src.loc=locate(0,0,0)
				src.resting = 0
				src.doing = 0
				src.screwed=0
				src.jourou=0
				if(src.Mountain)
					src.Mountain=0
					src.Move_Delay = 1
				if(src.Weights)
					src.Weights=0
					src.Move_Delay = 1
				src<<"You will be brought back to your spawn point in 10 seconds!"
				sleep(80)
				src.loc=locate(11,320,3)
				if(src.onwater)
					src.onwater=0
				if(inwar1 == 1)
					war1 -= 1
				if(inwar2 == 1)
					war2 -= 1
				if(src.puppet)
					usr.verbs -= new /mob/puppet/verb/PuppetNorth()
					usr.verbs -= new /mob/puppet/verb/PuppetSouth()
					usr.verbs -= new /mob/puppet/verb/PuppetEast()
					usr.verbs -= new /mob/puppet/verb/PuppetWest()
				if(src.guildb)
					if(src.opponent == "[M]")
						for(var/mob/C in world)
							if(C.guild_name == src.guild_name)
								C << "<FONT color = green>Guild Battle Information:<FONT color = White> [src] Has got their Ass beat up by [M]!"
						M.guildb = 0
						src.guildb = 0
						src << "<Font color=white>Your base power has been obtained."
						M << "<Font color=white>Your base power has been obtained."
client
	mouse_pointer_icon='cursors.dmi'
	command_text = "OOC "
mob
	DblClick()
		if(src.client)
			if(usr.seen)
				return
			usr<<"<font size=3><font color=red>[src]<font color=yellow> Info:"
			usr<<"<font size=2><font color=blue>-----------------------------"
			usr<<"<font size=3><font color=red>Name:<font color=yellow> [src.name]"
			if(src.SakonUkon)
				usr<<"<font size=3><font color=red>Twins Name:<font color=yellow> [src.brothersname]"
			usr<<"<font size=3><font color=red>Clan:<font color=yellow> [src.Clan]"
			usr<<"<font size=3><font color=red>Rank:<font color=yellow> [src.rank]"
			usr<<"<font size=3><font color=red>Gamer Rank:<font color=yellow> [src.Rank2]"
			usr<<"<font size=3><font color=red>Level:<font color=yellow> [src.level]"
			usr<<"<font size=3><font color=red>Experience:<font color=yellow> [exp]/[max_exp]"
			usr<<"<font size=3><font color=red>Home Village:<font color=yellow> [src.Village]"
			var/hpp=round(src.health*100/src.maxhealth)
			var/mch=round(src.chakra*100/src.Mchakra)
			usr<<"<font size=3><font color=red>Stamina:<font color=yellow> [src.health]/[src.maxhealth] ([hpp]%)"
			usr<<"<font size=3><font color=red>Chakra:<font color=yellow> [src.chakra]/[src.Mchakra] ([mch]%)"
			var/ttexp=round(src.taiexp*100/src.mtaiexp)
			var/nnexp=round(src.ninexp*100/src.mninexp)
			var/ggexp=round(src.genexp*100/src.mgenexp)
			usr<<"<font size=3><font color=red>Taijutsu:<font color=yellow> [src.tai]/[src.Mtai] ([ttexp]%)"
			usr<<"<font size=3><font color=red>Ninjutsu:<font color=yellow> [src.nin]/[src.Mnin] ([nnexp]%)"
			usr<<"<font size=3><font color=red>Genjutsu:<font color=yellow> [src.gen]/[src.Mgen]  ([ggexp]%)"
			usr.seen=1
			sleep(30)
			if(usr)
				usr.seen=0
		else if(src.isdog)
			if(usr.seen)
				return
			if(src.owner==usr)
				usr<<"<font size=3><font color=red>[src]<font color=yellow> Info:"
				usr<<"<font size=2><font color=blue>-----------------------------"
				usr<<"<font size=3><font color=red>Name:<font color=yellow> [src.name]"
				usr<<"<font size=3><font color=red>Owner:<font color=yellow> [src.owner]"
				usr<<"<font size=3><font color=red>Status:<font color=yellow> [src.Rank2]"
				var/hpp=round(src.health*100/src.maxhealth)
				var/mch=round(src.chakra*100/src.Mchakra)
				usr<<"<font size=3><font color=red>Stamina:<font color=yellow> [src.health]/[src.maxhealth] ([hpp]%)"
				usr<<"<font size=3><font color=red>Chakra:<font color=yellow> [src.chakra]/[src.Mchakra] ([mch]%)"
				var/ttexp=round(src.taiexp*100/src.mtaiexp)
				var/nnexp=round(src.ninexp*100/src.mninexp)
				var/ggexp=round(src.genexp*100/src.mgenexp)
				usr<<"<font size=3><font color=red>Taijutsu:<font color=yellow> [src.tai]/[src.Mtai] ([ttexp]%)"
				usr<<"<font size=3><font color=red>Ninjutsu:<font color=yellow> [src.nin]/[src.Mnin] ([nnexp]%)"
				usr<<"<font size=3><font color=red>Genjutsu:<font color=yellow> [src.gen]/[src.Mgen] ([ggexp]%)"
				usr.seen=1
				sleep(30)
				if(usr)
					usr.seen=0
			else
				usr<<"<font size=3><font color=red>[src]<font color=yellow> Info:"
				usr<<"<font size=2><font color=blue>-----------------------------"
				usr<<"<font size=3><font color=red>Name:<font color=yellow> [src.name]"
				for(var/mob/M in world)
					if(src.owner==M)
						usr<<"<font size=3><font color=red>Owner:<font color=yellow> [M.name]"
				usr<<"<font size=3><font color=red>Status:<font color=yellow> [src.Rank2]"
				usr<<"<font size=3><font color=red>Health:<font color=yellow> [src.health]/[src.maxhealth]"
				usr.seen=1
				sleep(30)
				if(usr)
					usr.seen=0
turf
	DEADSPAWN
		Enter()
			if(usr.inspecialstate)
				usr<<"Revert before leaving spawn!"
				return 0
			if(istype(usr,/mob/pet/))
				var/mob/pet/P
				var/O=P.owner
				usr.loc=O
			if(istype(usr,/mob/))
				if(usr.client)
					usr.dead=0
					usr.resting = 0
					usr.doing = 0
					usr.Frozen = 0
					usr.Moveing = 0
					usr.firing = 0
					usr.doing = 0
					usr.Mountain=0
					usr.onwater=0
					if(usr.leafS)
						usr.loc=locate(189,196,1)
					if(usr.rainS)
						usr.loc=locate(342,357,1)
					if(usr.sandS)
						usr.loc=locate(46,17,1)
					if(usr.soundS)
						usr.loc=locate(12,308,1)
					if(usr.earthS)
						usr.loc=locate(12,308,1)
					if(usr.lightningS)
						usr.loc=locate(304,362,1)
					if(usr.mistS)
						usr.loc=locate(296,47,1)
					if(usr.spawnfourS)
						usr.loc=locate(274,211,3)
					if(usr.akatsukiS)
						usr.loc=locate(208,155,3)
					if(usr.soundorgS)
						usr.loc=locate(71,137,3)
					if(usr.missingninjaS)
						usr.loc=locate(209,12,1)
mob/var
	akatsukimember=0
	akatsukileader=0
	spawnfourleader=0
	spawnfourmember=0
	soundmember=0
	soundleader=0
	hebileader=0
	hebimember=0
	hawkleader=0
	hawkmember=0
	Policemember=0
	Policeleader=0
	Missingmember=0
	Missingleader=0
	SSOMmember=0
	SSOMleader=0
mob/akatsuki/verb/InviteA(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="None")
		M.Village="Akatsuki"
		M.rank="Akatsuki Member"
		var/obj/AKAH/H = new()
		var/obj/AKAS/S = new()
		H.loc=M
		S.loc=M
		M.leafS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.missingninjaS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=1
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
		M.cap = Ocap
		M.akatsukimember=1
mob/akatsuki/verb/BootA(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Akatsuki"&&M.akatsukimember)
		M.Village="None"
		M.rank="Missing Rank-E"
		for(var/obj/AKAH/H in M.contents)
			del(H)
		for(var/obj/AKAS/S in M.contents)
			del(S)
		M.cap = Mcap
		M.akatsukimember=0
		M.leafS=0
		M.mistS=0
		M.sandS=0
		M.missingninjaS=1
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
	else
		usr<<"Cannot be done, Hes either the leader or not even in Akatsuki"
mob/hebi/verb/InviteHE(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="None")
		M.Village="Hebi"
		M.rank="Hebi Member"
		var/obj/SoundS/Q = new()
		Q.loc=M
		M.leafS=0
		M.rainS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.missingninjaS=0
		M.soundorgS=1
		M.waterfallS=0
		M.lightningS=0
		M.cap = Ocap
		M.akatsukimember=1
mob/hebi/verb/BootHE(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Hebi"&&M.akatsukimember)
		M.Village="None"
		M.rank="Missing Rank-E"
		for(var/obj/SoundS/H in M.contents)
			del(H)
		M.cap = Mcap
		M.akatsukimember=0
		M.leafS=0
		M.rainS=0
		M.mistS=0
		M.missingninjaS=1
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
	else
		usr<<"Cannot be done, Hes either the leader or not even in Hebi"
mob/hawk/verb/InviteHA(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="None")
		M.Village="Hawk"
		M.rank="Hawk Member"
		var/obj/AKAH/H = new()
		var/obj/AKAS/S = new()
		H.loc=M
		S.loc=M
		M.leafS=0
		M.rainS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.missingninjaS=0
		M.grassS=0
		M.akatsukiS=0
		M.soundorgS=1
		M.waterfallS=0
		M.lightningS=0
		M.cap = Ocap
		M.akatsukimember=1
mob/hawk/verb/BootHA(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Hawk"&&M.akatsukimember)
		M.Village="None"
		M.rank="Missing Rank-E"
		for(var/obj/AKAH/H in M.contents)
			del(H)
		for(var/obj/AKAS/S in M.contents)
			del(S)
		M.cap = Mcap
		M.akatsukimember=0
		M.leafS=0
		M.rainS=0
		M.missingninjaS=1
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
	else
		usr<<"Cannot be done, Hes either the leader or not even in Hawk"
mob/spawnfour/verb/InviteSF(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="None")
		M.Village="Spawn Four of the Devil"
		M.rank="Spawn Four Member"
		var/obj/SpawnFourS/S = new()
		S.loc=M
		M.leafS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.missingninjaS=0
		M.akatsukiS=0
		M.spawnfourS=1
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
		M.cap = Ocap
		M.spawnfourmember=1
mob/spawnfour/verb/BootSF(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Spawn Four of the Devil"&&M.spawnfourmember)
		M.Village="None"
		M.rank="Missing Rank-E"
		for(var/obj/SpawnFourS/S in M.contents)
			del(S)
		M.cap = Mcap
		M.spawnfourmember=0
		M.leafS=0
		M.missingninjaS=1
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.spawnfourS=0
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
	else
		usr<<"Cannot be done, Hes either the leader or not even in Spawn Four of the Devil"
mob/sound/verb/InviteS(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="None")
		M.Village="Sound Organization"
		M.rank="Sound Member"
		M.soundmember=1
		M.leafS=0
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.missingninjaS=0
		M.soundorgS=1
		M.waterfallS=0
		M.lightningS=0
		var/obj/SoundS/Q = new()
		Q.loc=M
		M.cap = Ocap
mob/sound/verb/BootS(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Sound"&&M.soundmember)
		M.Village="None"
		M.rank="Missing Rank-E"
		M.soundmember=0
		for(var/obj/SoundS/S in M.contents)
			del(S)
		M.cap = Mcap
		M.leafS=0
		M.missingninjaS=1
		M.mistS=0
		M.sandS=0
		M.soundS=0
		M.earthS=0
		M.rainS=0
		M.grassS=0
		M.akatsukiS=0
		M.soundorgS=0
		M.waterfallS=0
		M.lightningS=0
	else
		usr<<"Cannot be done, Hes either the leader or not even in Sound"
mob/Police/verb/InviteS(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="Leaf"&&M.rank=="Jounin")
		M.Village="Police"
		M.rank="Police Member"
		M.Policemember=1
		M.cap = Ocap
mob/Police/verb/BootS(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Police"&&M.Policemember)
		M.rank="Missing Rank-E"
		M.Village="None"
		M.Policemember=0
		M.cap = Mcap
	else
		usr<<"Cannot be done, Hes either the leader or not even in Police"
mob/Missing/verb/InviteS(mob/M in world)
	set category="Oranization"
	set name="Organization Invite"
	if(M.Village=="None"&&M.rank=="Missing Rank-B")
		M.Village="Missing"
		M.Missingmember=1
		M.cap = Ocap
mob/Missing/verb/BootS(mob/M in world)
	set category="Oranization"
	set name="Organization Boot"
	if(M.Village=="Missing"&&M.Missingmember)
		M.rank="Missing Rank-E"
		M.Village="None"
		M.Missingmember=0
		M.cap = Mcap
	else
		usr<<"Cannot be done, Hes either the leader or not even in Missing"
