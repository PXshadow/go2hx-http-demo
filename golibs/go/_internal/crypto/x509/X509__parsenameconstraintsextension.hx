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
function _parseNameConstraintsExtension(_out:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _e:go._internal.crypto.x509.pkix.Pkix_extension.Extension):{ var _0 : Bool; var _1 : go.Error; } {
        var _unhandled = false, _err = (null : go.Error);
        var _outer = (_e.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _toplevel:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_), _permitted:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_), _excluded:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _havePermitted:Bool = false, _haveExcluded:Bool = false, _haveExcluded__pointer__ = go.Go.pointer(_haveExcluded), _havePermitted__pointer__ = go.Go.pointer(_havePermitted);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L502"
        if (((((!_outer.readASN1((go.Go.setRef(_toplevel, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag)) || !_outer.empty() : Bool) || !_toplevel.readOptionalASN1((go.Go.setRef(_permitted, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _havePermitted__pointer__, (0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific().constructed()) : Bool) || !_toplevel.readOptionalASN1((go.Go.setRef(_excluded, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _haveExcluded__pointer__, (1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific().constructed()) : Bool) || !_toplevel.empty() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L507"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid NameConstraints extension" : go.GoString)) };
                _unhandled = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L510"
        if (((!_havePermitted && !_haveExcluded : Bool) || ((_permitted.length) == ((0 : go.GoInt)) && (_excluded.length) == ((0 : go.GoInt)) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L515"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("x509: empty name constraints extension" : go.GoString)) };
                _unhandled = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _getValues = (function(_subtrees:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } {
            var _dnsNames = (null : go.Slice<go.GoString>), _ips = (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _emails = (null : go.Slice<go.GoString>), _uriDomains = (null : go.Slice<go.GoString>), _err = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L519"
            while (!_subtrees.empty()) {
                var _seq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_), _value:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                var _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag = ((0 : go.GoUInt8) : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), _tag__pointer__ = go.Go.pointer(_tag);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L522"
                if ((!_subtrees.readASN1((go.Go.setRef(_seq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag)) || !_seq.readAnyASN1((go.Go.setRef(_value, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _tag__pointer__) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L524"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: invalid NameConstraints extension" : go.GoString)) };
                        _dnsNames = __tmp__._0;
                        _ips = __tmp__._1;
                        _emails = __tmp__._2;
                        _uriDomains = __tmp__._3;
                        _err = __tmp__._4;
                        __tmp__;
                    };
                };
                var _dnsTag = (2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), _emailTag = (1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), _ipTag = (7 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific(), _uriTag = (6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L534"
                {
                    final __value__ = _tag;
                    if (__value__ == (_dnsTag)) {
                        var _domain = ((_value : go.GoString)?.__copy__() : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L537"
                        {
                            var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_domain?.__copy__()) : go.Error);
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L538"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.errors.Errors_new_.new_((("x509: invalid constraint value: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                                    _dnsNames = __tmp__._0;
                                    _ips = __tmp__._1;
                                    _emails = __tmp__._2;
                                    _uriDomains = __tmp__._3;
                                    _err = __tmp__._4;
                                    __tmp__;
                                };
                            };
                        };
                        var _trimmedDomain = (_domain?.__copy__() : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L542"
                        if ((((_trimmedDomain.length) > (0 : go.GoInt) : Bool) && (_trimmedDomain[(0 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                            _trimmedDomain = (_trimmedDomain.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L549"
                        {
                            var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_trimmedDomain?.__copy__()), __1:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                            if (!_ok) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L550"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to parse dnsName constraint %q" : go.GoString), new go.AnyInterface(_domain, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                                    _dnsNames = __tmp__._0;
                                    _ips = __tmp__._1;
                                    _emails = __tmp__._2;
                                    _uriDomains = __tmp__._3;
                                    _err = __tmp__._4;
                                    __tmp__;
                                };
                            };
                        };
                        _dnsNames = (_dnsNames.__append__(_domain?.__copy__()) : go.Slice<go.GoString>);
                    } else if (__value__ == (_ipTag)) {
                        var _l = (_value.length : go.GoInt);
                        var _ip:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>), _mask:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L558"
                        {
                            final __value__ = _l;
                            if (__value__ == ((8 : go.GoInt))) {
                                _ip = (_value.__slice__(0, (4 : go.GoInt)) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                _mask = (_value.__slice__((4 : go.GoInt)) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                            } else if (__value__ == ((32 : go.GoInt))) {
                                _ip = (_value.__slice__(0, (16 : go.GoInt)) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                _mask = (_value.__slice__((16 : go.GoInt)) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L568"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: IP constraint contained value of length %d" : go.GoString), new go.AnyInterface(_l, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))) };
                                    _dnsNames = __tmp__._0;
                                    _ips = __tmp__._1;
                                    _emails = __tmp__._2;
                                    _uriDomains = __tmp__._3;
                                    _err = __tmp__._4;
                                    __tmp__;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L571"
                        if (!go._internal.crypto.x509.X509__isvalidipmask._isValidIPMask(_mask)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L572"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: IP constraint contained invalid mask %x" : go.GoString), new go.AnyInterface(_mask, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })))) };
                                _dnsNames = __tmp__._0;
                                _ips = __tmp__._1;
                                _emails = __tmp__._2;
                                _uriDomains = __tmp__._3;
                                _err = __tmp__._4;
                                __tmp__;
                            };
                        };
                        _ips = (_ips.__append__((go.Go.setRef(({ iP : (_ip : go._internal.net.Net_ip.IP), mask : (_mask : go._internal.net.Net_ipmask.IPMask) } : go._internal.net.Net_ipnet.IPNet), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet })) : go.Ref<go._internal.net.Net_ipnet.IPNet>)) : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>);
                    } else if (__value__ == (_emailTag)) {
                        var _constraint = ((_value : go.GoString)?.__copy__() : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L579"
                        {
                            var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_constraint?.__copy__()) : go.Error);
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L580"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.errors.Errors_new_.new_((("x509: invalid constraint value: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                                    _dnsNames = __tmp__._0;
                                    _ips = __tmp__._1;
                                    _emails = __tmp__._2;
                                    _uriDomains = __tmp__._3;
                                    _err = __tmp__._4;
                                    __tmp__;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L585"
                        if (go._internal.strings.Strings_contains.contains(_constraint?.__copy__(), ("@" : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L586"
                            {
                                var __tmp__ = go._internal.crypto.x509.X509__parserfc2821mailbox._parseRFC2821Mailbox(_constraint?.__copy__()), __1:go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox = __tmp__._0, _ok:Bool = __tmp__._1;
                                if (!_ok) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L587"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to parse rfc822Name constraint %q" : go.GoString), new go.AnyInterface(_constraint, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                                        _dnsNames = __tmp__._0;
                                        _ips = __tmp__._1;
                                        _emails = __tmp__._2;
                                        _uriDomains = __tmp__._3;
                                        _err = __tmp__._4;
                                        __tmp__;
                                    };
                                };
                            };
                        } else {
                            var _domain = (_constraint?.__copy__() : go.GoString);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L592"
                            if ((((_domain.length) > (0 : go.GoInt) : Bool) && (_domain[(0 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                                _domain = (_domain.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L595"
                            {
                                var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_domain?.__copy__()), __1:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                                if (!_ok) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L596"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to parse rfc822Name constraint %q" : go.GoString), new go.AnyInterface(_constraint, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                                        _dnsNames = __tmp__._0;
                                        _ips = __tmp__._1;
                                        _emails = __tmp__._2;
                                        _uriDomains = __tmp__._3;
                                        _err = __tmp__._4;
                                        __tmp__;
                                    };
                                };
                            };
                        };
                        _emails = (_emails.__append__(_constraint?.__copy__()) : go.Slice<go.GoString>);
                    } else if (__value__ == (_uriTag)) {
                        var _domain = ((_value : go.GoString)?.__copy__() : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L603"
                        {
                            var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_domain?.__copy__()) : go.Error);
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L604"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.errors.Errors_new_.new_((("x509: invalid constraint value: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                                    _dnsNames = __tmp__._0;
                                    _ips = __tmp__._1;
                                    _emails = __tmp__._2;
                                    _uriDomains = __tmp__._3;
                                    _err = __tmp__._4;
                                    __tmp__;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L607"
                        if (go._internal.net.Net_parseip.parseIP(_domain?.__copy__()) != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L608"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to parse URI constraint %q: cannot be IP address" : go.GoString), new go.AnyInterface(_domain, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                                _dnsNames = __tmp__._0;
                                _ips = __tmp__._1;
                                _emails = __tmp__._2;
                                _uriDomains = __tmp__._3;
                                _err = __tmp__._4;
                                __tmp__;
                            };
                        };
                        var _trimmedDomain = (_domain?.__copy__() : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L612"
                        if ((((_trimmedDomain.length) > (0 : go.GoInt) : Bool) && (_trimmedDomain[(0 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                            _trimmedDomain = (_trimmedDomain.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L619"
                        {
                            var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_trimmedDomain?.__copy__()), __1:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                            if (!_ok) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L620"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>), _2 : (null : go.Slice<go.GoString>), _3 : (null : go.Slice<go.GoString>), _4 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to parse URI constraint %q" : go.GoString), new go.AnyInterface(_domain, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                                    _dnsNames = __tmp__._0;
                                    _ips = __tmp__._1;
                                    _emails = __tmp__._2;
                                    _uriDomains = __tmp__._3;
                                    _err = __tmp__._4;
                                    __tmp__;
                                };
                            };
                        };
                        _uriDomains = (_uriDomains.__append__(_domain?.__copy__()) : go.Slice<go.GoString>);
                    } else {
                        _unhandled = true;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L629"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; } = { _0 : _dnsNames, _1 : _ips, _2 : _emails, _3 : _uriDomains, _4 : (null : go.Error) };
                _dnsNames = __tmp__._0;
                _ips = __tmp__._1;
                _emails = __tmp__._2;
                _uriDomains = __tmp__._3;
                _err = __tmp__._4;
                __tmp__;
            };
        } : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ -> { var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>; var _2 : go.Slice<go.GoString>; var _3 : go.Slice<go.GoString>; var _4 : go.Error; });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L632"
        {
            {
                var __tmp__ = _getValues(_permitted);
                (@:checkr _out ?? throw "null pointer dereference").permittedDNSDomains = @:tmpset0 __tmp__._0;
                (@:checkr _out ?? throw "null pointer dereference").permittedIPRanges = @:tmpset0 __tmp__._1;
                (@:checkr _out ?? throw "null pointer dereference").permittedEmailAddresses = @:tmpset0 __tmp__._2;
                (@:checkr _out ?? throw "null pointer dereference").permittedURIDomains = @:tmpset0 __tmp__._3;
                _err = @:tmpset0 __tmp__._4;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L633"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err };
                    _unhandled = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L635"
        {
            {
                var __tmp__ = _getValues(_excluded);
                (@:checkr _out ?? throw "null pointer dereference").excludedDNSDomains = @:tmpset0 __tmp__._0;
                (@:checkr _out ?? throw "null pointer dereference").excludedIPRanges = @:tmpset0 __tmp__._1;
                (@:checkr _out ?? throw "null pointer dereference").excludedEmailAddresses = @:tmpset0 __tmp__._2;
                (@:checkr _out ?? throw "null pointer dereference").excludedURIDomains = @:tmpset0 __tmp__._3;
                _err = @:tmpset0 __tmp__._4;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L636"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err };
                    _unhandled = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        (@:checkr _out ?? throw "null pointer dereference").permittedDNSDomainsCritical = _e.critical;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L640"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : _unhandled, _1 : (null : go.Error) };
            _unhandled = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
