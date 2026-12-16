there's been a long time bug in FEBuilder skill system's version of trap rework where when drawing a breakable wall's HP value for the UI that shows when a unit attacks one, it would incorrectly populate it as the HP value breakable walls were set to in the prologue. this made it so when a wall had any larger of an HP value than that the map battle display would look very weird like in the gif below. this patch fixes that behavior so the actual HP set in the chapter editor will be used for the map battle UI and therefore eliminates the weird visual error along with it.

<img width="500" height="331" alt="wallincorrect" src="https://github.com/user-attachments/assets/f0600b3f-bc47-40ea-9088-2c26c78dd105" /> <img width="500" height="329" alt="wallcorrect" src="https://github.com/user-attachments/assets/5cc4b931-27ae-40c7-806c-f76da4ab119d" />

left is before fix, right is after
