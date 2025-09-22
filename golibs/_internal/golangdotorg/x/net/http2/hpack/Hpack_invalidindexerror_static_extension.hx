package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(_internal.golangdotorg.x.net.http2.hpack.Hpack.InvalidIndexError_asInterface) class InvalidIndexError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:_internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerror.InvalidIndexError):go.GoString {
        @:recv var _e:_internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerror.InvalidIndexError = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L31"
        return go._internal.fmt.Fmt_sprintf.sprintf(("invalid indexed representation index %d" : go.GoString), new go.AnyInterface((_e : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__();
    }
}
