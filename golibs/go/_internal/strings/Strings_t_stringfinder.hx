package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_stringfinder_static_extension.T_stringFinder_static_extension) @:using(go._internal.strings.Strings_t_stringfinder_static_extension.T_stringFinder_static_extension) class T_stringFinder {
    public var _pattern : go.GoString = "";
    public var _badCharSkip : go.GoArray<go.GoInt> = new go.GoArray<go.GoInt>(256, 256).__setNumber32__();
    public var _goodSuffixSkip : go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
    public function new(?_pattern:go.GoString, ?_badCharSkip:go.GoArray<go.GoInt>, ?_goodSuffixSkip:go.Slice<go.GoInt>) {
        if (_pattern != null) this._pattern = _pattern;
        if (_badCharSkip != null) this._badCharSkip = _badCharSkip;
        if (_goodSuffixSkip != null) this._goodSuffixSkip = _goodSuffixSkip;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_pattern", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_badCharSkip", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, 256) }, optional : false }, { name : "_goodSuffixSkip", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_stringFinder(_pattern, _badCharSkip, _goodSuffixSkip);
    }
}
