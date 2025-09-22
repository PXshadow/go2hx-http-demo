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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_setEncoder_asInterface) class T_setEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _s:go._internal.encoding.asn1.Asn1_t_setencoder.T_setEncoder, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _s:go._internal.encoding.asn1.Asn1_t_setencoder.T_setEncoder = _s;
        var _l = (new go.Slice<go.Slice<go.GoUInt8>>((_s.length : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L103"
        if (_s != null) for (_i => _e in _s) {
            _l[(_i : go.GoInt)] = (new go.Slice<go.GoUInt8>((_e.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L105"
            _e.encode(_l[(_i : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L108"
        go._internal.sort.Sort_slice.slice(new go.AnyInterface(_l, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }))), function(_i:go.GoInt, _j:go.GoInt):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L115"
            return (go._internal.bytes.Bytes_compare.compare(_l[(_i : go.GoInt)], _l[(_j : go.GoInt)]) < (0 : go.GoInt) : Bool);
        });
        var _off:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L119"
        if (_l != null) for (__0 => _b in _l) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L120"
            (_dst.__slice__(_off) : go.Slice<go.GoUInt8>).__copyTo__(_b);
            _off = (_off + ((_b.length)) : go.GoInt);
        };
    }
    @:keep
    @:tdfield
    static public function len( _s:go._internal.encoding.asn1.Asn1_t_setencoder.T_setEncoder):go.GoInt {
        @:recv var _s:go._internal.encoding.asn1.Asn1_t_setencoder.T_setEncoder = _s;
        var _size:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L87"
        if (_s != null) for (__0 => _e in _s) {
            _size = (_size + (_e.len()) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L90"
        return _size;
    }
}
