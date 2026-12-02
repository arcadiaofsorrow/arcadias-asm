Prerequisites:

* Tonic System piggybacks off of Skill System's stat getter/debuff table infrastructure so having the most up to date version of Skill System for FEBuilder already installed on your project's ROM is mandatory to make use of it.
* This patch overwrites Item Effect Revamp Table (IER) entry "3C" with it's own usability, targeting and effect routines so if you already have a custom entry existing in the IER table for 3C you must reconfigure whatever was already there to a different IER table entry if you want to use Tonic System. If you don't know what the IER table even is then disregard this, it doesn't effect your ROM.
* This is the first of my own ASM/C I've ever released to be used by the broader community so use at your own risk. always make a back up of your project before installing and test to make sure all 9 tonics work both on map and in preparations before making any further changes.



Installation:

1. Make individual entries in FEBuilder's item list for every tonic and in all of their "When Used" and IER Byte sections type in "3C." This is the function that our patch overwrites to determine the tonic's usability restrictions and without it your tonics won't be consumable at all.
2. Next open "TonicConfig.event" in your Notepad application and replace the "??" with the item ID's that you already set each type of tonic to in the first step and then make sure to save your changes.
3. Navigate to the "Insert EA" button on the Advanced Editors menu of FEBuilder and select the file "InstallTonicSystem.event" from your file explorer in the resulting pop up screen and then click the big Load Script button to install the entire patch to your ROM. Once you've done that you're all done! The item ID's you defined in the config file should now function as modern FE style tonics:D



If you use Tonic System in any project please credit me, arcadiaofsorrow!

