package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
function _hChaCha20(_out:go.Slice<go.GoUInt8>, _key:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L353"
        if ((_key.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L354"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("chacha20: wrong HChaCha20 key size" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L356"
        if ((_nonce.length) != ((16 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L357"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("chacha20: wrong HChaCha20 nonce size" : go.GoString)) };
        };
        var __tv0 = (1634760805u32 : go.GoUInt32), __tv1 = (857760878u32 : go.GoUInt32), __tv2 = (2036477234u32 : go.GoUInt32), __tv3 = (1797285236u32 : go.GoUInt32);
var _x3 = __tv3, _x2 = __tv2, _x1 = __tv1, _x0 = __tv0;
        var _x4 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x5 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x6 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x7 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x8 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((16 : go.GoInt), (20 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x9 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((20 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x10 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((24 : go.GoInt), (28 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x11 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_key.__slice__((28 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x12 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x13 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x14 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _x15 = (go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32((_nonce.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L374"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (10 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x0, _x4, _x8, _x12);
                    _x0 = @:tmpset0 __tmp__._0;
                    _x4 = @:tmpset0 __tmp__._1;
                    _x8 = @:tmpset0 __tmp__._2;
                    _x12 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x1, _x5, _x9, _x13);
                    _x1 = @:tmpset0 __tmp__._0;
                    _x5 = @:tmpset0 __tmp__._1;
                    _x9 = @:tmpset0 __tmp__._2;
                    _x13 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x2, _x6, _x10, _x14);
                    _x2 = @:tmpset0 __tmp__._0;
                    _x6 = @:tmpset0 __tmp__._1;
                    _x10 = @:tmpset0 __tmp__._2;
                    _x14 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x3, _x7, _x11, _x15);
                    _x3 = @:tmpset0 __tmp__._0;
                    _x7 = @:tmpset0 __tmp__._1;
                    _x11 = @:tmpset0 __tmp__._2;
                    _x15 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x0, _x5, _x10, _x15);
                    _x0 = @:tmpset0 __tmp__._0;
                    _x5 = @:tmpset0 __tmp__._1;
                    _x10 = @:tmpset0 __tmp__._2;
                    _x15 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x1, _x6, _x11, _x12);
                    _x1 = @:tmpset0 __tmp__._0;
                    _x6 = @:tmpset0 __tmp__._1;
                    _x11 = @:tmpset0 __tmp__._2;
                    _x12 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x2, _x7, _x8, _x13);
                    _x2 = @:tmpset0 __tmp__._0;
                    _x7 = @:tmpset0 __tmp__._1;
                    _x8 = @:tmpset0 __tmp__._2;
                    _x13 = @:tmpset0 __tmp__._3;
                };
{
                    var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x3, _x4, _x9, _x14);
                    _x3 = @:tmpset0 __tmp__._0;
                    _x4 = @:tmpset0 __tmp__._1;
                    _x9 = @:tmpset0 __tmp__._2;
                    _x14 = @:tmpset0 __tmp__._3;
                };
                _i++;
            };
        };
        _out[(31 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L389"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>), _x0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L390"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _x1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L391"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>), _x2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L392"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>), _x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L393"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((16 : go.GoInt), (20 : go.GoInt)) : go.Slice<go.GoUInt8>), _x12);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L394"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((20 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>), _x13);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L395"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((24 : go.GoInt), (28 : go.GoInt)) : go.Slice<go.GoUInt8>), _x14);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L396"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_out.__slice__((28 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>), _x15);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L397"
        return { _0 : _out, _1 : (null : go.Error) };
    }
