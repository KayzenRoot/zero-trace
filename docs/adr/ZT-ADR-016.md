# ZT-ADR-016 | NEX Engine for ZERO TRACE

Status: OWNER DIRECTION, CUTOVER PENDING. Date: 2026-12-02. Issue #37, parent #3.

The owner selected NEX Engine and authorized the migration pilot. The installed NEX SDK 0.1.0 provides the official Godot editor 4.7.2, repackaged under the NEX name, plus the NEX starter. The pilot qualifies that toolchain for the existing desktop design. The camera remains first person, consistent with the integrated Unity prototype. Product branding and asset rights are governed separately from editor availability.

Keep the design sources, 420 briefs, visual requirements, Steam distribution target, safety boundaries and dependency graph. Use GDScript for the small presentation pilot. Retain the existing pure C# domain and qualify NEX-compatible .NET or a reviewed domain port before production logic migration. The pilot carries no dependency on the NEX starter's logos or isometric camera.

The integrated Unity foundation and its approvals remain historical evidence. This decision does not satisfy QA-01 or D01. Adopt a replacement D01 gate only after executable, reproducible tests and CI, playable parity, visual approval and release rights are evidenced. At cutover, reconcile ADR-001/009/010 and #36 on that basis. Keep ADR-013/014/015 records and map their delivered behaviors. Do not count the prototyped Terminal as canonical D03 completion.

Stage 02 candidate: the official Godot 4.7.2 .NET edition uses the same engine revision (ed1daf0bf) as the installed standard NEX editor. The Windows development SDK is .NET 10.0.401. The Godot project references an engine-independent library which compiles the original two C# domain source files. GDScript remains the presentation layer. NEX progress uses a versioned save in its own data directory. The existing Unity adapter and saves retain their original format and location.

Rollback before cutover is to keep the Unity entry point on the audited baseline. After cutover, retain the exact baseline SHA and archived evidence. Restore the approved previous release only when save and service compatibility allow it.
