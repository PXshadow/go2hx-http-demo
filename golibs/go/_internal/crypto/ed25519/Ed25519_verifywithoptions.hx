package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function verifyWithOptions(_publicKey:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey, _message:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>, _opts:go.Ref<go._internal.crypto.ed25519.Ed25519_options.Options>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L274"
        if ((@:checkr _opts ?? throw "null pointer dereference").hash == ((7u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L276"
            {
                var _l = (_message.length : go.GoInt);
                if (_l != ((64 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L277"
                    return go._internal.errors.Errors_new_.new_((("ed25519: bad Ed25519ph message hash length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString)?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L279"
            {
                var _l = ((@:checkr _opts ?? throw "null pointer dereference").context.length : go.GoInt);
                if ((_l > (255 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L280"
                    return go._internal.errors.Errors_new_.new_((("ed25519: bad Ed25519ph context length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString)?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L282"
            if (!go._internal.crypto.ed25519.Ed25519__verify._verify(_publicKey, _message, _sig, (go.Go.str("SigEd25519 no Ed25519 collisions", 1) : go.GoString)?.__copy__(), (@:checkr _opts ?? throw "null pointer dereference").context?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L283"
                return go._internal.errors.Errors_new_.new_(("ed25519: invalid signature" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L285"
            return (null : go.Error);
        } else if ((((@:checkr _opts ?? throw "null pointer dereference").hash == (0u32 : go._internal.crypto.Crypto_hash.Hash)) && ((@:checkr _opts ?? throw "null pointer dereference").context != (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L287"
            {
                var _l = ((@:checkr _opts ?? throw "null pointer dereference").context.length : go.GoInt);
                if ((_l > (255 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L288"
                    return go._internal.errors.Errors_new_.new_((("ed25519: bad Ed25519ctx context length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString)?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L290"
            if (!go._internal.crypto.ed25519.Ed25519__verify._verify(_publicKey, _message, _sig, (go.Go.str("SigEd25519 no Ed25519 collisions", 0) : go.GoString)?.__copy__(), (@:checkr _opts ?? throw "null pointer dereference").context?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L291"
                return go._internal.errors.Errors_new_.new_(("ed25519: invalid signature" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L293"
            return (null : go.Error);
        } else if ((@:checkr _opts ?? throw "null pointer dereference").hash == ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L295"
            if (!go._internal.crypto.ed25519.Ed25519__verify._verify(_publicKey, _message, _sig, (go.Go.str() : go.GoString)?.__copy__(), (go.Go.str() : go.GoString)?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L296"
                return go._internal.errors.Errors_new_.new_(("ed25519: invalid signature" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L298"
            return (null : go.Error);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L300"
            return go._internal.errors.Errors_new_.new_(("ed25519: expected opts.Hash zero (unhashed message, for standard Ed25519) or SHA-512 (for Ed25519ph)" : go.GoString));
        };
    }
