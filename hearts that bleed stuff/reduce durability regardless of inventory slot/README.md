i made this for the cosmetic items we use to show that a boss enemy has multiple health bars like revival stones in my hack and thought it would be incredibly useful for the community. this is a patch that adds a FEBuilder event editor command that allows the reduction of durability on an specified weapon or item in a unit's inventory regardless of what inventory slot it occupies. if the amount of durability reduced by this command results in the item's durability being 0 it will automatically be removed from the unit's inventory. this patch bundles 6 versions of the command in total that being: character ID, active/visiting unit, unit at map coords XY, charater ID in slot 1, character ID in slot 2 and unit at map coords in slot B. the last 3 are categorized as low commands and therefore will only appear when checking show low commands in the upper right of the event editor command menu.

## configuration and installation

since this patch directly adds a command to FEBuilder's event editor it's configured to be installed through FEBuilder's patches menu and not with an installer.event like many of my other patches.

1. in the folder you installed FEBuilder to on your PC there should be a folder called config, the inside of it should look like this. click on the folder title patch2 and then within that folder click on the folder titled FE8U. this is the folder that stores all your FEBuilder patches, even if you don't have them installed on your project's ROM. copy this path from your file explorer. should look something like C:\FOLDER YOU INSTALLED FEBUILDER TO\config\patch2\FE8U.
<img width="634" height="264" alt="748371979-e9c1f81a-2122-40e3-8362-76e201fd24cc" src="https://github.com/user-attachments/assets/7bee65d0-0938-480b-accd-677636d9ee74" />
<img width="626" height="236" alt="748374184-b4d17062-e413-4529-a2aa-b0cd29da7b84" src="https://github.com/user-attachments/assets/9c1407d9-0aa3-4275-9d91-0bc04be010c2" />

2. unzip the folder you downloaded off the GitHub into its own folder in ...config\patch2\FE8U path on your PC, then start up FEBuilder and go into the patches menu. when you search "reduce durability regardless of inventory slot" in the patches menu our patch should up now! install the patch and then go to the editor menu.
<img width="724" height="626" alt="{453C8B69-3854-45FA-9119-26F55884A60E}" src="https://github.com/user-attachments/assets/a8572cb4-d8b8-4a9a-b70e-268b16e315b7" />

3. now when you search "reduce durability regardless of inventory slot" in the event editor command menu it will come up!
<img width="782" height="25" alt="{7A473535-F17A-42A7-B01B-0BEC72EB71FC}" src="https://github.com/user-attachments/assets/64eb7dee-bd54-4d60-ac21-d6ca02a5b5a7" />

