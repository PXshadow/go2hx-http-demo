package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(go._internal.strconv.Strconv_numerror_static_extension.NumError_static_extension) @:using(go._internal.strconv.Strconv_numerror_static_extension.NumError_static_extension) class NumError {
    public var func : go.GoString = "";
    public var num : go.GoString = "";
    public var err : go.Error = (null : go.Error);
    public function new(?func:go.GoString, ?num:go.GoString, ?err:go.Error) {
        if (func != null) this.func = func;
        if (num != null) this.num = num;
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "func", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "num", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new NumError(func, num, err);
    }
}
