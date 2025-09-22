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
@:keep @:allow(go._internal.crypto.x509.X509.CertPool_asInterface) class CertPool_static_extension {
    @:keep
    @:tdfield
    static public function equal( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _other:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):Bool {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L256"
        if ((({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        }) || ({
            final value = _other;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L257"
            return _s == (_other);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L259"
        if ((((@:checkr _s ?? throw "null pointer dereference")._systemPool != (@:checkr _other ?? throw "null pointer dereference")._systemPool) || ((@:checkr _s ?? throw "null pointer dereference")._haveSum.length != ((@:checkr _other ?? throw "null pointer dereference")._haveSum.length)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L260"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L262"
        if ((@:checkr _s ?? throw "null pointer dereference")._haveSum != null) for (_h => _ in (@:checkr _s ?? throw "null pointer dereference")._haveSum) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L263"
            if (!((@:checkr _other ?? throw "null pointer dereference")._haveSum[_h] ?? false)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L264"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L267"
        return true;
    }
    @:keep
    @:tdfield
    static public function subjects( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):go.Slice<go.Slice<go.GoUInt8>> {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        var _res = (new go.Slice<go.Slice<go.GoUInt8>>((_s._len() : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L248"
        if ((@:checkr _s ?? throw "null pointer dereference")._lazyCerts != null) for (_i => _lc in (@:checkr _s ?? throw "null pointer dereference")._lazyCerts) {
            _res[(_i : go.GoInt)] = _lc._rawSubject;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L251"
        return _res;
    }
    @:keep
    @:tdfield
    static public function appendCertsFromPEM( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _pemCerts:go.Slice<go.GoUInt8>):Bool {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        var _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L208"
        while (((_pemCerts.length) > (0 : go.GoInt) : Bool)) {
            var _block:go.Ref<go._internal.encoding.pem.Pem_block.Block> = (null : go.Ref<go._internal.encoding.pem.Pem_block.Block>);
            {
                var __tmp__ = go._internal.encoding.pem.Pem_decode.decode(_pemCerts);
                _block = @:tmpset0 __tmp__._0;
                _pemCerts = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L211"
            if (({
                final value = _block;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L212"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L214"
            if ((((@:checkr _block ?? throw "null pointer dereference").type != ("CERTIFICATE" : go.GoString)) || ((@:checkr _block ?? throw "null pointer dereference").headers.length != (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L215"
                continue;
            };
            var _certBytes = (@:checkr _block ?? throw "null pointer dereference").bytes;
            var __tmp__ = go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_certBytes), _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L220"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L221"
                continue;
            };
            var _lazyCert:go._internal.crypto.x509.X509_t__struct_26.T__struct_26 = ({ once : ({} : go._internal.sync.Sync_once.Once), _v : (null : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>) } : go._internal.crypto.x509.X509_t__struct_26.T__struct_26);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L227"
            _s._addCertFunc(go._internal.crypto.sha256.Sha256_sum224.sum224((@:checkr _cert ?? throw "null pointer dereference").raw)?.__copy__(), ((@:checkr _cert ?? throw "null pointer dereference").rawSubject : go.GoString)?.__copy__(), function():{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L228"
                _lazyCert.do_(function():Void {
                    {
                        var __tmp__ = go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_certBytes);
                        _lazyCert._v = @:tmpset0 __tmp__._0;
                    };
                    _certBytes = (null : go.Slice<go.GoUInt8>);
                });
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L233"
                return { _0 : _lazyCert._v, _1 : (null : go.Error) };
            });
            _ok = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L238"
        return _ok;
    }
    @:keep
    @:tdfield
    static public function _addCertFunc( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _rawSum224:go._internal.crypto.x509.X509_t_sum224.T_sum224, _rawSubject:go.GoString, _getCert:() -> { var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; }):Void {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L184"
        if (_getCert == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L185"
            throw new go.AnyInterface(("getCert can\'t be nil" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L189"
        if (((@:checkr _s ?? throw "null pointer dereference")._haveSum[_rawSum224] ?? false)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L190"
            return;
        };
        (@:checkr _s ?? throw "null pointer dereference")._haveSum[_rawSum224] = true;
        (@:checkr _s ?? throw "null pointer dereference")._lazyCerts = ((@:checkr _s ?? throw "null pointer dereference")._lazyCerts.__append__(({ _rawSubject : (_rawSubject : go.Slice<go.GoUInt8>), _getCert : _getCert } : go._internal.crypto.x509.X509_t_lazycert.T_lazyCert)) : go.Slice<go._internal.crypto.x509.X509_t_lazycert.T_lazyCert>);
        (@:checkr _s ?? throw "null pointer dereference")._byName[_rawSubject] = (((@:checkr _s ?? throw "null pointer dereference")._byName[_rawSubject] ?? (null : go.Slice<go.GoInt>)).__append__((((@:checkr _s ?? throw "null pointer dereference")._lazyCerts.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoInt>);
    }
    @:keep
    @:tdfield
    static public function addCert( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Void {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L170"
        if (({
            final value = _cert;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L171"
            throw new go.AnyInterface(("adding nil Certificate to CertPool" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L173"
        _s._addCertFunc(go._internal.crypto.sha256.Sha256_sum224.sum224((@:checkr _cert ?? throw "null pointer dereference").raw)?.__copy__(), ((@:checkr _cert ?? throw "null pointer dereference").rawSubject : go.GoString)?.__copy__(), function():{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L174"
            return { _0 : _cert, _1 : (null : go.Error) };
        });
    }
    @:keep
    @:tdfield
    static public function _contains( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Bool {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L162"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L163"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L165"
        return ((@:checkr _s ?? throw "null pointer dereference")._haveSum[go._internal.crypto.sha256.Sha256_sum224.sum224((@:checkr _cert ?? throw "null pointer dereference").raw)] ?? false);
    }
    @:keep
    @:tdfield
    static public function _findPotentialParents( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L122"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L123"
            return (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        };
        var _matchingKeyID:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>), _oneKeyID:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>), _mismatchKeyID:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L133"
        if (((@:checkr _s ?? throw "null pointer dereference")._byName[((@:checkr _cert ?? throw "null pointer dereference").rawIssuer : go.GoString)] ?? (null : go.Slice<go.GoInt>)) != null) for (__1 => _c in ((@:checkr _s ?? throw "null pointer dereference")._byName[((@:checkr _cert ?? throw "null pointer dereference").rawIssuer : go.GoString)] ?? (null : go.Slice<go.GoInt>))) {
            var __tmp__ = _s._cert(_c), _candidate:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L135"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L136"
                continue;
            };
            var _kidMatch = (go._internal.bytes.Bytes_equal.equal((@:checkr _candidate ?? throw "null pointer dereference").subjectKeyId, (@:checkr _cert ?? throw "null pointer dereference").authorityKeyId) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L139"
            if (_kidMatch) {
                _matchingKeyID = (_matchingKeyID.__append__(_candidate) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            } else if ((((((@:checkr _candidate ?? throw "null pointer dereference").subjectKeyId.length == (0 : go.GoInt)) && (((@:checkr _cert ?? throw "null pointer dereference").authorityKeyId.length) > (0 : go.GoInt) : Bool) : Bool)) || (((((@:checkr _candidate ?? throw "null pointer dereference").subjectKeyId.length) > (0 : go.GoInt) : Bool) && ((@:checkr _cert ?? throw "null pointer dereference").authorityKeyId.length == (0 : go.GoInt)) : Bool)) : Bool)) {
                _oneKeyID = (_oneKeyID.__append__(_candidate) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            } else {
                _mismatchKeyID = (_mismatchKeyID.__append__(_candidate) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            };
        };
        var _found = (((_matchingKeyID.length) + (_oneKeyID.length) : go.GoInt) + (_mismatchKeyID.length) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L151"
        if (_found == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L152"
            return (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        };
        var _candidates = (new go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>((0 : go.GoInt).toBasic(), _found) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        _candidates = (_candidates.__append__(...(_matchingKeyID : Array<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        _candidates = (_candidates.__append__(...(_oneKeyID : Array<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        _candidates = (_candidates.__append__(...(_mismatchKeyID : Array<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L158"
        return _candidates;
    }
    @:keep
    @:tdfield
    static public function clone( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        var _p = (go.Go.setRef(({ _byName : (({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoInt>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoInt>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoInt>>) : go.GoMap<go.GoString, go.Slice<go.GoInt>>), _lazyCerts : (new go.Slice<go._internal.crypto.x509.X509_t_lazycert.T_lazyCert>(((@:checkr _s ?? throw "null pointer dereference")._lazyCerts.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... (((@:checkr _s ?? throw "null pointer dereference")._lazyCerts.length : go.GoInt).toBasic() > 0 ? ((@:checkr _s ?? throw "null pointer dereference")._lazyCerts.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.X509_t_lazycert.T_lazyCert)]) : go.Slice<go._internal.crypto.x509.X509_t_lazycert.T_lazyCert>), _haveSum : (({
            final x = new go.GoMap.GoObjectMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>();
            x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_sum224dott_sum224.__type__godot_internaldotcryptodotx509dotX509_t_sum224dotT_sum224);
            x.__defaultValue__ = () -> false;
            {};
            cast x;
        } : go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>) : go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>), _systemPool : (@:checkr _s ?? throw "null pointer dereference")._systemPool } : go._internal.crypto.x509.X509_certpool.CertPool), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certpooldotcertpool.__type__godot_internaldotcryptodotx509dotX509_certpooldotCertPool })) : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L88"
        if ((@:checkr _s ?? throw "null pointer dereference")._byName != null) for (_k => _v in (@:checkr _s ?? throw "null pointer dereference")._byName) {
            var _indexes = (new go.Slice<go.GoInt>((_v.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L90"
            _indexes.__copyTo__(_v);
            (@:checkr _p ?? throw "null pointer dereference")._byName[_k] = _indexes;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L93"
        if ((@:checkr _s ?? throw "null pointer dereference")._haveSum != null) for (_k => _ in (@:checkr _s ?? throw "null pointer dereference")._haveSum) {
            (@:checkr _p ?? throw "null pointer dereference")._haveSum[_k] = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L96"
        (@:checkr _p ?? throw "null pointer dereference")._lazyCerts.__copyTo__((@:checkr _s ?? throw "null pointer dereference")._lazyCerts);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L97"
        return _p;
    }
    @:keep
    @:tdfield
    static public function _cert( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, _n:go.GoInt):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L77"
        return (@:checkr _s ?? throw "null pointer dereference")._lazyCerts[(_n : go.GoInt)]._getCert();
    }
    @:keep
    @:tdfield
    static public function _len( _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):go.GoInt {
        @:recv var _s:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L69"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L70"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L72"
        return ((@:checkr _s ?? throw "null pointer dereference")._lazyCerts.length);
    }
}
