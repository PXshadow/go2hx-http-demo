package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.crypto.x509.pkix.Pkix.Name_asInterface) class Name_static_extension {
    @:keep
    @:tdfield
    static public function string( _n:go._internal.crypto.x509.pkix.Pkix_name.Name):go.GoString {
        @:recv var _n:go._internal.crypto.x509.pkix.Pkix_name.Name = _n?.__copy__();
        var _rdns:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence = (new go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence(0, 0) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L253"
        if (_n.extraNames == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L254"
            if (_n.names != null) for (__0 => _atv in _n.names) {
                var _t = (_atv.type : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L256"
                if (((((_t.length) == ((4 : go.GoInt)) && _t[(0 : go.GoInt)] == ((2 : go.GoInt)) : Bool) && _t[(1 : go.GoInt)] == ((5 : go.GoInt)) : Bool) && (_t[(2 : go.GoInt)] == (4 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L257"
                    {
                        final __value__ = _t[(3 : go.GoInt)];
                        if (__value__ == ((3 : go.GoInt)) || __value__ == ((5 : go.GoInt)) || __value__ == ((6 : go.GoInt)) || __value__ == ((7 : go.GoInt)) || __value__ == ((8 : go.GoInt)) || __value__ == ((9 : go.GoInt)) || __value__ == ((10 : go.GoInt)) || __value__ == ((11 : go.GoInt)) || __value__ == ((17 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L260"
                            continue;
                        };
                    };
                };
                _rdns = (_rdns.__append__((new go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>(1, 1, ...[_atv?.__copy__()].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue)])) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>)) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
            };
        };
        _rdns = (_rdns.__append__(...(_n.toRDNSequence() : Array<go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET>)) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L269"
        return (_rdns.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function toRDNSequence( _n:go._internal.crypto.x509.pkix.Pkix_name.Name):go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence {
        @:recv var _n:go._internal.crypto.x509.pkix.Pkix_name.Name = _n?.__copy__();
        var _ret = (new go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence(0, 0) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        _ret = _n._appendRDNs(_ret, _n.country, go._internal.crypto.x509.pkix.Pkix__oidcountry._oidCountry);
        _ret = _n._appendRDNs(_ret, _n.province, go._internal.crypto.x509.pkix.Pkix__oidprovince._oidProvince);
        _ret = _n._appendRDNs(_ret, _n.locality, go._internal.crypto.x509.pkix.Pkix__oidlocality._oidLocality);
        _ret = _n._appendRDNs(_ret, _n.streetAddress, go._internal.crypto.x509.pkix.Pkix__oidstreetaddress._oidStreetAddress);
        _ret = _n._appendRDNs(_ret, _n.postalCode, go._internal.crypto.x509.pkix.Pkix__oidpostalcode._oidPostalCode);
        _ret = _n._appendRDNs(_ret, _n.organization, go._internal.crypto.x509.pkix.Pkix__oidorganization._oidOrganization);
        _ret = _n._appendRDNs(_ret, _n.organizationalUnit, go._internal.crypto.x509.pkix.Pkix__oidorganizationalunit._oidOrganizationalUnit);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L234"
        if (((_n.commonName.length) > (0 : go.GoInt) : Bool)) {
            _ret = _n._appendRDNs(_ret, (new go.Slice<go.GoString>(1, 1, ...[_n.commonName?.__copy__()]).__setString__() : go.Slice<go.GoString>), go._internal.crypto.x509.pkix.Pkix__oidcommonname._oidCommonName);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L237"
        if (((_n.serialNumber.length) > (0 : go.GoInt) : Bool)) {
            _ret = _n._appendRDNs(_ret, (new go.Slice<go.GoString>(1, 1, ...[_n.serialNumber?.__copy__()]).__setString__() : go.Slice<go.GoString>), go._internal.crypto.x509.pkix.Pkix__oidserialnumber._oidSerialNumber);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L240"
        if (_n.extraNames != null) for (__0 => _atv in _n.extraNames) {
            _ret = (_ret.__append__((new go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>(1, 1, ...[_atv?.__copy__()].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue)])) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>)) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L244"
        return _ret;
    }
    @:keep
    @:tdfield
    static public function _appendRDNs( _n:go._internal.crypto.x509.pkix.Pkix_name.Name, _in:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence, _values:go.Slice<go.GoString>, _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence {
        @:recv var _n:go._internal.crypto.x509.pkix.Pkix_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L201"
        if (((_values.length == (0 : go.GoInt)) || go._internal.crypto.x509.pkix.Pkix__oidinattributetypeandvalue._oidInAttributeTypeAndValue(_oid, _n.extraNames) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L202"
            return _in;
        };
        var _s = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>((_values.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_values.length : go.GoInt).toBasic() > 0 ? (_values.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L206"
        if (_values != null) for (_i => _value in _values) {
            _s[(_i : go.GoInt)].type = _oid;
            _s[(_i : go.GoInt)].value = new go.AnyInterface(_value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L211"
        return (_in.__append__(_s) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
    }
    @:keep
    @:tdfield
    static public function fillFromRDNSequence( _n:go.Ref<go._internal.crypto.x509.pkix.Pkix_name.Name>, _rdns:go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence>):Void {
        @:recv var _n:go.Ref<go._internal.crypto.x509.pkix.Pkix_name.Name> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L145"
        if ((_rdns : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence) != null) for (__0 => _rdn in (_rdns : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L146"
            if ((_rdn.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L147"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L150"
            if (_rdn != null) for (__1 => _atv in _rdn) {
                (@:checkr _n ?? throw "null pointer dereference").names = ((@:checkr _n ?? throw "null pointer dereference").names.__append__(_atv?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_atv.value, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString), _1 : true };
                } catch(__exception__) {
                    { _0 : ("" : go.GoString), _1 : false };
                }, _value = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L153"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L154"
                    continue;
                };
                var _t = (_atv.type : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L158"
                if (((((_t.length) == ((4 : go.GoInt)) && _t[(0 : go.GoInt)] == ((2 : go.GoInt)) : Bool) && _t[(1 : go.GoInt)] == ((5 : go.GoInt)) : Bool) && (_t[(2 : go.GoInt)] == (4 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L159"
                    {
                        final __value__ = _t[(3 : go.GoInt)];
                        if (__value__ == ((3 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").commonName = _value?.__copy__();
                        } else if (__value__ == ((5 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").serialNumber = _value?.__copy__();
                        } else if (__value__ == ((6 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").country = ((@:checkr _n ?? throw "null pointer dereference").country.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        } else if (__value__ == ((7 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").locality = ((@:checkr _n ?? throw "null pointer dereference").locality.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        } else if (__value__ == ((8 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").province = ((@:checkr _n ?? throw "null pointer dereference").province.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        } else if (__value__ == ((9 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").streetAddress = ((@:checkr _n ?? throw "null pointer dereference").streetAddress.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        } else if (__value__ == ((10 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").organization = ((@:checkr _n ?? throw "null pointer dereference").organization.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        } else if (__value__ == ((11 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").organizationalUnit = ((@:checkr _n ?? throw "null pointer dereference").organizationalUnit.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        } else if (__value__ == ((17 : go.GoInt))) {
                            (@:checkr _n ?? throw "null pointer dereference").postalCode = ((@:checkr _n ?? throw "null pointer dereference").postalCode.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
                        };
                    };
                };
            };
        };
    }
}
