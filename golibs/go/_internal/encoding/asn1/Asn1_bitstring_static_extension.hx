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
@:keep @:allow(go._internal.encoding.asn1.Asn1.BitString_asInterface) class BitString_static_extension {
    @:keep
    @:tdfield
    static public function rightAlign( _b:go._internal.encoding.asn1.Asn1_bitstring.BitString):go.Slice<go.GoUInt8> {
        @:recv var _b:go._internal.encoding.asn1.Asn1_bitstring.BitString = _b?.__copy__();
        var _shift = (((8 : go.GoInt) - ((_b.bitLength % (8 : go.GoInt) : go.GoInt)) : go.GoInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L180"
        if (((_shift == (8u32 : go.GoUInt)) || (_b.bytes.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L181"
            return _b.bytes;
        };
        var _a = (new go.Slice<go.GoUInt8>((_b.bytes.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _a[(0 : go.GoInt)] = (_b.bytes[(0 : go.GoInt)] >> _shift : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L186"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (_b.bytes.length) : Bool)) {
                _a[(_i : go.GoInt)] = (_b.bytes[(_i - (1 : go.GoInt) : go.GoInt)] << (((8u32 : go.GoUInt) - _shift : go.GoUInt)) : go.GoUInt8);
_a[(_i : go.GoInt)] = (_a[(_i : go.GoInt)] | ((_b.bytes[(_i : go.GoInt)] >> _shift : go.GoUInt8)) : go.GoUInt8);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L191"
        return _a;
    }
    @:keep
    @:tdfield
    static public function at( _b:go._internal.encoding.asn1.Asn1_bitstring.BitString, _i:go.GoInt):go.GoInt {
        @:recv var _b:go._internal.encoding.asn1.Asn1_bitstring.BitString = _b?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L168"
        if (((_i < (0 : go.GoInt) : Bool) || (_i >= _b.bitLength : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L169"
            return (0 : go.GoInt);
        };
        var _x = (_i / (8 : go.GoInt) : go.GoInt);
        var _y = ((7u32 : go.GoUInt) - ((_i % (8 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L173"
        return (((_b.bytes[(_x : go.GoInt)] >> _y : go.GoUInt8) : go.GoInt) & (1 : go.GoInt) : go.GoInt);
    }
}
