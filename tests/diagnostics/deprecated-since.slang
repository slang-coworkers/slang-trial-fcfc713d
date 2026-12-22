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

//DIAGNOSTIC_TEST:SIMPLE(diag=LEGACY): -std legacy
//DIAGNOSTIC_TEST:SIMPLE(diag=V2025): -std 2025
//DIAGNOSTIC_TEST:SIMPLE(diag=V2026): -std 2026

[DeprecatedSince(2025, "please use newFoo().")]
void oldFoo() {}

[DeprecatedSince(2025, "this will be removed in Slang 2026. Please switch to newFoo().")]
[RemovedSince(2026, "use newFoo(), instead.")]
void oldBar() {}

void newFoo() {}

[DeprecatedSince(2025, "use NewAlias")]
typealias OldAlias = float;
typealias NewAlias = float;

[DeprecatedSince(2025, "use NewStruct")]
struct OldStruct { int a; }
struct NewStruct { int a; }

[DeprecatedSince(2025, "use NewEnum")]
enum OldEnum { X = 0 }

enum NewEnum
{
    [DeprecatedSince(2025, "use NewEnum.Y")]
    X = 0,
    Y = 1,
}

[DeprecatedSince(2025, "this extension is going away")]
extension OldStruct
{
    int helper() { return 1; }
}

int main()
{
    oldFoo();
//V2025: ^^^^^^ warning
//V2025: ^^^^^^ use of a declaration deprecated in this language version
//V2025: ^^^^^^ oldFoo is deprecated since Slang version 2025. please use newFoo().
//V2026: ^^^^^^ warning
//V2026: ^^^^^^ use of a declaration deprecated in this language version
//V2026: ^^^^^^ oldFoo is deprecated since Slang version 2025. please use newFoo().

    oldBar();
//V2025: ^^^^^^ warning
//V2025: ^^^^^^ use of a declaration deprecated in this language version
//V2025: ^^^^^^ oldBar is deprecated since Slang version 2025. this will be removed in Slang 2026. Please switch to newFoo().
//V2026: ^^^^^^ error
//V2026: ^^^^^^ use of a declaration removed in this language version
//V2026: ^^^^^^ oldBar has been removed since Slang version 2026. use newFoo(), instead.

    OldAlias oa;
//V2025: ^^^^^^^^ warning
//V2025: ^^^^^^^^ use of a declaration deprecated in this language version
//V2025: ^^^^^^^^ OldAlias is deprecated since Slang version 2025. use NewAlias
//V2026: ^^^^^^^^ warning
//V2026: ^^^^^^^^ use of a declaration deprecated in this language version
//V2026: ^^^^^^^^ OldAlias is deprecated since Slang version 2025. use NewAlias

    OldStruct os;
//V2025: ^^^^^^^^^ warning
//V2025: ^^^^^^^^^ use of a declaration deprecated in this language version
//V2025: ^^^^^^^^^ OldStruct is deprecated since Slang version 2025. use NewStruct
//V2026: ^^^^^^^^^ warning
//V2026: ^^^^^^^^^ use of a declaration deprecated in this language version
//V2026: ^^^^^^^^^ OldStruct is deprecated since Slang version 2025. use NewStruct

    OldEnum oe = OldEnum.X;
//V2025: ^^^^^^^ warning
//V2025: ^^^^^^^ use of a declaration deprecated in this language version
//V2025: ^^^^^^^ OldEnum is deprecated since Slang version 2025. use NewEnum
//V2026: ^^^^^^^ warning
//V2026: ^^^^^^^ use of a declaration deprecated in this language version
//V2026: ^^^^^^^ OldEnum is deprecated since Slang version 2025. use NewEnum

    NewEnum ne = NewEnum.X;
//V2025:           ^ warning
//V2025:           ^ use of a declaration deprecated in this language version
//V2025:           ^ X is deprecated since Slang version 2025. use NewEnum.Y
//V2026:           ^ warning
//V2026:           ^ use of a declaration deprecated in this language version
//V2026:           ^ X is deprecated since Slang version 2025. use NewEnum.Y

    return 0;
}
