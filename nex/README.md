# ZERO TRACE | NEX Engine pilot

Open `nex/project.godot` with the official Godot **4.7.2 .NET** editor and .NET SDK **10.0.401**. The standard editor bundled with NEX SDK 0.1.0 shares the same engine revision and remains suitable for the earlier GDScript-only snapshot. The current project uses a C# node and requires the .NET edition.

The first-person apartment starts with the recovery computer interaction focused. Use Tab/Enter or the mouse to open it, and Esc or the Close button to return. Switch languages outside the computer. Open Mail or Academy for the clue, select the recovery manifest in Files, and reopen the player to see the saved result. The new save uses `user://recovery-progress-v1.json` in the NEX pilot data directory.

~~~powershell
Set-Location nex
dotnet restore ZeroTrace.Nex.csproj --locked-mode
dotnet build ZeroTrace.Nex.csproj --no-restore
dotnet run --project tests/dotnet/ZeroTrace.Nex.Smoke.csproj
& $GodotDotNetEditor --headless --path . --script res://tests/verify_pilot.gd --quit-after 300
~~~

For Windows release export, use the Windows Desktop preset and the official **.NET** export templates for 4.7.2. Release export uses a separate locked Windows package graph because it excludes the editor assemblies. Keep the executable and its companion files together outside source control. See the [migration plan](../docs/work-orders/ZT-NEX-WO-001.md).
