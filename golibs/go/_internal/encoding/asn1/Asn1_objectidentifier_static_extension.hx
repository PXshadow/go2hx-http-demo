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
@:keep @:allow(go._internal.encoding.asn1.Asn1.ObjectIdentifier_asInterface) class ObjectIdentifier_static_extension {
    @:keep
    @:tdfield
    static public function string( _oi:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):go.GoString {
        @:recv var _oi:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = _oi;
        var _s:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L241"
        _s.grow((32 : go.GoInt));
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (19 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L244"
        if (_oi != null) for (_i => _v in _oi) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L245"
            if ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L246"
                _s.writeByte((46 : go.GoUInt8));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L248"
            _s.write(go._internal.strconv.Strconv_appendint.appendInt(_buf, (_v : go.GoInt64), (10 : go.GoInt)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L251"
        return (_s.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function equal( _oi:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, _other:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):Bool {
        @:recv var _oi:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = _oi;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L227"
        if ((_oi.length) != ((_other.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L228"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L230"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_oi.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L231"
                if (_oi[(_i : go.GoInt)] != (_other[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L232"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L236"
        return true;
    }
}
