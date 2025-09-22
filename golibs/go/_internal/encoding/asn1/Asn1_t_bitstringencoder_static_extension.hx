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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_bitStringEncoder_asInterface) class T_bitStringEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _b:go._internal.encoding.asn1.Asn1_t_bitstringencoder.T_bitStringEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _b:go._internal.encoding.asn1.Asn1_t_bitstringencoder.T_bitStringEncoder = _b?.__copy__();
        _dst[(0 : go.GoInt)] = (((((8 : go.GoInt) - (_b.bitLength % (8 : go.GoInt) : go.GoInt) : go.GoInt)) % (8 : go.GoInt) : go.GoInt) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L283"
        if ((_dst.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_b.bytes) != ((_b.bytes.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L284"
            throw new go.AnyInterface(("internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
    @:keep
    @:tdfield
    static public function len( _b:go._internal.encoding.asn1.Asn1_t_bitstringencoder.T_bitStringEncoder):go.GoInt {
        @:recv var _b:go._internal.encoding.asn1.Asn1_t_bitstringencoder.T_bitStringEncoder = _b?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L278"
        return ((_b.bytes.length) + (1 : go.GoInt) : go.GoInt);
    }
}
