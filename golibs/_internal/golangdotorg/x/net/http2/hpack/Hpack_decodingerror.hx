package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:structInit @:using(_internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror_static_extension.DecodingError_static_extension) @:using(_internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror_static_extension.DecodingError_static_extension) class DecodingError {
    public var err : go.Error = (null : go.Error);
    public function new(?err:go.Error) {
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new DecodingError(err);
    }
}
