since i was already updating the 3DS version i decided to go ahead and take the suggestion of juan.je7 in the discord and make a version that works like arms scrolls did prior to the 3DS ie. they only progress the weapon rank of the equipped weapon. this one has the same ability to define in the installer if you’re using the S rank in multiple weapon types patch and will adjust the usability accordingly.

# configuration and installation

1. open up installer.event in your notepad app and then replace the ?? in the screen shot below with the item ID from the item list for your arms scroll.

2. go to the FEBuilder patches menu and search "IER" and navigate to the entry titled "IERevamp_Table" which should look like the screenshot below. scroll down until you find the empty section that starts at entry # 39. 39 is the first free entry so if you haven't used IER for anything else it will the one you use. do the same thing that you did for the item ID in the installer.event but with this free IER entry.

3. make a entry in the text editor that will appear in the pop up when the arms scroll is used, mine is 1587 and says "Weapon Rank Increased!" do the same thing you did with the item ID and IER entry in the installer.event.

4. if you are using the patch that allows S rank in multiple weapon types change the 0 here to 1, if you're not then leave it as is.

5. if you don't want trainees to use the arms scroll to exceed C rank in their weapon type change the 1 to a 0, if you do want to cap them at C rank until they promote change to 0. additionally, if you are using the patch that allows the addition of new trainee classes define the class IDS in the table labeled "ArmsScrollTraineeClassList:"

6. configuration is now done so save your changes in installer.event and navigate to the advanced editor menu in FEBuilder. click the insert EA button near the bottom left. select installer.event from your file explorer in the select file section and then click the big "Load Script" button and wait for the confirmation that the patch was installed.

7. final thing you have to do to make sure your arms scrolls work correctly is to go their entry in the item list and change the "When Used" and "IER Byte" boxes to the IER entry you defined in installer.event. mine was 39 so that's what i put there.

that's it! if you followed the instructions correctly the item you defined in the installer.event should now be usable as a 3DS style arms scroll:D

<img width="500" height="333" alt="classiconmap" src="https://github.com/user-attachments/assets/38a287b8-be77-48ab-a7b3-49978e5bd71d" /> <img width="500" height="330" alt="classicprep" src="https://github.com/user-attachments/assets/fbb217a1-0341-4867-b79f-274801b9b6a3" />
