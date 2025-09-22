package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
function _blockGeneric(_dig:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):Void {
        var _w:go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(80, 80).__setNumber64__();
        var __tv0 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(0 : go.GoInt)] : go.GoUInt64), __tv1 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(1 : go.GoInt)] : go.GoUInt64), __tv2 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(2 : go.GoInt)] : go.GoUInt64), __tv3 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(3 : go.GoInt)] : go.GoUInt64), __tv4 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(4 : go.GoInt)] : go.GoUInt64), __tv5 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(5 : go.GoInt)] : go.GoUInt64), __tv6 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(6 : go.GoInt)] : go.GoUInt64), __tv7 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(7 : go.GoInt)] : go.GoUInt64);
var _h7 = __tv7, _h6 = __tv6, _h5 = __tv5, _h4 = __tv4, _h3 = __tv3, _h2 = __tv2, _h1 = __tv1, _h0 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512block.go#L99"
        while (((_p.length) >= (128 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512block.go#L100"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (16 : go.GoInt) : Bool)) {
                    var _j = (_i * (8 : go.GoInt) : go.GoInt);
_w[(_i : go.GoInt)] = (((((((((_p[(_j : go.GoInt)] : go.GoUInt64) << (56i64 : go.GoUInt64) : go.GoUInt64) | ((_p[(_j + (1 : go.GoInt) : go.GoInt)] : go.GoUInt64) << (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_p[(_j + (2 : go.GoInt) : go.GoInt)] : go.GoUInt64) << (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_p[(_j + (3 : go.GoInt) : go.GoInt)] : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_p[(_j + (4 : go.GoInt) : go.GoInt)] : go.GoUInt64) << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_p[(_j + (5 : go.GoInt) : go.GoInt)] : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_p[(_j + (6 : go.GoInt) : go.GoInt)] : go.GoUInt64) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (_p[(_j + (7 : go.GoInt) : go.GoInt)] : go.GoUInt64) : go.GoUInt64);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512block.go#L105"
            {
                var _i = (16 : go.GoInt);
                while ((_i < (80 : go.GoInt) : Bool)) {
                    var _v1 = (_w[(_i - (2 : go.GoInt) : go.GoInt)] : go.GoUInt64);
var _t1 = ((go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_v1, (-19 : go.GoInt)) ^ go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_v1, (-61 : go.GoInt)) : go.GoUInt64) ^ ((_v1 >> (6i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
var _v2 = (_w[(_i - (15 : go.GoInt) : go.GoInt)] : go.GoUInt64);
var _t2 = ((go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_v2, (-1 : go.GoInt)) ^ go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_v2, (-8 : go.GoInt)) : go.GoUInt64) ^ ((_v2 >> (7i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
_w[(_i : go.GoInt)] = (((_t1 + _w[(_i - (7 : go.GoInt) : go.GoInt)] : go.GoUInt64) + _t2 : go.GoUInt64) + _w[(_i - (16 : go.GoInt) : go.GoInt)] : go.GoUInt64);
                    _i++;
                };
            };
            var __tv0 = (_h0 : go.GoUInt64), __tv1 = (_h1 : go.GoUInt64), __tv2 = (_h2 : go.GoUInt64), __tv3 = (_h3 : go.GoUInt64), __tv4 = (_h4 : go.GoUInt64), __tv5 = (_h5 : go.GoUInt64), __tv6 = (_h6 : go.GoUInt64), __tv7 = (_h7 : go.GoUInt64);
var _h = __tv7, _g = __tv6, _f = __tv5, _e = __tv4, _d = __tv3, _c = __tv2, _b = __tv1, _a = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512block.go#L116"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (80 : go.GoInt) : Bool)) {
                    var _t1 = ((((_h + (((go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_e, (-14 : go.GoInt)) ^ go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_e, (-18 : go.GoInt)) : go.GoUInt64) ^ go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_e, (-41 : go.GoInt)) : go.GoUInt64)) : go.GoUInt64) + ((((_e & _f : go.GoUInt64)) ^ (((-1 ^ _e) & _g : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64) + go._internal.crypto.sha512.Sha512___k.__K[(_i : go.GoInt)] : go.GoUInt64) + _w[(_i : go.GoInt)] : go.GoUInt64);
var _t2 = ((((go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_a, (-28 : go.GoInt)) ^ go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_a, (-34 : go.GoInt)) : go.GoUInt64) ^ go._internal.math.bits.Bits_rotateleft64.rotateLeft64(_a, (-39 : go.GoInt)) : go.GoUInt64)) + (((((_a & _b : go.GoUInt64)) ^ ((_a & _c : go.GoUInt64)) : go.GoUInt64) ^ ((_b & _c : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64);
_h = _g;
_g = _f;
_f = _e;
_e = (_d + _t1 : go.GoUInt64);
_d = _c;
_c = _b;
_b = _a;
_a = (_t1 + _t2 : go.GoUInt64);
                    _i++;
                };
            };
            _h0 = (_h0 + (_a) : go.GoUInt64);
            _h1 = (_h1 + (_b) : go.GoUInt64);
            _h2 = (_h2 + (_c) : go.GoUInt64);
            _h3 = (_h3 + (_d) : go.GoUInt64);
            _h4 = (_h4 + (_e) : go.GoUInt64);
            _h5 = (_h5 + (_f) : go.GoUInt64);
            _h6 = (_h6 + (_g) : go.GoUInt64);
            _h7 = (_h7 + (_h) : go.GoUInt64);
            _p = (_p.__slice__((128 : go.GoInt)) : go.Slice<go.GoUInt8>);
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
