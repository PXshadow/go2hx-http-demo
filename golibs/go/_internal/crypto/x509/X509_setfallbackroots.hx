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
function setFallbackRoots(_roots:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L52"
            if (({
                final value = _roots;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L53"
                throw new go.AnyInterface(("roots must be non-nil" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            go._internal.crypto.x509.X509__systemrootspool._systemRootsPool();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L60"
            go._internal.crypto.x509.X509__systemrootsmu._systemRootsMu.lock();
            {
                final __f__ = go._internal.crypto.x509.X509__systemrootsmu._systemRootsMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L63"
            if (go._internal.crypto.x509.X509__fallbacksset._fallbacksSet) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L64"
                throw new go.AnyInterface(("SetFallbackRoots has already been called" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            go._internal.crypto.x509.X509__fallbacksset._fallbacksSet = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L68"
            if ((({
                final value = go._internal.crypto.x509.X509__systemroots._systemRoots;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (((go._internal.crypto.x509.X509__systemroots._systemRoots._len() > (0 : go.GoInt) : Bool) || (@:checkr go._internal.crypto.x509.X509__systemroots._systemRoots ?? throw "null pointer dereference")._systemPool : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L69"
                if (go._internal.crypto.x509.X509__x509usefallbackroots._x509usefallbackroots.value() != (("1" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L70"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root.go#L72"
                go._internal.crypto.x509.X509__x509usefallbackroots._x509usefallbackroots.incNonDefault();
            };
            {
                final __tmp__0 = _roots;
                final __tmp__1 = (null : go.Error);
                go._internal.crypto.x509.X509__systemroots._systemRoots = @:binopAssign __tmp__0;
                go._internal.crypto.x509.X509__systemrootserr._systemRootsErr = @:binopAssign __tmp__1;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return;
            };
        };
    }
