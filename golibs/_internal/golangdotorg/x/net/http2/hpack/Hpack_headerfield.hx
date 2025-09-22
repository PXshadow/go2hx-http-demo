package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:structInit @:using(_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield_static_extension.HeaderField_static_extension) @:using(_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield_static_extension.HeaderField_static_extension) class HeaderField {
    public var name : go.GoString = "";
    public var value : go.GoString = "";
    public var sensitive : Bool = false;
    public function new(?name:go.GoString, ?value:go.GoString, ?sensitive:Bool) {
        if (name != null) this.name = name;
        if (value != null) this.value = value;
        if (sensitive != null) this.sensitive = sensitive;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "sensitive", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new HeaderField(name, value, sensitive);
    }
}
