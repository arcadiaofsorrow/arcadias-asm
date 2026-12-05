this patch supports 9 tonics in total (strength, magic, skill, speed, luck, defense, resistance, max HP (+5 instead of +2) and rainbow which is +2 to all stats listed above besides max HP and does not stack) that are usable both on map and in preparations. you can configure which entries in the item list act as tonics as well as the IER table entry number and on use pop up text ID in the included installer.event.

1. the tonic functionality piggybacks off of skill system’s stat getter/debuff table infrastructure and utilizes the strength/magic split included with it so having the most up to date version of skill system for FEBuilder already installed on your project’s ROM is mandatory to make use of it.
2. i recently reformatted this to respect the Expanded Modular Save patch that comes bundled with FEBuilder skill systems so if you’ve modified anything involving EMS make a back up before installing and thoroughly check that tonics work and don’t interfere with anything else before making further changes. If you don’t know what EMS is you’re probably fine.

# configuration and installation
1. Make individual entries in FEBuilder's item list for every tonic and in all of their "When Used" and IER Byte sections to the IER table entry you'll define in the next step.
2. in installer.event in your notepad application and replace the "??" with the item ID's that you already set each type of tonic to in the first step.
3. next replace the "??" with the IER table entry you want to use for your arms scroll functionality (IERevamp_Table in FEBuilder patches, free entries start at 39, make sure to write the entry number you use for this down so you don't overwrite it with anything else later on
4. replace the ???? with the text editor entry ID you want to show up when a tonic is used in preps eg. Temp Stat Increase!
5. Navigate to the "Insert EA" button on the Advanced Editors menu of FEBuilder and select the file "InstallTonicSystem.event" from your file explorer in the resulting pop up screen and then click the big Load Script button to install the entire patch to your ROM.

Once you've done that you're all done! The item ID's you defined in the installer.event should now function as modern FE style tonics:D
<img width="500" height="332" alt="tonic1" src="https://github.com/user-attachments/assets/aa634a6d-a2fd-4e0b-b847-c6cb970c50ae" /> <img width="500" height="335" alt="c22889b8f170e382c63f1d7bc6da9c5d5d9cdb15" src="https://github.com/user-attachments/assets/9166615b-89a7-431e-80fa-ae30b387c08c" />
