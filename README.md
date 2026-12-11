# Crystal Pickup Lab

Learn how a Godot `Area3D` can add a collectible to an inventory once while its model spins and bobs. This is a standalone teaching project for Godot 4.5.1 using the Compatibility renderer.

ForgeWorld Gaming created this example with AI assistance on the code and documentation.

## Video walkthrough

The video shows the optional Crystal Pickups models and icons running natively in Godot. It follows the Area3D trigger and inventory update as the player collects a pickup once. [Watch the Godot 4.5 tutorial on YouTube](https://www.youtube.com/watch?v=F9R1DTclZ40).

## Run the free example

1. Clone this repository or extract the [free demo ZIP from itch.io](https://forgeworldgaming.itch.io/crystal-pickups#demo). In Godot’s Project Manager, import `project.godot` from the project folder.
2. Press **F6** with `lab.tscn` open or **F5** to start the main scene.
3. Use **WASD** or the **arrow keys** to walk through the three marked pedestals. Each matching icon’s count should change from 0 to 1. Walk back to see that the pickups stay collected. Press **R** to reset.

The free files use a box, a cone and a sphere made in Godot, each with its own matching placeholder icon.

## Try the Crystal Pickups pack

If you own [Crystal Pickups](https://forgeworldgaming.itch.io/crystal-pickups), extract its `models` and `icons` folders next to the example’s `project.godot` file. Reopen Godot or focus its editor and let it import the new files. Press **F5** again. The example uses your copy of each GLB and matching PNG. Pairs with a missing file still use their placeholders.

The separate paid pack contains three animated GLBs, matching PNG icons, and a Blender source project. The free companion supplies the runner character, room, pickup trigger, and inventory code demonstrated in the tutorial.

## Reuse the mechanic

1. Open `pickup.tscn`. The root has two children, `Trigger` and `Visual`. Put your `CollisionShape3D` under the stationary `Area3D`, and put the imported model under `Visual`. Loop only the visual’s named clip. The example enables the pack’s four-second `Idle_…` clips in `pickup.gd`.
2. Put the player body on collision layer **1** and in the `player` group. Set the `Area3D` mask to layer **1** and keep **Monitoring** enabled. `pickup.gd` connects `body_entered` when the pickup enters the scene.
3. Read `_on_body_entered` in `pickup.gd`. It checks the player group, sets `_taken` before emitting `collected(item_id)`, then queues the pickup for deletion. `lab.gd` connects `collected` to `inventory.gd` and assigns the matching icon to that item’s slot.

Read [EXAMPLE-LICENSE.txt](EXAMPLE-LICENSE.txt) before remixing the example.

## Animate a mechanism

Try the [S-01 service switch lab](examples/service-switch) to move a hinged prop forward and backward with Godot’s AnimationPlayer. The free download includes an editable Blender model and a separate Godot 4.5.1 project.
