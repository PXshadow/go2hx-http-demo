package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _buildCertExtensions(_template:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _subjectIsEmpty:Bool, _authorityKeyId:go.Slice<go.GoUInt8>, _subjectKeyId:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } {
        var _ret = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _err = (null : go.Error);
        _ret = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>((10 : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((10 : go.GoInt).toBasic() > 0 ? (10 : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_extension.Extension)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1099"
        if ((((@:checkr _template ?? throw "null pointer dereference").keyUsage != (0 : go._internal.crypto.x509.X509_keyusage.KeyUsage)) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionkeyusage._oidExtensionKeyUsage, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__marshalkeyusage._marshalKeyUsage((@:checkr _template ?? throw "null pointer dereference").keyUsage);
                _ret[(_n : go.GoInt)] = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1102"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1103"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1105"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1108"
        if (((((((@:checkr _template ?? throw "null pointer dereference").extKeyUsage.length) > (0 : go.GoInt) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").unknownExtKeyUsage.length) > (0 : go.GoInt) : Bool) : Bool)) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionextendedkeyusage._oidExtensionExtendedKeyUsage, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__marshalextkeyusage._marshalExtKeyUsage((@:checkr _template ?? throw "null pointer dereference").extKeyUsage, (@:checkr _template ?? throw "null pointer dereference").unknownExtKeyUsage);
                _ret[(_n : go.GoInt)] = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1111"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1112"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1114"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1117"
        if (((@:checkr _template ?? throw "null pointer dereference").basicConstraintsValid && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionbasicconstraints._oidExtensionBasicConstraints, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__marshalbasicconstraints._marshalBasicConstraints((@:checkr _template ?? throw "null pointer dereference").isCA, (@:checkr _template ?? throw "null pointer dereference").maxPathLen, (@:checkr _template ?? throw "null pointer dereference").maxPathLenZero);
                _ret[(_n : go.GoInt)] = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1119"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1120"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1122"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1125"
        if ((((_subjectKeyId.length) > (0 : go.GoInt) : Bool) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionsubjectkeyid._oidExtensionSubjectKeyId, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            _ret[(_n : go.GoInt)].id = go._internal.crypto.x509.X509__oidextensionsubjectkeyid._oidExtensionSubjectKeyId;
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_subjectKeyId, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
                _ret[(_n : go.GoInt)].value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1128"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1129"
                return { _0 : _ret, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1131"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1134"
        if ((((_authorityKeyId.length) > (0 : go.GoInt) : Bool) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionauthoritykeyid._oidExtensionAuthorityKeyId, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            _ret[(_n : go.GoInt)].id = go._internal.crypto.x509.X509__oidextensionauthoritykeyid._oidExtensionAuthorityKeyId;
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface((new go._internal.crypto.x509.X509_t_authkeyid.T_authKeyId(_authorityKeyId) : go._internal.crypto.x509.X509_t_authkeyid.T_authKeyId), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authkeyiddott_authkeyid.__type__godot_internaldotcryptodotx509dotX509_t_authkeyiddotT_authKeyId), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authkeyiddott_authkeyid.__type__godot_internaldotcryptodotx509dotX509_t_authkeyiddotT_authKeyId)));
                _ret[(_n : go.GoInt)].value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1137"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1138"
                return { _0 : _ret, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1140"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1143"
        if (((((((@:checkr _template ?? throw "null pointer dereference").oCSPServer.length) > (0 : go.GoInt) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").issuingCertificateURL.length) > (0 : go.GoInt) : Bool) : Bool)) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionauthorityinfoaccess._oidExtensionAuthorityInfoAccess, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            _ret[(_n : go.GoInt)].id = go._internal.crypto.x509.X509__oidextensionauthorityinfoaccess._oidExtensionAuthorityInfoAccess;
            var _aiaValues:go.Slice<go._internal.crypto.x509.X509_t_authorityinfoaccess.T_authorityInfoAccess> = (null : go.Slice<go._internal.crypto.x509.X509_t_authorityinfoaccess.T_authorityInfoAccess>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1147"
            if ((@:checkr _template ?? throw "null pointer dereference").oCSPServer != null) for (__1 => _name in (@:checkr _template ?? throw "null pointer dereference").oCSPServer) {
                _aiaValues = (_aiaValues.__append__(({ method : go._internal.crypto.x509.X509__oidauthorityinfoaccessocsp._oidAuthorityInfoAccessOcsp, location : ({ tag : (6 : go.GoInt), class_ : (2 : go.GoInt), bytes : (_name : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue) } : go._internal.crypto.x509.X509_t_authorityinfoaccess.T_authorityInfoAccess)) : go.Slice<go._internal.crypto.x509.X509_t_authorityinfoaccess.T_authorityInfoAccess>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1153"
            if ((@:checkr _template ?? throw "null pointer dereference").issuingCertificateURL != null) for (__2 => _name in (@:checkr _template ?? throw "null pointer dereference").issuingCertificateURL) {
                _aiaValues = (_aiaValues.__append__(({ method : go._internal.crypto.x509.X509__oidauthorityinfoaccessissuers._oidAuthorityInfoAccessIssuers, location : ({ tag : (6 : go.GoInt), class_ : (2 : go.GoInt), bytes : (_name : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue) } : go._internal.crypto.x509.X509_t_authorityinfoaccess.T_authorityInfoAccess)) : go.Slice<go._internal.crypto.x509.X509_t_authorityinfoaccess.T_authorityInfoAccess>);
            };
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_aiaValues, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authorityinfoaccessdott_authorityinfoaccess.__type__godot_internaldotcryptodotx509dotX509_t_authorityinfoaccessdotT_authorityInfoAccess }))));
                _ret[(_n : go.GoInt)].value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1160"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1161"
                return { _0 : _ret, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1163"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1166"
        if (((((((((@:checkr _template ?? throw "null pointer dereference").dNSNames.length) > (0 : go.GoInt) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").emailAddresses.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").iPAddresses.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").uRIs.length) > (0 : go.GoInt) : Bool) : Bool)) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            _ret[(_n : go.GoInt)].id = go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName;
            _ret[(_n : go.GoInt)].critical = _subjectIsEmpty;
            {
                var __tmp__ = go._internal.crypto.x509.X509__marshalsans._marshalSANs((@:checkr _template ?? throw "null pointer dereference").dNSNames, (@:checkr _template ?? throw "null pointer dereference").emailAddresses, (@:checkr _template ?? throw "null pointer dereference").iPAddresses, (@:checkr _template ?? throw "null pointer dereference").uRIs);
                _ret[(_n : go.GoInt)].value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1174"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1175"
                return { _0 : _ret, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1177"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1180"
        if (((((@:checkr _template ?? throw "null pointer dereference").policyIdentifiers.length) > (0 : go.GoInt) : Bool) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensioncertificatepolicies._oidExtensionCertificatePolicies, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__marshalcertificatepolicies._marshalCertificatePolicies((@:checkr _template ?? throw "null pointer dereference").policyIdentifiers);
                _ret[(_n : go.GoInt)] = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1183"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1184"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1186"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1189"
        if (((((((((((((@:checkr _template ?? throw "null pointer dereference").permittedDNSDomains.length) > (0 : go.GoInt) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").excludedDNSDomains.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").permittedIPRanges.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").excludedIPRanges.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").permittedEmailAddresses.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").excludedEmailAddresses.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").permittedURIDomains.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").excludedURIDomains.length) > (0 : go.GoInt) : Bool) : Bool)) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionnameconstraints._oidExtensionNameConstraints, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            _ret[(_n : go.GoInt)].id = go._internal.crypto.x509.X509__oidextensionnameconstraints._oidExtensionNameConstraints;
            _ret[(_n : go.GoInt)].critical = (@:checkr _template ?? throw "null pointer dereference").permittedDNSDomainsCritical;
            var _ipAndMask = function(_ipNet:go.Ref<go._internal.net.Net_ipnet.IPNet>):go.Slice<go.GoUInt8> {
                var _maskedIP = ((@:checkr _ipNet ?? throw "null pointer dereference").iP.mask((@:checkr _ipNet ?? throw "null pointer dereference").mask) : go._internal.net.Net_ip.IP);
                var _ipAndMask = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((_maskedIP.length) + ((@:checkr _ipNet ?? throw "null pointer dereference").mask.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
                _ipAndMask = (_ipAndMask.__append__(...(_maskedIP : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _ipAndMask = (_ipAndMask.__append__(...((@:checkr _ipNet ?? throw "null pointer dereference").mask : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1202"
                return _ipAndMask;
            };
            var _serialiseConstraints = function(_dns:go.Slice<go.GoString>, _ips:go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>, _emails:go.Slice<go.GoString>, _uriDomains:go.Slice<go.GoString>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
                var _der = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
                var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1208"
                if (_dns != null) for (__1 => _name in _dns) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1209"
                    {
                        _err = go._internal.crypto.x509.X509__isia5string._isIA5String(_name?.__copy__());
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1210"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                                _der = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1213"
                    _b.addASN1((48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1214"
                        _b.addASN1((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1215"
                            _b.addBytes((_name : go.Slice<go.GoUInt8>));
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1220"
                if (_ips != null) for (__2 => _ipNet in _ips) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1221"
                    _b.addASN1((48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1222"
                        _b.addASN1((7 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1223"
                            _b.addBytes(_ipAndMask(_ipNet));
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1228"
                if (_emails != null) for (__3 => _email in _emails) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1229"
                    {
                        _err = go._internal.crypto.x509.X509__isia5string._isIA5String(_email?.__copy__());
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1230"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                                _der = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1233"
                    _b.addASN1((48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1234"
                        _b.addASN1((1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1235"
                            _b.addBytes((_email : go.Slice<go.GoUInt8>));
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1240"
                if (_uriDomains != null) for (__4 => _uriDomain in _uriDomains) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1241"
                    {
                        _err = go._internal.crypto.x509.X509__isia5string._isIA5String(_uriDomain?.__copy__());
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1242"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                                _der = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1245"
                    _b.addASN1((48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1246"
                        _b.addASN1((6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1247"
                            _b.addBytes((_uriDomain : go.Slice<go.GoUInt8>));
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1252"
                return ({
                    @:explicitConversion final __tmp__ = _b.bytes();
                    { _0 : __tmp__._0, _1 : __tmp__._1 };
                });
            };
            var __tmp__ = _serialiseConstraints((@:checkr _template ?? throw "null pointer dereference").permittedDNSDomains, (@:checkr _template ?? throw "null pointer dereference").permittedIPRanges, (@:checkr _template ?? throw "null pointer dereference").permittedEmailAddresses, (@:checkr _template ?? throw "null pointer dereference").permittedURIDomains), _permitted:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1256"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1257"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            var __tmp__ = _serialiseConstraints((@:checkr _template ?? throw "null pointer dereference").excludedDNSDomains, (@:checkr _template ?? throw "null pointer dereference").excludedIPRanges, (@:checkr _template ?? throw "null pointer dereference").excludedEmailAddresses, (@:checkr _template ?? throw "null pointer dereference").excludedURIDomains), _excluded:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1261"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1262"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1266"
            _b.addASN1((48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1267"
                if (((_permitted.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1268"
                    _b.addASN1((0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific().constructed(), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1269"
                        _b.addBytes(_permitted);
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1273"
                if (((_excluded.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1274"
                    _b.addASN1((1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific().constructed(), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1275"
                        _b.addBytes(_excluded);
                    });
                };
            });
            {
                var __tmp__ = _b.bytes();
                _ret[(_n : go.GoInt)].value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1281"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1282"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                    _ret = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1284"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1287"
        if (((((@:checkr _template ?? throw "null pointer dereference").cRLDistributionPoints.length) > (0 : go.GoInt) : Bool) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensioncrldistributionpoints._oidExtensionCRLDistributionPoints, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            _ret[(_n : go.GoInt)].id = go._internal.crypto.x509.X509__oidextensioncrldistributionpoints._oidExtensionCRLDistributionPoints;
            var _crlDp:go.Slice<go._internal.crypto.x509.X509_t_distributionpoint.T_distributionPoint> = (null : go.Slice<go._internal.crypto.x509.X509_t_distributionpoint.T_distributionPoint>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1292"
            if ((@:checkr _template ?? throw "null pointer dereference").cRLDistributionPoints != null) for (__1 => _name in (@:checkr _template ?? throw "null pointer dereference").cRLDistributionPoints) {
                var _dp = ({ distributionPoint : ({ fullName : (new go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>(1, 1, ...[({ tag : (6 : go.GoInt), class_ : (2 : go.GoInt), bytes : (_name : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)])) : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>) } : go._internal.crypto.x509.X509_t_distributionpointname.T_distributionPointName) } : go._internal.crypto.x509.X509_t_distributionpoint.T_distributionPoint);
                _crlDp = (_crlDp.__append__(_dp?.__copy__()) : go.Slice<go._internal.crypto.x509.X509_t_distributionpoint.T_distributionPoint>);
            };
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_crlDp, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_distributionpointdott_distributionpoint.__type__godot_internaldotcryptodotx509dotX509_t_distributionpointdotT_distributionPoint }))));
                _ret[(_n : go.GoInt)].value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1304"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1305"
                return { _0 : _ret, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1307"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1314"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } = { _0 : ((_ret.__slice__(0, _n) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>).__append__(...((@:checkr _template ?? throw "null pointer dereference").extraExtensions : Array<go._internal.crypto.x509.pkix.Pkix_extension.Extension>)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : (null : go.Error) };
            _ret = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
