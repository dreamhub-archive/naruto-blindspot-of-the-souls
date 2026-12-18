mob
	proc
		Admingive()
			if(src.key == "Killop")
				src.verbs += typesof(/mob/Mowner/verb)
				src.verbs += typesof(/mob/Mowner2/verb)
				src.Rank2 = "Game Creator"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(-Game Creator has Connected -)"

			if(src.key == "")
				src.verbs += typesof(/mob/Mowner/verb)
				src.verbs += typesof(/mob/Mowner2/verb)
				src.GM=1

			if(src.key == "")
				src.verbs += typesof(/mob/Mowner/verb)
				src.verbs += typesof(/mob/Mowner2/verb)
				src.verbs += typesof(/mob/AA/verb)
				src.Rank2 = "Owner #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- Owner - has Connected -)"

			if(src.key == "")
				src.verbs += typesof(/mob/Mowner/verb)
				src.verbs += typesof(/mob/Mowner2/verb)
				src.Rank2 = "Owner #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- World is thrown into chaos as  joins -)"

			if(src.key == "")
				src.verbs += typesof(/mob/Mowner/verb)
				src.Rank2 = "Trial Owner #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- Owner (input username) has Connected -)"

			if(src.key == "")
				src.verbs += typesof(/mob/Mowner/verb)
				src.Rank2 = "Trial Owner #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- Owner (input username) has Connected -)"

			if(src.key == "")
				src.verbs += typesof(/mob/owner/verb)
				src.Rank2 = "Co-Owner #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- Death spreads as Elochai joins -)"

			if(src.key == "")
				src.verbs += typesof(/mob/owner/verb)
				src.Rank2 = "Co-Owner #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- Earth begins to fall apart as Totitox_s begins to join -)"

			if(src.key == "")
				src.verbs += typesof(/mob/Mowner/verb)
				src.verbs += typesof(/mob/Mowner2/verb)
				src.verbs += typesof(/mob/owner/verb)
				src.Rank2 = "Co-Owner #3"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(- The autmosphere breaks up from the pressure of goon680 joining -)"

			if(src.key == "")
				src.verbs += typesof(/mob/owner/verb)
				src.Rank2 = "Co-Owner #4"
				src.GM=1
				world<<"<center><b><u></u><font color=\"red\">(-  Co-Owner (Haku_Crack) has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/owner/verb)
				src.Rank2 = "Trial Co-Owner #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- (input username)(Game Host) has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/owner/verb)
				src.Rank2 = "Trial Co-Owner #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- (input username)(Game Host) has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Admin/verb)
				src.Rank2 = "Administrator #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- Tenkaru Nokamoto has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Admin/verb)
				src.Rank2 = "Administrator #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- Terrell1000 has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Admin/verb)
				src.Rank2 = "Administrator #3"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Admin/verb)
				src.Rank2 = "Trial Administrator #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(-  has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Admin/verb)
				src.Rank2 = "Trial Administrator #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- (input username) has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Enforcer #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(-  Goten2298 has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Enforcer #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(-  Limeee has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Enforcer #3"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- Chazo21  has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Trial Enforcer #1"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(- Kahleil  has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Trial Enforcer #2"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(-  (input username) has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Trial Enforcer #3"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(-  (input username) has Connected-)"

			if(src.key == "")
				src.verbs += typesof(/mob/Enforcer/verb)
				src.Rank2 = "Enforcer #7"
				src.GM=1
				world<<"<center><b><u></u><font color=\"blue\">(-  (input username) has Connected-)"


//////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////************//////////////////////////////////////////////
///////////////////////////////////////*Player Rules*/////////////////////////////////////////////
////////////////////////////////////////************//////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////


var/PlayerRules={"<html>
<b><font color = red><body bgcolor=black>
<font color="#FFFFFF" size="-1" face="Arial, Helvetica, sans-serif"><big><font color="#FF0000">Some Player
 Rules</font></big><br>
<br>
<i>These rules must be read carefully. Dont follow them and you will be punished.</i><br>
<br>
1- No AFK training allowed!<br>
2- Do not death avoid by logging off.<br>
3- Do not avoid any jutsu's by relogging or you will be punished!<br>
4- Do not Ask For Rank changes!<br>
5- Multikeying is NOT allowed!<br>
6- Do not dis-respect anyone (they could be sensative)!<br>
7- Do not abuse any bugs, report them to a GM.<br>
8- Please Dont Say This is a Rip Because if you do you can just get off<br>
9- GM's Avoid <u>EDIT AT ALL COST</u><br>
10- To exit game go to top left corner and click client then quit</u><br>
<br>

<br>
<font color="#FFFFFF" size="-1" face="Arial, Helvetica, sans-serif"><big><font color="#FF0000">Announcements
</font></big><br>
<br>[annc_1]<br>
<br>[annc_2]<br>
<br>[annc_3]<br>
<br>[annc_4]<br>
<br>[annc_5]<br>"}


mob/proc/PlayerRulesSpawn()
	var/PlayerRules = {"
		<html>
		<b><font color = red><body bgcolor=black>
		<font color="#FFFFFF" size="-1" face="Arial, Helvetica, sans-serif"><big><font color="#FF0000">Player
		 Rules</font></big><br>
		<br>
		<i>These rules must be read carefully. Dont follow them and you will be punished.</i><br>
		<br>
		1- No AFK training allowed, only AFK Meditating ( unless free AFK mode is on )<br>
		2- Do not death avoid by logging off.<br>
		3- Do not avoid the filter<br>
		4- Do not Ask For Rank changes.<br>
		5- Multikeying is NOT-Allowed.<br>
		6- Do not dis-respect anyone (they could be sensative.<br>
		7- Do not abuse any bugs, report them to an GM.<br>
		8- Please Dont Say This is a Rip Because if you do you can just get off<br>
		9- GM's Avoid <u>EDIT AT ALL COST</u><br>
		<br>

		<br>
		<font color="#FFFFFF" size="-1" face="Arial, Helvetica, sans-serif"><big><font color="#FF0000">Announcements
		</font></big><br>
		<br>Massive Updates<br>
		<br>Almost Weekly<br>
		<br>Tell Your Friends<br>
		<br>[annc_4]<br>
		<br>[annc_5]<br>
		"}
	usr << browse(PlayerRules)