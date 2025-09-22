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
@:structInit @:using(go._internal.encoding.asn1.Asn1_bitstring_static_extension.BitString_static_extension) @:using(go._internal.encoding.asn1.Asn1_bitstring_static_extension.BitString_static_extension) class BitString {
    public var bytes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var bitLength : go.GoInt = 0;
    public function new(?bytes:go.Slice<go.GoUInt8>, ?bitLength:go.GoInt) {
        if (bytes != null) this.bytes = bytes;
        if (bitLength != null) this.bitLength = bitLength;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "bitLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new BitString(bytes, bitLength);
    }
}
