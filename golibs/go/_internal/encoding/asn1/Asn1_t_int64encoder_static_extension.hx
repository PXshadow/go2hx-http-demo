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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_int64Encoder_asInterface) class T_int64Encoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _i:go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _i:go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder = _i;
        var _n = (_i.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L163"
        {
            var _j = (0 : go.GoInt);
            while ((_j < _n : Bool)) {
                _dst[(_j : go.GoInt)] = ((_i >> (((((_n - (1 : go.GoInt) : go.GoInt) - _j : go.GoInt)) * (8 : go.GoInt) : go.GoInt) : go.GoUInt) : go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder) : go.GoUInt8);
                _j++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function len( _i:go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder):go.GoInt {
        @:recv var _i:go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder = _i;
        var _n = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L147"
        while ((_i > (127i64 : go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L148"
            _n++;
            _i = (_i >> ((8i64 : go.GoUInt64)) : go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L152"
        while ((_i < (-128i64 : go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L153"
            _n++;
            _i = (_i >> ((8i64 : go.GoUInt64)) : go._internal.encoding.asn1.Asn1_t_int64encoder.T_int64Encoder);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L157"
        return _n;
    }
}
