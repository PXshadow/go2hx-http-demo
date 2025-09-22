package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _decryptBlockGo(_xk:go.Slice<go.GoUInt32>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        _src[(15 : go.GoInt)];
        var _s0 = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_src.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _s1 = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_src.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _s2 = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_src.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _s3 = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_src.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        _s0 = (_s0 ^ (_xk[((0 : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _s1 = (_s1 ^ (_xk[((1 : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _s2 = (_s2 ^ (_xk[((2 : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _s3 = (_s3 ^ (_xk[((3 : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        var _nr = (((_xk.length) / (4 : go.GoInt) : go.GoInt) - (2 : go.GoInt) : go.GoInt);
        var _k = (4 : go.GoInt);
        var _t0:go.GoUInt32 = (0 : go.GoUInt32), _t1:go.GoUInt32 = (0 : go.GoUInt32), _t2:go.GoUInt32 = (0 : go.GoUInt32), _t3:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L108"
        {
            var _r = (0 : go.GoInt);
            while ((_r < _nr : Bool)) {
                _t0 = ((((_xk[(_k + (0 : go.GoInt) : go.GoInt)] ^ go._internal.crypto.aes.Aes__td0._td0[(((_s0 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td1._td1[(((_s3 >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td2._td2[(((_s2 >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td3._td3[((_s1 : go.GoUInt8) : go.GoInt)] : go.GoUInt32);
_t1 = ((((_xk[(_k + (1 : go.GoInt) : go.GoInt)] ^ go._internal.crypto.aes.Aes__td0._td0[(((_s1 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td1._td1[(((_s0 >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td2._td2[(((_s3 >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td3._td3[((_s2 : go.GoUInt8) : go.GoInt)] : go.GoUInt32);
_t2 = ((((_xk[(_k + (2 : go.GoInt) : go.GoInt)] ^ go._internal.crypto.aes.Aes__td0._td0[(((_s2 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td1._td1[(((_s1 >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td2._td2[(((_s0 >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td3._td3[((_s3 : go.GoUInt8) : go.GoInt)] : go.GoUInt32);
_t3 = ((((_xk[(_k + (3 : go.GoInt) : go.GoInt)] ^ go._internal.crypto.aes.Aes__td0._td0[(((_s3 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td1._td1[(((_s2 >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td2._td2[(((_s1 >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td3._td3[((_s0 : go.GoUInt8) : go.GoInt)] : go.GoUInt32);
_k = (_k + ((4 : go.GoInt)) : go.GoInt);
{
                    final __tmp__0 = _t0;
                    final __tmp__1 = _t1;
                    final __tmp__2 = _t2;
                    final __tmp__3 = _t3;
                    _s0 = @:binopAssign __tmp__0;
                    _s1 = @:binopAssign __tmp__1;
                    _s2 = @:binopAssign __tmp__2;
                    _s3 = @:binopAssign __tmp__3;
                };
                _r++;
            };
        };
        _s0 = (((((go._internal.crypto.aes.Aes__sbox1._sbox1[((_t0 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t3 >> (16i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t2 >> (8i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (go._internal.crypto.aes.Aes__sbox1._sbox1[((_t1 & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        _s1 = (((((go._internal.crypto.aes.Aes__sbox1._sbox1[((_t1 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t0 >> (16i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t3 >> (8i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (go._internal.crypto.aes.Aes__sbox1._sbox1[((_t2 & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        _s2 = (((((go._internal.crypto.aes.Aes__sbox1._sbox1[((_t2 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t1 >> (16i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t0 >> (8i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (go._internal.crypto.aes.Aes__sbox1._sbox1[((_t3 & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        _s3 = (((((go._internal.crypto.aes.Aes__sbox1._sbox1[((_t3 >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t2 >> (16i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((go._internal.crypto.aes.Aes__sbox1._sbox1[(((_t1 >> (8i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (go._internal.crypto.aes.Aes__sbox1._sbox1[((_t0 & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        _s0 = (_s0 ^ (_xk[((_k + (0 : go.GoInt) : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _s1 = (_s1 ^ (_xk[((_k + (1 : go.GoInt) : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _s2 = (_s2 ^ (_xk[((_k + (2 : go.GoInt) : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _s3 = (_s3 ^ (_xk[((_k + (3 : go.GoInt) : go.GoInt) : go.GoInt)]) : go.GoUInt32);
        _dst[(15 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L129"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_dst.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>), _s0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L130"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_dst.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _s1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L131"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_dst.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>), _s2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L132"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_dst.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>), _s3);
    }
