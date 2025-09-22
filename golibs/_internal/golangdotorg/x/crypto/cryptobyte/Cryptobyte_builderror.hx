package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
@:structInit @:using(_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderror_static_extension.BuildError_static_extension) @:using(_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderror_static_extension.BuildError_static_extension) class BuildError {
    public var err : go.Error = (null : go.Error);
    public function new(?err:go.Error) {
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new BuildError(err);
    }
}
