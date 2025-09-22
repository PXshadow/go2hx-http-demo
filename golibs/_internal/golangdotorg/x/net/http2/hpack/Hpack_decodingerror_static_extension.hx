package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(_internal.golangdotorg.x.net.http2.hpack.Hpack.DecodingError_asInterface) class DecodingError_static_extension {
    @:keep
    @:tdfield
    static public function error( _de:_internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError):go.GoString {
        @:recv var _de:_internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError = _de?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L23"
        return go._internal.fmt.Fmt_sprintf.sprintf(("decoding error: %v" : go.GoString), ({
            final __t__ = _de.err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))?.__copy__();
    }
}
