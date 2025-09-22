package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
function _newUnauthenticatedCipher(_c:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>, _key:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L81"
        if ((_key.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L82"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("chacha20: wrong key size" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L84"
        if ((_nonce.length) == ((24 : go.GoInt))) {
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20_hchacha20.hChaCha20(_key, (_nonce.__slice__((0 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>));
                _key = @:tmpset0 __tmp__._0;
            };
            var _cNonce = (new go.Slice<go.GoUInt8>((12 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L90"
            (_cNonce.__slice__((4 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((_nonce.__slice__((16 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>));
            _nonce = _cNonce;
        } else if ((_nonce.length) != ((12 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L93"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("chacha20: wrong nonce size" : go.GoString)) };
        };
        {
            final __tmp__0 = (_key.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>);
            final __tmp__1 = (_nonce.__slice__(0, (12 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _key = @:binopAssign __tmp__0;
            _nonce = @:binopAssign __tmp__1;
        };
        (@:checkr _c ?? throw "null pointer dereference")._key = (new go.GoArray<go.GoUInt32>(8, 8, ...[go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((16 : go.GoInt), (20 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((20 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((24 : go.GoInt), (28 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((28 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>))]).__setNumber32__() : go.GoArray<go.GoUInt32>)?.__copy__();
        (@:checkr _c ?? throw "null pointer dereference")._nonce = (new go.GoArray<go.GoUInt32>(3, 3, ...[go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>))]).__setNumber32__() : go.GoArray<go.GoUInt32>)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L112"
        return { _0 : _c, _1 : (null : go.Error) };
    }
