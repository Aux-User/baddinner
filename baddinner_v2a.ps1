## EXECUTION POLICY
## This script may be blocked by the current PowerShell execution policy.
## If you encounter this issue, consult Microsoft's documentation
## on PowerShell execution policies before making any changes.
##
## Avoid changing the system-wide execution policy.
## Any policy changes should be limited to CurrentUser scope.
##
## Remember to restore your original execution policy
## if you decide to change it temporarily.
##
## No spoilers!
##
## Icon credit:
## Steak icons created by Febrian Hidayat - Flaticon
## https://www.flaticon.com/free-icons/steak
#
#
#
#
#
#


#Definte function

function melee {

$FOEHP = 8
$FOEAC = 10
$PCHP = 10
$PCAC = 8

function pc-atk {
  param ($ac)
  $d20 = (1..20) | get-random
  write-host "You attack the rabid vegan."
  start-sleep 1
  return $d20
}

function pc-dmg {
  $dmg = (1..4) | get-random
  write-host "Your steak knife slices the rabid vegan for $dmg damage!"
  return $dmg
}

function foe-atk {
  param ($ac)
  $d20 = (1..20) | get-random
  write-host "The rabid vegan attacks you."
  start-sleep 1
  return $d20
}

function foe-dmg {
  $dmg = (1..3) | get-random
  write-host "The rabid vegan pummels you for $dmg damage!"
  return $dmg
}

$turn = "PC"

while (($PCHP -gt 0) -or ($FOEHP -gt 0)) {
  if ($turn -eq "PC") {
    $d20result = pc-atk -ac $FOEAC
start-sleep 1    
    if ($d20result -ge $FOEAC) {
      Write-Host "Your strike is true!"
      $dmgresult = pc-dmg
      $FOEHP -= $dmgresult
      Write-Host "The rabid vegan has $FOEHP hit points left.
"
    } else {
      Write-Host "You miss as your slice goes wide!
"
    }
    
    $turn = "Foe"
  } else {
    $d20result = foe-atk -ac $PCAC
start-sleep 1
    if ($d20result -ge $PCAC) {
      Write-Host "His blows connect!"
      $dmgresult = foe-dmg
      $PCHP -= $dmgresult
      Write-Host "You have $PCHP hit points left.
"
    } else {
      Write-Host "His flailing arms miss you completely!
"
    }
    
    $turn = "PC"
  }
  
  # Check game over conditions
  if ($PCHP -le 0) {
    write-host "Your vision fades to black as you lose consciousness under the unrelenting assault of the rabid vegan.
YOU ARE DEAD!!!
R.I.P.!!!" -foregroundColor red
""
	read-host "Press ENTER to exit"
	exit
  } elseif ($FOEHP -le 0) {
    write-host "Your slice severs the jugular of the rabid vegan, who slumps to the ground that is now stained with his lifeblood.
The rabid vegan is DEAD!!!
You gain 10 experience points." -foreground green
""
	read-host "Press ENTER to exit"
	exit
  }
}

}


#Actual game starts

write-host ""
$PCNAME = read-host "What is your name?"
write-host ""
write-host "$PCNAME, you are seated at your table and have just been served your meal. After a long hard day at work, you are ready to enjoy your steak. The aroma tantalises your senses and your stomach growls while your eyes take in its juiciness and your body eagerly anticipates the pending nourishment."
write-host ""
write-host "The moment is interrupted when a Vegan intrudes upon your personal space, sticking his face right next to yours."
write-host ""
write-host """That's DISGUSTING! How can you live with yourself? An animal lived and died in cruel captivity just so that you could eat it! There ARE plant-based alternatives, or are you too stupid to look them up?"""
write-host ""
read-host "Press ENTER to continue"
write-host ""
$CHOICE1 = read-host "Do you:
1) Attempt to de-escalate the situation
2) Stand your ground
3) Perform a pre-emptive strike as you think the Vegan has an aggressive posture and will do doubt become violent"
write-host ""
switch ($CHOICE1)
{
	1 {""
"Your attempts at keeping the peace only embolden the Vegan. Climbing up the morality pedestal, he continues to virtue signal and his spittle goes all over your steak. Eventually, he climaxes morally and leaves you alone. Alone with your steak now defiled with his holier-than-thou spittle.
So much for doing the right thing."
	""}
	2 {""
"You stand up and place your hand on his shoulder, pushing him back to arm's length while telling him to back off.

He slaps your hand away and screams at the top of his lungs. 

""YOU TOUCHED ME WITH YOUR FILTHY SHIT STAINED HANDS!!! I'M GONNA KILL YOU!!!"""
write-host ""
write-host "Reflexively, you reach out for the closest item to use in your defence as the rabid vegan begins his assault."
write-host ""

$CHOICE2 = read-host "Do you grab:
1) The steak knife
2) The steak"
write-host ""
switch ($CHOICE2)
{
	1 {melee}
	2 {""
"Out of desparation, you grab whatever you can. In this case, it is your steak. The rabid vegan's eyes go wide with horror as you bring it up to strike him, landing your meaty attack square into his face.
""AAAHHH!!! IT BURNS!!!""
He screams and claws at his face as if it is on fire as he runs out of the diner.
As you look sadly upon your ruined steak, think you hear a Wilhelm scream followed by the thud of a body somewhere in the distance."
""}
}
}
	3 {""
"You lash out at the Vegan with your utensil and score a hit as he is taken by surprise!
The aggressive provocateur plays the victim and screams bloody murder.
Soon, your are detained by security officers and your steak remains unfinished."
	""}
}

read-host "Press ENTER to exit"