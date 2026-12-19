made this for a dragonvein effect in my hack and wanted to practice making patches for FEBuilder that add event commands so i converted it to be used by the community. this patch adds an command to the event editor that allows the user to create a breakable wall with traprework at a defined a coordinate and also set its HP value. this allows breakable walls to be created mid map through events without it having to be set and reverted in the start event like the old method as well as allowing creating walls with different HP values from the value set in the chapter editor + rebuilding already broken down walls with different HP values than their previous version (that's what i used it for.)

to be clear all this patch does is create a breakable wall trap data at the coordinates, the associated tile changes must still be set in the map editor and executed through the same event.

## configuration and installation

since this patch directly adds a command to FEBuilder's event editor it's configured to be installed through FEBuilder's patches menu and not with an installer.event like many of my other patches.

1. in the folder you installed FEBuilder to on your PC there should be a folder called config, the inside of it should look like this. click on the folder title patch2 and then within that folder click on the folder titled FE8U. this is the folder that stores all your FEBuilder patches, even if you don't have them installed on your project's ROM. copy this path from your file explorer. should look something like C:\FOLDER YOU INSTALLED FEBUILDER TO\config\patch2\FE8U.
<img width="634" height="264" alt="748371979-e9c1f81a-2122-40e3-8362-76e201fd24cc" src="https://github.com/user-attachments/assets/afa7e99a-3cdd-4bf6-ac85-376e0c239201" />
<img width="626" height="236" alt="748374184-b4d17062-e413-4529-a2aa-b0cd29da7b84" src="https://github.com/user-attachments/assets/95679142-2aeb-4f42-8f9e-9d34494ee067" />

2. unzip the folder you downloaded off the GitHub into its own folder in ...config\patch2\FE8U path on your PC, then start up FEBuilder and go into the patches menu. when you search "build breakable wall" in the patches menu our patch should up now! install the patch and then go to the editor menu.
<img width="743" height="631" alt="{3C2098FE-6998-4829-BF69-8B7AB3DE70BB}" src="https://github.com/user-attachments/assets/5bf57184-2cb1-481c-ae32-7ed5f8da262d" />

3. now when you search "build breakable wall" in the event editor command menu it will come up!
<img width="314" height="35" alt="{3D6601BE-A6E7-4ABE-A81D-7F662CD9DC18}" src="https://github.com/user-attachments/assets/6999086e-73c7-4878-a511-60c42cca11a9" />

