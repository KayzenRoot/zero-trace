# ZERO TRACE | NEX Engine pilot

Open `nex/project.godot` in the installed NEX Engine SDK editor. The first-person apartment starts with the recovery computer interaction focused. Use Tab/Enter or the mouse to open it, and Esc or the Close button to return. The language button switches English and Brazilian Portuguese.

Run the smoke with the NEX editor binary from the repository root:

~~~powershell
& $NexEditor --headless --path nex --script res://tests/verify_pilot.gd --quit-after 300
~~~

For Windows export, use the Windows Desktop preset with the matching official 4.7.2 export templates, or set the matching custom template in a local copy of the preset. Keep builds outside source control. See the [migration plan](../docs/work-orders/ZT-NEX-WO-001.md).
