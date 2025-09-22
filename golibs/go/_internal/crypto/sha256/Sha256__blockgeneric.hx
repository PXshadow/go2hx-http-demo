package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function _blockGeneric(_dig:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):Void {
        var _w:go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(64, 64).__setNumber32__();
        var __tv0 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(0 : go.GoInt)] : go.GoUInt32), __tv1 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(1 : go.GoInt)] : go.GoUInt32), __tv2 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(2 : go.GoInt)] : go.GoUInt32), __tv3 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(3 : go.GoInt)] : go.GoUInt32), __tv4 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(4 : go.GoInt)] : go.GoUInt32), __tv5 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(5 : go.GoInt)] : go.GoUInt32), __tv6 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(6 : go.GoInt)] : go.GoUInt32), __tv7 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(7 : go.GoInt)] : go.GoUInt32);
var _h7 = __tv7, _h6 = __tv6, _h5 = __tv5, _h4 = __tv4, _h3 = __tv3, _h2 = __tv2, _h1 = __tv1, _h0 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256block.go#L83"
        while (((_p.length) >= (64 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256block.go#L86"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (16 : go.GoInt) : Bool)) {
                    var _j = (_i * (4 : go.GoInt) : go.GoInt);
_w[(_i : go.GoInt)] = (((((_p[(_j : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((_p[(_j + (1 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(_j + (2 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_p[(_j + (3 : go.GoInt) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256block.go#L90"
            {
                var _i = (16 : go.GoInt);
                while ((_i < (64 : go.GoInt) : Bool)) {
                    var _v1 = (_w[(_i - (2 : go.GoInt) : go.GoInt)] : go.GoUInt32);
var _t1 = (((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_v1, (-17 : go.GoInt))) ^ (go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_v1, (-19 : go.GoInt))) : go.GoUInt32) ^ ((_v1 >> (10i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
var _v2 = (_w[(_i - (15 : go.GoInt) : go.GoInt)] : go.GoUInt32);
var _t2 = (((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_v2, (-7 : go.GoInt))) ^ (go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_v2, (-18 : go.GoInt))) : go.GoUInt32) ^ ((_v2 >> (3i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
_w[(_i : go.GoInt)] = (((_t1 + _w[(_i - (7 : go.GoInt) : go.GoInt)] : go.GoUInt32) + _t2 : go.GoUInt32) + _w[(_i - (16 : go.GoInt) : go.GoInt)] : go.GoUInt32);
                    _i++;
                };
            };
            var __tv0 = (_h0 : go.GoUInt32), __tv1 = (_h1 : go.GoUInt32), __tv2 = (_h2 : go.GoUInt32), __tv3 = (_h3 : go.GoUInt32), __tv4 = (_h4 : go.GoUInt32), __tv5 = (_h5 : go.GoUInt32), __tv6 = (_h6 : go.GoUInt32), __tv7 = (_h7 : go.GoUInt32);
var _h = __tv7, _g = __tv6, _f = __tv5, _e = __tv4, _d = __tv3, _c = __tv2, _b = __tv1, _a = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256block.go#L100"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (64 : go.GoInt) : Bool)) {
                    var _t1 = ((((_h + ((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_e, (-6 : go.GoInt))) ^ (go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_e, (-11 : go.GoInt))) : go.GoUInt32) ^ (go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_e, (-25 : go.GoInt))) : go.GoUInt32)) : go.GoUInt32) + ((((_e & _f : go.GoUInt32)) ^ (((-1 ^ _e) & _g : go.GoUInt32)) : go.GoUInt32)) : go.GoUInt32) + go._internal.crypto.sha256.Sha256___k.__K[(_i : go.GoInt)] : go.GoUInt32) + _w[(_i : go.GoInt)] : go.GoUInt32);
var _t2 = (((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (-2 : go.GoInt))) ^ (go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (-13 : go.GoInt))) : go.GoUInt32) ^ (go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (-22 : go.GoInt))) : go.GoUInt32)) + (((((_a & _b : go.GoUInt32)) ^ ((_a & _c : go.GoUInt32)) : go.GoUInt32) ^ ((_b & _c : go.GoUInt32)) : go.GoUInt32)) : go.GoUInt32);
_h = _g;
_g = _f;
_f = _e;
_e = (_d + _t1 : go.GoUInt32);
_d = _c;
_c = _b;
_b = _a;
_a = (_t1 + _t2 : go.GoUInt32);
                    _i++;
                };
            };
            _h0 = (_h0 + (_a) : go.GoUInt32);
            _h1 = (_h1 + (_b) : go.GoUInt32);
            _h2 = (_h2 + (_c) : go.GoUInt32);
            _h3 = (_h3 + (_d) : go.GoUInt32);
            _h4 = (_h4 + (_e) : go.GoUInt32);
            _h5 = (_h5 + (_f) : go.GoUInt32);
            _h6 = (_h6 + (_g) : go.GoUInt32);
            _h7 = (_h7 + (_h) : go.GoUInt32);
            _p = (_p.__slice__((64 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        {
            final __tmp__0 = _h0;
            final __tmp__1 = _h1;
            final __tmp__2 = _h2;
            final __tmp__3 = _h3;
            final __tmp__4 = _h4;
            final __tmp__5 = _h5;
            final __tmp__6 = _h6;
            final __tmp__7 = _h7;
            final __tmp__8 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__9 = (0 : go.GoInt);
            final __tmp__10 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__11 = (1 : go.GoInt);
            final __tmp__12 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__13 = (2 : go.GoInt);
            final __tmp__14 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__15 = (3 : go.GoInt);
            final __tmp__16 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__17 = (4 : go.GoInt);
            final __tmp__18 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__19 = (5 : go.GoInt);
            final __tmp__20 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__21 = (6 : go.GoInt);
            final __tmp__22 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__23 = (7 : go.GoInt);
            __tmp__8[__tmp__9] = @:binopAssign __tmp__0;
            __tmp__10[__tmp__11] = @:binopAssign __tmp__1;
            __tmp__12[__tmp__13] = @:binopAssign __tmp__2;
            __tmp__14[__tmp__15] = @:binopAssign __tmp__3;
            __tmp__16[__tmp__17] = @:binopAssign __tmp__4;
            __tmp__18[__tmp__19] = @:binopAssign __tmp__5;
            __tmp__20[__tmp__21] = @:binopAssign __tmp__6;
            __tmp__22[__tmp__23] = @:binopAssign __tmp__7;
        };
    }
