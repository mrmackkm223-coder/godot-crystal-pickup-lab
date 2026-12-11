# S-01 service switch for Blender and Godot

Try a one-second mechanical animation in your game. The free S-01 switch has an editable Blender source file, an animated GLB and a Godot 4.5.1 project. Press the lever, reverse it midway or orbit around the mechanism.

**[Download the free switch and Godot lab](https://github.com/mrmackkm223-coder/godot-crystal-pickup-lab/raw/refs/heads/main/examples/service-switch/AEGIS-Service-Switch-Starter.zip)** · [Watch the lever move](switch-motion.webp)

![Two Blender renders of the S-01 service switch. The orange hinged handle starts raised and ends lowered.](switch-poses.jpg)

## Try it

1. Unzip the download and open `godot/project.godot` in Godot **4.5.1**. Let it import the GLB and press **F5**.
2. Choose **Engage switch**. The handle holds its final pose. Click **Release switch** to return, or change direction midway. Drag or use the arrow keys to inspect the hinge.
3. To change the model or animation, open `source/AEGIS_S01_Service_Switch.blend` in Blender **5.3**. Select `Lever_Pivot` and edit its **Engage** action across frames 0–24.

## Try the AEGIS Salvage pack

The same lab runs the four animated props in the **[AEGIS Salvage Prop Pack](https://forgeworldgaming.itch.io/aegis-salvage-prop-pack#purchase)**. If you own it, copy the four GLBs from `aegis-salvage-props.zip` into `godot/owned/`, allow Godot to import them and press **F5**. Each installed prop appears in the model menu.

| Prop | Motion tested in Godot 4.5.1 | Clip length |
| --- | --- | --- |
| A-07 chest | Lift and lower the lid | 2.13 s |
| L-04 locker | Slide the bolt and swing the door | 3.75 s |
| D-17 charging dock | Lift and return the power cell | 3.58 s |
| R-12 supply crate | Open and close the twin lids | 3.38 s |

The ZIP includes the S-01 sample, the lab, instructions and license. You can use the sample in personal and commercial projects with optional credit. The separately sold props keep their original license.

ForgeWorld Gaming modeled and animated the switch in Blender using AI-assisted scripts. Both previews show the actual model.
