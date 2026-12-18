an expanded version of something i made for my hack, hearts that bleed, for our apothecary that uses special bows that act as staves. this patch allows the user to define specific weapon IDs that can act as staves while retaining all the attributes of a weapon. this patch relies on several functions of FEBuilder's skill systems so having the most up to date version installed on your project's ROM is required to utilize it. the useability of these weapon staves by units is linked to their weapon rank in the related weapon so notably they don't need a staff rank to use it and will gain weapon exp in the type as the weapon stave instead of staff exp. weapon defined as staves must have the staff bitflag checked on in the main item editor menu but their item type should still be set to the type of weapon they are, NOT a staff. these weapon staves can still attack and deal damage normally if they're set as equippable in the main item editor menu but if they're not equippable they'll still gain the associated weapon exp when used as a stave. for battle animations: bc people really seemed to like this in hearts that bleed, if a weapon stave is used within the range it's set to in the item editor the normal attack animation will play even if the stave is being used on an ally (eg if a bow is being used as a heal staff they unit will shoot an arrow at the person they're healing. it looks very silly:)) if the unit/a unit's class has an animation defined for long range battle it will use that but if they don't the animation will default to map only when used at any range larger than what is set in the item editor. this is my first time including a FEBuilder patches menu editor in one of my asm projects so let me know if you run into any issues with that.

<img width="500" height="332" alt="weaponstaves1" src="https://github.com/user-attachments/assets/da4d3e13-e845-4816-9c3b-c7b290a22579" /> <img width="500" height="333" alt="weaponstaves2" src="https://github.com/user-attachments/assets/a8798950-b6e8-4b16-a578-3f54805f788b" />

## configuration and installation

unlike many of my other patches, this one comes with an editor menu that can be configured through the FEBuilder patches menu so it requires a bit different of a set up to install rather than just inserting an installer.event.

1. in the folder you installed FEBuilder to on your PC there should be a folder called config, the inside of it should look like this. click on the folder title patch2 and then within that folder click on the folder titled FE8U. this is the folder that stores all your FEBuilder patches, even if you don't have them installed on your project's ROM. copy this path from your file explorer. should look something like C:\FOLDER YOU INSTALLED FEBUILDER TO\config\patch2\FE8U.
<img width="634" height="264" alt="{1133FA0B-D6AD-487D-BD26-4386B4DF77BC}" src="https://github.com/user-attachments/assets/e9c1f81a-2122-40e3-8362-76e201fd24cc" />

2. unzip the folder you downloaded off the GitHub into its own folder in ...config\patch2\FE8U path on your PC, then start up FEBuilder and go into the patches menu. when you search "Weapon Staves" in the patches menu our patch should up now! install the patch and then go to the editor menu.
<img width="626" height="236" alt="{A6372CCD-EB5A-4E4D-9017-1A5FCC8D3C6B}" src="https://github.com/user-attachments/assets/b4d17062-e413-4529-a2aa-b0cd29da7b84" />
<img width="681" height="631" alt="{BDF7F298-5FA7-46AD-9237-5F5F2524D4FF}" src="https://github.com/user-attachments/assets/70254baf-4f3a-4941-b9bd-2f30960f9ccf" />

3. pretty simple from here, but click data expansion and define the weapons you want to act as staves along with their specific configurable settings and then click write to apply the changes to your project's ROM! and voila you're done, now that weapon will act as a stave!
<img width="500" height="259" alt="{DC0033B1-D0B2-4056-BD90-54B5D3BC1728}" src="https://github.com/user-attachments/assets/970ca7ef-8e52-4527-8ca5-7629724cffb7" /> 
<img width="500" height="355" alt="{DED7708D-8C6B-4085-B48E-54802F36F113}" src="https://github.com/user-attachments/assets/aaf9afa6-9c8b-4dc4-8854-baeffbf746bd" />

the options for the editor are as follows:

staff effect: the staff will function as whatever you select here ie 01 will act as a heal staff, 07 a restore staff, 09 a berserk staff etc etc. if you have my fates staves patch, or any other special staves configured in FEBuilder setting this option to the corresponding IER table entry number and the weapon stave will act as that. 

base healing: if you're having your weapon act as healing staff you can set a base amount of healing it will do here, anything above that will be determined by the unit's magic stat. leaving this at 00 will only use the unit's magic stat for heal amount.

status duration: if you're having your weapon act as a status staff you can decide how long the duration of the status will be. default is 5 like vanilla but you can set it to last up to 15 turns. 

staff minimum range: self explanatory, decides the minimum range of your weapon stave. this can be higher than the minmum range of the weapon itself.

staff maximum range: self explanatory, decides the maximum range of your weapon stave. this can be higher than the maxium range of the weapon itself and there's also an option to use the vanilla mag/2 setting. 

staff animation: you can select what animation the weapon stave will use at long range ie. choosing the sleep staff will show the sleep staff on map animation. if the unit/unit's class has a long range casting animation like for siege tomes or status staves this setting will use the corresponding battle animation but if they don't it will default to the on map animation.
