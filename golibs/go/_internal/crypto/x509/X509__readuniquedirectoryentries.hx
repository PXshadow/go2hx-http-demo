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
function _readUniqueDirectoryEntries(_dir:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        var __tmp__ = go._internal.os.Os_readdir.readDir(_dir?.__copy__()), _files:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L88"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L89"
            return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : _err };
        };
        var _uniq = (_files.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L92"
        if (_files != null) for (__1 => _f in _files) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L93"
            if (!go._internal.crypto.x509.X509__issamedirsymlink._isSameDirSymlink(_f, _dir?.__copy__())) {
                _uniq = (_uniq.__append__(_f) : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L97"
        return { _0 : _uniq, _1 : (null : go.Error) };
    }
