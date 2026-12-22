// deprecated-since.slang

// Tests the [DeprecatedSince] and [RemovedSince] attributes.
//
// A declaration marked [DeprecatedSince(version, message)] produces a warning when it
// is used from code compiled with the given Slang language version or later.
// A declaration marked [RemovedSince(version, message)] produces an error when it is
// used from code compiled with the given Slang language version or later, and the
// error takes precedence over any [DeprecatedSince] warning.
//
// The attributes are shown here on a function, a typealias, a struct, an enum, an
// enum value and an extension.
//
// The legacy and 2025 runs compile the same code (USES_2025): at legacy no
// diagnostics are expected, at 2025 the deprecated uses warn. The 2026 run
// compiles its own copy (USES_2026) where the [RemovedSince] error fires.

//DIAGNOSTIC_TEST:SIMPLE(diag=LEGACY): -std legacy -DUSES_2025
//DIAGNOSTIC_TEST:SIMPLE(diag=V2025): -std 2025 -DUSES_2025
//DIAGNOSTIC_TEST:SIMPLE(diag=V2026): -std 2026 -DUSES_2026

[DeprecatedSince(2025, "please use newFoo().")]
void oldFoo() {}

[DeprecatedSince(2025, "this will be removed in Slang 2026. Please switch to newFoo().")]
[RemovedSince(2026, "use newFoo(), instead.")]
void oldBar() {}

void newFoo() {}

[DeprecatedSince(2025, "use NewStruct")]
struct OldStruct { int a; }
struct NewStruct { int a; }

[DeprecatedSince(2025, "use NewAlias")]
[RemovedSince(2026, "OldAlias is no longer available.")]
typealias OldAlias = float;
typealias NewAlias = float;

[DeprecatedSince(2025, "use NewEnum")]
enum OldEnum { X = 0 }

enum NewEnum
{
    [DeprecatedSince(2025, "use NewEnum.Y")]
    X = 0,
    Y = 1,
}

[DeprecatedSince(2025, "this extension is going away")]
extension NewStruct
{
    static int helper() { return 1; }
}

#ifdef USES_2025
int main()
{
    oldFoo();
/*V2025:
    ^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^ oldFoo is deprecated since Slang version 2025. please use newFoo().
*/

    oldBar();
/*V2025:
    ^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^ oldBar is deprecated since Slang version 2025. this will be removed in Slang 2026. Please switch to newFoo().
*/

    OldAlias oa;
/*V2025:
    ^^^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^^^ OldAlias is deprecated since Slang version 2025. use NewAlias
*/

    OldStruct os;
/*V2025:
    ^^^^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^^^^ OldStruct is deprecated since Slang version 2025. use NewStruct
*/

    OldEnum oe;
/*V2025:
    ^^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^^ OldEnum is deprecated since Slang version 2025. use NewEnum
*/

    NewEnum ne = NewEnum.X;
/*V2025:
                         ^ use of a declaration deprecated in this language version
                         ^ X is deprecated since Slang version 2025. use NewEnum.Y
*/

    NewStruct.helper();
/*V2025:
              ^^^^^^ use of a declaration deprecated in this language version
              ^^^^^^ helper is deprecated since Slang version 2025. this extension is going away
*/

    return 0;
}
#endif

#ifdef USES_2026
int main()
{
    oldFoo();
/*V2026:
    ^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^ oldFoo is deprecated since Slang version 2025. please use newFoo().
*/

    oldBar();
/*V2026:
    ^^^^^^ use of a declaration removed in this language version
    ^^^^^^ oldBar has been removed since Slang version 2026. use newFoo(), instead.
*/

    OldAlias oa;
/*V2026:
    ^^^^^^^^ use of a declaration removed in this language version
    ^^^^^^^^ OldAlias has been removed since Slang version 2026. OldAlias is no longer available.
*/

    OldStruct os;
/*V2026:
    ^^^^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^^^^ OldStruct is deprecated since Slang version 2025. use NewStruct
*/

    OldEnum oe;
/*V2026:
    ^^^^^^^ use of a declaration deprecated in this language version
    ^^^^^^^ OldEnum is deprecated since Slang version 2025. use NewEnum
*/

    NewEnum ne = NewEnum.X;
/*V2026:
                         ^ use of a declaration deprecated in this language version
                         ^ X is deprecated since Slang version 2025. use NewEnum.Y
*/

    NewStruct.helper();
/*V2026:
              ^^^^^^ use of a declaration deprecated in this language version
              ^^^^^^ helper is deprecated since Slang version 2025. this extension is going away
*/

    return 0;
}
#endif
