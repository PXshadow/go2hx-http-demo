package go._internal.crypto;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.Crypto.Hash_asInterface) class Hash_static_extension {
    @:keep
    @:tdfield
    static public function available( _h:go._internal.crypto.Crypto_hash.Hash):Bool {
        @:recv var _h:go._internal.crypto.Crypto_hash.Hash = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L139"
        return ((_h < (20u32 : go._internal.crypto.Crypto_hash.Hash) : Bool) && (go._internal.crypto.Crypto__hashes._hashes[(_h : go.GoInt)] != null) : Bool);
    }
    @:keep
    @:tdfield
    static public function new_( _h:go._internal.crypto.Crypto_hash.Hash):go._internal.hash.Hash_hash.Hash {
        @:recv var _h:go._internal.crypto.Crypto_hash.Hash = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L128"
        if (((_h > (0u32 : go._internal.crypto.Crypto_hash.Hash) : Bool) && (_h < (20u32 : go._internal.crypto.Crypto_hash.Hash) : Bool) : Bool)) {
            var _f = (go._internal.crypto.Crypto__hashes._hashes[(_h : go.GoInt)] : () -> go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L130"
            if (_f != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L131"
                return _f();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L134"
        throw new go.AnyInterface(((("crypto: requested hash function #" : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_h : go.GoInt))?.__copy__() : go.GoString) + (" is unavailable" : go.GoString)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function size( _h:go._internal.crypto.Crypto_hash.Hash):go.GoInt {
        @:recv var _h:go._internal.crypto.Crypto_hash.Hash = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L117"
        if (((_h > (0u32 : go._internal.crypto.Crypto_hash.Hash) : Bool) && (_h < (20u32 : go._internal.crypto.Crypto_hash.Hash) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L118"
            return (go._internal.crypto.Crypto__digestsizes._digestSizes[(_h : go.GoInt)] : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L120"
        throw new go.AnyInterface(("crypto: Size of unknown hash function" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function string( _h:go._internal.crypto.Crypto_hash.Hash):go.GoString {
        @:recv var _h:go._internal.crypto.Crypto_hash.Hash = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L24"
        {
            final __value__ = _h;
            if (__value__ == ((1u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L26"
                return ("MD4" : go.GoString);
            } else if (__value__ == ((2u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L28"
                return ("MD5" : go.GoString);
            } else if (__value__ == ((3u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L30"
                return ("SHA-1" : go.GoString);
            } else if (__value__ == ((4u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L32"
                return ("SHA-224" : go.GoString);
            } else if (__value__ == ((5u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L34"
                return ("SHA-256" : go.GoString);
            } else if (__value__ == ((6u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L36"
                return ("SHA-384" : go.GoString);
            } else if (__value__ == ((7u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L38"
                return ("SHA-512" : go.GoString);
            } else if (__value__ == ((8u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L40"
                return ("MD5+SHA1" : go.GoString);
            } else if (__value__ == ((9u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L42"
                return ("RIPEMD-160" : go.GoString);
            } else if (__value__ == ((10u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L44"
                return ("SHA3-224" : go.GoString);
            } else if (__value__ == ((11u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L46"
                return ("SHA3-256" : go.GoString);
            } else if (__value__ == ((12u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L48"
                return ("SHA3-384" : go.GoString);
            } else if (__value__ == ((13u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L50"
                return ("SHA3-512" : go.GoString);
            } else if (__value__ == ((14u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L52"
                return ("SHA-512/224" : go.GoString);
            } else if (__value__ == ((15u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L54"
                return ("SHA-512/256" : go.GoString);
            } else if (__value__ == ((16u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L56"
                return ("BLAKE2s-256" : go.GoString);
            } else if (__value__ == ((17u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L58"
                return ("BLAKE2b-256" : go.GoString);
            } else if (__value__ == ((18u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L60"
                return ("BLAKE2b-384" : go.GoString);
            } else if (__value__ == ((19u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L62"
                return ("BLAKE2b-512" : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L64"
                return (("unknown hash value " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_h : go.GoInt))?.__copy__() : go.GoString)?.__copy__();
            };
        };
    }
    @:keep
    @:tdfield
    static public function hashFunc( _h:go._internal.crypto.Crypto_hash.Hash):go._internal.crypto.Crypto_hash.Hash {
        @:recv var _h:go._internal.crypto.Crypto_hash.Hash = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L20"
        return _h;
    }
}
