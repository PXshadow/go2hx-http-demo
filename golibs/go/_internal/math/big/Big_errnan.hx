package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
@:structInit @:using(go._internal.math.big.Big_errnan_static_extension.ErrNaN_static_extension) @:using(go._internal.math.big.Big_errnan_static_extension.ErrNaN_static_extension) class ErrNaN {
    public var _msg : go.GoString = "";
    public function new(?_msg:go.GoString) {
        if (_msg != null) this._msg = _msg;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_msg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new ErrNaN(_msg);
    }
}
