package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_bytestringreplacer_static_extension.T_byteStringReplacer_static_extension) @:using(go._internal.strings.Strings_t_bytestringreplacer_static_extension.T_byteStringReplacer_static_extension) class T_byteStringReplacer {
    public var _replacements : go.GoArray<go.Slice<go.GoUInt8>> = new go.GoArray<go.Slice<go.GoUInt8>>(256, 256);
    public var _toReplace : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public function new(?_replacements:go.GoArray<go.Slice<go.GoUInt8>>, ?_toReplace:go.Slice<go.GoString>) {
        if (_replacements != null) this._replacements = _replacements;
        if (_toReplace != null) this._toReplace = _toReplace;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_replacements", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, 256) }, optional : false }, { name : "_toReplace", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_byteStringReplacer(_replacements, _toReplace);
    }
}
