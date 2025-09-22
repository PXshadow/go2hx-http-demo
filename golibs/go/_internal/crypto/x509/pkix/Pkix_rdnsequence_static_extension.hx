package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.crypto.x509.pkix.Pkix.RDNSequence_asInterface) class RDNSequence_static_extension {
    @:keep
    @:tdfield
    static public function string( _r:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence):go.GoString {
        @:recv var _r:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence = _r;
        var _s = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L42"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_r.length) : Bool)) {
                var _rdn = (_r[(((_r.length) - (1 : go.GoInt) : go.GoInt) - _i : go.GoInt)] : go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L44"
                if ((_i > (0 : go.GoInt) : Bool)) {
                    _s = (_s + (("," : go.GoString)).__copy__() : go.GoString);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L47"
                if (_rdn != null) for (_j => _tv in _rdn) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L48"
                    if ((_j > (0 : go.GoInt) : Bool)) {
                        _s = (_s + (("+" : go.GoString))?.__copy__() : go.GoString);
                    };
                    var _oidString = ((_tv.type.string() : go.GoString)?.__copy__() : go.GoString);
                    var __tmp__ = (go._internal.crypto.x509.pkix.Pkix__attributetypenames._attributeTypeNames != null && go._internal.crypto.x509.pkix.Pkix__attributetypenames._attributeTypeNames.__exists__(_oidString?.__copy__()) ? { _0 : go._internal.crypto.x509.pkix.Pkix__attributetypenames._attributeTypeNames[_oidString?.__copy__()], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _typeName:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L54"
                    if (!_ok) {
                        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(_tv.value), _derBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L56"
                        if (_err == null) {
                            _s = (_s + (((_oidString + ("=#" : go.GoString)?.__copy__() : go.GoString) + go._internal.encoding.hex.Hex_encodetostring.encodeToString(_derBytes)?.__copy__() : go.GoString))?.__copy__() : go.GoString);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L58"
                            continue;
                        };
                        _typeName = _oidString?.__copy__();
                    };
                    var _valueString = (go._internal.fmt.Fmt_sprint.sprint(_tv.value)?.__copy__() : go.GoString);
                    var _escaped = (new go.Slice<go.GoInt32>((0 : go.GoInt).toBasic(), (_valueString.length)).__setNumber32__() : go.Slice<go.GoInt32>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L67"
                    if (_valueString != null) for (_k => _c in _valueString) {
                        var _escape = (false : Bool);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L70"
                        {
                            final __value__ = _c;
                            if (__value__ == ((44 : go.GoInt32)) || __value__ == ((43 : go.GoInt32)) || __value__ == ((34 : go.GoInt32)) || __value__ == ((92 : go.GoInt32)) || __value__ == ((60 : go.GoInt32)) || __value__ == ((62 : go.GoInt32)) || __value__ == ((59 : go.GoInt32))) {
                                _escape = true;
                            } else if (__value__ == ((32 : go.GoInt32))) {
                                _escape = ((_k == (0 : go.GoInt)) || (_k == ((_valueString.length) - (1 : go.GoInt) : go.GoInt)) : Bool);
                            } else if (__value__ == ((35 : go.GoInt32))) {
                                _escape = _k == ((0 : go.GoInt));
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L81"
                        if (_escape) {
                            _escaped = (_escaped.__append__((92 : go.GoInt32), _c) : go.Slice<go.GoInt32>);
                        } else {
                            _escaped = (_escaped.__append__(_c) : go.Slice<go.GoInt32>);
                        };
                    };
                    _s = (_s + (((_typeName + ("=" : go.GoString)?.__copy__() : go.GoString) + (_escaped : go.GoString)?.__copy__() : go.GoString))?.__copy__() : go.GoString);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L92"
        return _s?.__copy__();
    }
}
