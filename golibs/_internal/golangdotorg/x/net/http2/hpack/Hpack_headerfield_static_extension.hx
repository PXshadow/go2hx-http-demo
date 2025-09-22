package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(_internal.golangdotorg.x.net.http2.hpack.Hpack.HeaderField_asInterface) class HeaderField_static_extension {
    @:keep
    @:tdfield
    static public function size( _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):go.GoUInt32 {
        @:recv var _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField = _hf?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L74"
        return ((((_hf.name.length) + (_hf.value.length) : go.GoInt) + (32 : go.GoInt) : go.GoInt) : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function string( _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):go.GoString {
        @:recv var _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField = _hf?.__copy__();
        var _suffix:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L54"
        if (_hf.sensitive) {
            _suffix = (" (sensitive)" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L57"
        return go._internal.fmt.Fmt_sprintf.sprintf(("header field %q = %q%s" : go.GoString), new go.AnyInterface(_hf.name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_hf.value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_suffix, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function isPseudo( _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):Bool {
        @:recv var _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField = _hf?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L49"
        return ((_hf.name.length != (0 : go.GoInt)) && (_hf.name[(0 : go.GoInt)] == (58 : go.GoUInt8)) : Bool);
    }
}
