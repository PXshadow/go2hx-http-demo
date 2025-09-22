package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_builder_static_extension.Builder_static_extension) @:using(go._internal.strings.Strings_builder_static_extension.Builder_static_extension) class Builder {
    public var _addr : go.Ref<go._internal.strings.Strings_builder.Builder> = (null : go.Ref<go._internal.strings.Strings_builder.Builder>);
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_addr:go.Ref<go._internal.strings.Strings_builder.Builder>, ?_buf:go.Slice<go.GoUInt8>) {
        if (_addr != null) this._addr = _addr;
        if (_buf != null) this._buf = _buf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_addr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder }) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Builder(_addr, _buf);
    }
}
