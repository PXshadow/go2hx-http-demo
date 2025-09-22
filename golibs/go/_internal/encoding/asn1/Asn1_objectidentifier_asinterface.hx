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
class ObjectIdentifier_asInterface {
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function equal(_other:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):Bool return @:_0 __self__.value.equal(_other);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.encoding.asn1.Asn1_objectidentifierpointer.ObjectIdentifierPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
