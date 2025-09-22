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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_multiEncoder_asInterface) class T_multiEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _m:go._internal.encoding.asn1.Asn1_t_multiencoder.T_multiEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _m:go._internal.encoding.asn1.Asn1_t_multiencoder.T_multiEncoder = _m;
        var _off:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L77"
        if (_m != null) for (__0 => _e in _m) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L78"
            _e.encode((_dst.__slice__(_off) : go.Slice<go.GoUInt8>));
            _off = (_off + (_e.len()) : go.GoInt);
        };
    }
    @:keep
    @:tdfield
    static public function len( _m:go._internal.encoding.asn1.Asn1_t_multiencoder.T_multiEncoder):go.GoInt {
        @:recv var _m:go._internal.encoding.asn1.Asn1_t_multiencoder.T_multiEncoder = _m;
        var _size:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L69"
        if (_m != null) for (__0 => _e in _m) {
            _size = (_size + (_e.len()) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L72"
        return _size;
    }
}
