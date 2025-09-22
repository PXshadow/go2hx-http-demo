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
function _loadSystemRoots():{ var _0 : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>; var _1 : go.Error; } {
        var _roots = go._internal.crypto.x509.X509_newcertpool.newCertPool();
        var _files = go._internal.crypto.x509.X509__certfiles._certFiles;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L36"
        {
            var _f = (go._internal.os.Os_getenv.getenv(("SSL_CERT_FILE" : go.GoString))?.__copy__() : go.GoString);
            if (_f != ((go.Go.str() : go.GoString))) {
                _files = (new go.Slice<go.GoString>(1, 1, ...[_f?.__copy__()]).__setString__() : go.Slice<go.GoString>);
            };
        };
        var _firstErr:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L41"
        if (_files != null) for (__1 => _file in _files) {
            var __tmp__ = go._internal.os.Os_readfile.readFile(_file?.__copy__()), _data:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L43"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L44"
                _roots.appendCertsFromPEM(_data);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L45"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L47"
            if (((_firstErr == null) && !go._internal.os.Os_isnotexist.isNotExist(_err) : Bool)) {
                _firstErr = _err;
            };
        };
        var _dirs = go._internal.crypto.x509.X509__certdirectories._certDirectories;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L53"
        {
            var _d = (go._internal.os.Os_getenv.getenv(("SSL_CERT_DIR" : go.GoString))?.__copy__() : go.GoString);
            if (_d != ((go.Go.str() : go.GoString))) {
                _dirs = go._internal.strings.Strings_split.split(_d?.__copy__(), (":" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L61"
        if (_dirs != null) for (__2 => _directory in _dirs) {
            var __tmp__ = go._internal.crypto.x509.X509__readuniquedirectoryentries._readUniqueDirectoryEntries(_directory?.__copy__()), _fis:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L63"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L64"
                if (((_firstErr == null) && !go._internal.os.Os_isnotexist.isNotExist(_err) : Bool)) {
                    _firstErr = _err;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L67"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L69"
            if (_fis != null) for (__3 => _fi in _fis) {
                var __tmp__ = go._internal.os.Os_readfile.readFile(((_directory + ("/" : go.GoString)?.__copy__() : go.GoString) + _fi.name()?.__copy__() : go.GoString)?.__copy__()), _data:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L71"
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L72"
                    _roots.appendCertsFromPEM(_data);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L77"
        if (((_roots._len() > (0 : go.GoInt) : Bool) || (_firstErr == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L78"
            return { _0 : _roots, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L81"
        return { _0 : null, _1 : _firstErr };
    }
