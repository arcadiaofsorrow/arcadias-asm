an expanded version of something that i made for my hack, hearts that bleed, where we have a pegasus knight who's prf uses his luck stat for attack. this patch allows the user to define specific weapons that can use any of the 7 main stats (strength, magic, skill, speed, luck, defense and resistance) to calculate attack. the opponents defense stat is used unless the attack resistance bitflag is checked in the weapon's main item editor menu, even if it's set in this patch to use magic for attack. it utilizes the str/mag split included in FEBuilder skill system so having the most up to date version of skillsys is required to use it. this is my first time including a FEBuilder patches menu editor in one of my asm projects so let me know if you run into any issues with that. 

<img width="500" height="344" alt="{D4164223-A78D-454F-8613-B02BCC9FFB9C}" src="https://github.com/user-attachments/assets/30862144-3cfa-4d35-bd74-66c7e1da5f51" /> <img width="500" height="332" alt="{39A10A51-9494-4664-BE9B-4B1C7065C416}" src="https://github.com/user-attachments/assets/6f6175f2-8ade-404e-8982-5238d86a992b" />

left is the rapier using eirika's strength stat like normal, right is using eirika's speed stat with the patch

## configuration and installation

unlike many of my other patches, this one comes with an editor menu that can be configured through the FEBuilder patches menu so it requires a bit different of a set up to install rather than just inserting an installer.event.

1. in the folder you installed FEBuilder to on your PC there should be a folder called config, the inside of it should look like this. click on the folder title patch2 and then within that folder click on the folder titled FE8U. this is the folder that stores all your FEBuilder patches, even if you don't have them installed on your project's ROM. copy this path from your file explorer. should look something like C:\FOLDER YOU INSTALLED FEBUILDER TO\config\patch2\FE8U.
<img width="634" height="264" alt="748371979-e9c1f81a-2122-40e3-8362-76e201fd24cc" src="https://github.com/user-attachments/assets/8f13a7a9-a086-41ca-a3b2-b8b4858c964f" />
<img width="626" height="236" alt="748374184-b4d17062-e413-4529-a2aa-b0cd29da7b84" src="https://github.com/user-attachments/assets/d88eb83c-96f2-42a6-8444-03e81196b1e8" />

2. unzip the folder you downloaded off the GitHub into the ...config\patch2\FE8U path on your PC, then start up FEBuilder and go into the patches menu. when you search "custom weapon attack stat" in the patches menu now our patch should up now! install the patch and then go to the editor menu.
<img width="686" height="631" alt="{E47B7E32-5797-4C22-A042-B38E7457E8FD}" src="https://github.com/user-attachments/assets/0a9ec5e2-fbf1-467d-ab93-dd03b1609734" />

3. pretty simple from here, but click data expansion and define the amount of weapons you want to add and then select the attack stat you want them to use and press write and voila! that weapon now uses whatever stat you set in the editor for attack!
<img width="661" height="327" alt="{1D56C30F-083D-41C5-A01B-8FC2411BDB3A}" src="https://github.com/user-attachments/assets/bf5ccfd9-dc91-43e9-b4a0-627844b80504" />
