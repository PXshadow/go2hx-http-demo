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
function _parseRFC2821Mailbox(_in:go.GoString):{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } {
        var _mailbox = ({} : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox), _ok = false;
        var _c_215:go.GoUInt8 = (0 : go.GoUInt8);
        var nextCharBreak = false;
        var _c_214:go.GoUInt8 = (0 : go.GoUInt8);
        var quotedStringBreak = false;
        var _localPartBytes_213:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _ok_217:Bool = false;
        var _twoDots_216:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L224"
                    if ((_in.length) == ((0 : go.GoInt))) {
                        _gotoNext = 6559706i64;
                    } else {
                        _gotoNext = 6559737i64;
                    };
                } else if (__value__ == (6559706i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L225"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6559737i64;
                } else if (__value__ == (6559737i64)) {
                    _localPartBytes_213 = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((_in.length) / (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L230"
                    if (_in[(0 : go.GoInt)] == ((34 : go.GoUInt8))) {
                        _gotoNext = 6559800i64;
                    } else {
                        _gotoNext = 6561304i64;
                    };
                } else if (__value__ == (6559800i64)) {
                    _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    _gotoNext = 6560289i64;
                } else if (__value__ == (6560289i64)) {
                    0i64;
                    quotedStringBreak = false;
                    _gotoNext = 6560305i64;
                } else if (__value__ == (6560305i64)) {
                    //"file:///#L0"
                    if (!quotedStringBreak) {
                        _gotoNext = 6560309i64;
                    } else {
                        _gotoNext = 6562649i64;
                    };
                } else if (__value__ == (6560309i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L244"
                    if ((_in.length) == ((0 : go.GoInt))) {
                        _gotoNext = 6560330i64;
                    } else {
                        _gotoNext = 6560366i64;
                    };
                } else if (__value__ == (6560330i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L245"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6560366i64;
                } else if (__value__ == (6560366i64)) {
                    _c_214 = _in[(0 : go.GoInt)];
                    _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    _gotoNext = 6560396i64;
                } else if (__value__ == (6560396i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L250"
                    if (_c_214 == ((34 : go.GoUInt8))) {
                        _gotoNext = 6560408i64;
                    } else if (_c_214 == ((92 : go.GoUInt8))) {
                        _gotoNext = 6560450i64;
                    } else if (((((((((_c_214 == ((11 : go.GoUInt8)) || _c_214 == ((12 : go.GoUInt8)) : Bool) || _c_214 == ((32 : go.GoUInt8)) : Bool) || _c_214 == ((33 : go.GoUInt8)) : Bool) || _c_214 == ((127 : go.GoUInt8)) : Bool) || ((((1 : go.GoUInt8) <= _c_214 : Bool) && (_c_214 <= (8 : go.GoUInt8) : Bool) : Bool)) : Bool) || ((((14 : go.GoUInt8) <= _c_214 : Bool) && (_c_214 <= (31 : go.GoUInt8) : Bool) : Bool)) : Bool) || ((((35 : go.GoUInt8) <= _c_214 : Bool) && (_c_214 <= (91 : go.GoUInt8) : Bool) : Bool)) : Bool) || ((((93 : go.GoUInt8) <= _c_214 : Bool) && (_c_214 <= (126 : go.GoUInt8) : Bool) : Bool)) : Bool)) {
                        _gotoNext = 6560773i64;
                    } else {
                        _gotoNext = 6561252i64;
                    };
                } else if (__value__ == (6560408i64)) {
                    quotedStringBreak = true;
                    _gotoNext = 6560305i64;
                } else if (__value__ == (6560450i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L256"
                    if ((_in.length) == ((0 : go.GoInt))) {
                        _gotoNext = 6560505i64;
                    } else {
                        _gotoNext = 6560544i64;
                    };
                } else if (__value__ == (6560505i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L257"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6560544i64;
                } else if (__value__ == (6560544i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L259"
                    if ((((_in[(0 : go.GoInt)] == ((11 : go.GoUInt8)) || _in[(0 : go.GoInt)] == ((12 : go.GoUInt8)) : Bool) || ((((1 : go.GoUInt8) <= _in[(0 : go.GoInt)] : Bool) && (_in[(0 : go.GoInt)] <= (9 : go.GoUInt8) : Bool) : Bool)) : Bool) || ((((14 : go.GoUInt8) <= _in[(0 : go.GoInt)] : Bool) && (_in[(0 : go.GoInt)] <= (127 : go.GoUInt8) : Bool) : Bool)) : Bool)) {
                        _gotoNext = 6560652i64;
                    } else {
                        _gotoNext = 6560734i64;
                    };
                } else if (__value__ == (6560652i64)) {
                    _localPartBytes_213 = (_localPartBytes_213.__append__(_in[(0 : go.GoInt)]) : go.Slice<go.GoUInt8>);
                    _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    _gotoNext = 6560305i64;
                } else if (__value__ == (6560734i64)) {
                    _gotoNext = 6560734i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L266"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    0i64;
                    _gotoNext = 6560305i64;
                } else if (__value__ == (6560773i64)) {
                    _localPartBytes_213 = (_localPartBytes_213.__append__(_c_214) : go.Slice<go.GoUInt8>);
                    _gotoNext = 6560305i64;
                } else if (__value__ == (6561252i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L287"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6560305i64;
                } else if (__value__ == (6561304i64)) {
                    _gotoNext = 6561304i64;
                    _gotoNext = 6561329i64;
                } else if (__value__ == (6561329i64)) {
                    0i64;
                    nextCharBreak = false;
                    _gotoNext = 6561341i64;
                } else if (__value__ == (6561341i64)) {
                    //"file:///#L0"
                    if (!nextCharBreak && (((_in.length) > (0 : go.GoInt) : Bool))) {
                        _gotoNext = 6561357i64;
                    } else {
                        _gotoNext = 6562214i64;
                    };
                } else if (__value__ == (6561357i64)) {
                    _c_215 = _in[(0 : go.GoInt)];
                    _gotoNext = 6561418i64;
                } else if (__value__ == (6561418i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L297"
                    if (_c_215 == ((92 : go.GoUInt8))) {
                        _gotoNext = 6561430i64;
                    } else if (((((((((((((((((((((((((((48 : go.GoUInt8) <= _c_215 : Bool) && (_c_215 <= (57 : go.GoUInt8) : Bool) : Bool)) || ((((97 : go.GoUInt8) <= _c_215 : Bool) && (_c_215 <= (122 : go.GoUInt8) : Bool) : Bool)) : Bool) || ((((65 : go.GoUInt8) <= _c_215 : Bool) && (_c_215 <= (90 : go.GoUInt8) : Bool) : Bool)) : Bool) || _c_215 == ((33 : go.GoUInt8)) : Bool) || _c_215 == ((35 : go.GoUInt8)) : Bool) || _c_215 == ((36 : go.GoUInt8)) : Bool) || _c_215 == ((37 : go.GoUInt8)) : Bool) || _c_215 == ((38 : go.GoUInt8)) : Bool) || _c_215 == ((39 : go.GoUInt8)) : Bool) || _c_215 == ((42 : go.GoUInt8)) : Bool) || _c_215 == ((43 : go.GoUInt8)) : Bool) || _c_215 == ((45 : go.GoUInt8)) : Bool) || _c_215 == ((47 : go.GoUInt8)) : Bool) || _c_215 == ((61 : go.GoUInt8)) : Bool) || _c_215 == ((63 : go.GoUInt8)) : Bool) || _c_215 == ((94 : go.GoUInt8)) : Bool) || _c_215 == ((95 : go.GoUInt8)) : Bool) || _c_215 == ((96 : go.GoUInt8)) : Bool) || _c_215 == ((123 : go.GoUInt8)) : Bool) || _c_215 == ((124 : go.GoUInt8)) : Bool) || _c_215 == ((125 : go.GoUInt8)) : Bool) || _c_215 == ((126 : go.GoUInt8)) : Bool) || (_c_215 == (46 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 6561753i64;
                    } else {
                        _gotoNext = 6562174i64;
                    };
                } else if (__value__ == (6561430i64)) {
                    _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L305"
                    if ((_in.length) == ((0 : go.GoInt))) {
                        _gotoNext = 6561698i64;
                    } else {
                        _gotoNext = 6561737i64;
                    };
                } else if (__value__ == (6561698i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L306"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6561737i64;
                } else if (__value__ == (6561737i64)) {
                    _gotoNext = 6561753i64;
                } else if (__value__ == (6561753i64)) {
                    _localPartBytes_213 = (_localPartBytes_213.__append__(_in[(0 : go.GoInt)]) : go.Slice<go.GoUInt8>);
                    _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    _gotoNext = 6561341i64;
                } else if (__value__ == (6562174i64)) {
                    nextCharBreak = true;
                    _gotoNext = 6561341i64;
                } else if (__value__ == (6562214i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L326"
                    if ((_localPartBytes_213.length) == ((0 : go.GoInt))) {
                        _gotoNext = 6562242i64;
                    } else {
                        _gotoNext = 6562458i64;
                    };
                } else if (__value__ == (6562242i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L327"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6562458i64;
                } else if (__value__ == (6562458i64)) {
                    _twoDots_216 = (new go.Slice<go.GoUInt8>(2, 2, ...[(46 : go.GoUInt8), (46 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L335"
                    if (((_localPartBytes_213[(0 : go.GoInt)] == ((46 : go.GoUInt8)) || _localPartBytes_213[((_localPartBytes_213.length) - (1 : go.GoInt) : go.GoInt)] == ((46 : go.GoUInt8)) : Bool) || go._internal.bytes.Bytes_contains.contains(_localPartBytes_213, _twoDots_216) : Bool)) {
                        _gotoNext = 6562613i64;
                    } else {
                        _gotoNext = 6562649i64;
                    };
                } else if (__value__ == (6562613i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L338"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6562649i64;
                } else if (__value__ == (6562649i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L342"
                    if (((_in.length == (0 : go.GoInt)) || (_in[(0 : go.GoInt)] != (64 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 6562681i64;
                    } else {
                        _gotoNext = 6562711i64;
                    };
                } else if (__value__ == (6562681i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L343"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6562711i64;
                } else if (__value__ == (6562711i64)) {
                    _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L350"
                    {
                        {
                            var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_in?.__copy__());
                            _ok_217 = @:tmpset0 __tmp__._1;
                        };
                        if (!_ok_217) {
                            _gotoNext = 6562922i64;
                        } else {
                            _gotoNext = 6562953i64;
                        };
                    };
                } else if (__value__ == (6562922i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L351"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : false };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 6562953i64;
                } else if (__value__ == (6562953i64)) {
                    _mailbox._local = (_localPartBytes_213 : go.GoString)?.__copy__();
                    _mailbox._domain = _in?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L356"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox; var _1 : Bool; } = { _0 : _mailbox?.__copy__(), _1 : true };
                        _mailbox = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
