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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_oidEncoder_asInterface) class T_oidEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _oid:go._internal.encoding.asn1.Asn1_t_oidencoder.T_oidEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _oid:go._internal.encoding.asn1.Asn1_t_oidencoder.T_oidEncoder = _oid;
        _dst = go._internal.encoding.asn1.Asn1__appendbase128int._appendBase128Int((_dst.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (((_oid[(0 : go.GoInt)] * (40 : go.GoInt) : go.GoInt) + _oid[(1 : go.GoInt)] : go.GoInt) : go.GoInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L300"
        {
            var _i = (2 : go.GoInt);
            while ((_i < (_oid.length) : Bool)) {
                _dst = go._internal.encoding.asn1.Asn1__appendbase128int._appendBase128Int(_dst, (_oid[(_i : go.GoInt)] : go.GoInt64));
                _i++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function len( _oid:go._internal.encoding.asn1.Asn1_t_oidencoder.T_oidEncoder):go.GoInt {
        @:recv var _oid:go._internal.encoding.asn1.Asn1_t_oidencoder.T_oidEncoder = _oid;
        var _l = (go._internal.encoding.asn1.Asn1__base128intlength._base128IntLength((((_oid[(0 : go.GoInt)] * (40 : go.GoInt) : go.GoInt) + _oid[(1 : go.GoInt)] : go.GoInt) : go.GoInt64)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L292"
        {
            var _i = (2 : go.GoInt);
            while ((_i < (_oid.length) : Bool)) {
                _l = (_l + (go._internal.encoding.asn1.Asn1__base128intlength._base128IntLength((_oid[(_i : go.GoInt)] : go.GoInt64))) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L295"
        return _l;
    }
}
