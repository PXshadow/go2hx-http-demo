package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
@:structInit @:using(go._internal.encoding.asn1.Asn1_structuralerror_static_extension.StructuralError_static_extension) @:using(go._internal.encoding.asn1.Asn1_structuralerror_static_extension.StructuralError_static_extension) class StructuralError {
    public var msg : go.GoString = "";
    public function new(?msg:go.GoString) {
        if (msg != null) this.msg = msg;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "msg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new StructuralError(msg);
    }
}
