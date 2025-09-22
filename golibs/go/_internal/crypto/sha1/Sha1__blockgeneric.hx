package go._internal.crypto.sha1;
import go._internal.crypto.Crypto;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function _blockGeneric(_dig:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):Void {
        var _w:go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(16, 16).__setNumber32__();
        var __tv0 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(0 : go.GoInt)] : go.GoUInt32), __tv1 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(1 : go.GoInt)] : go.GoUInt32), __tv2 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(2 : go.GoInt)] : go.GoUInt32), __tv3 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(3 : go.GoInt)] : go.GoUInt32), __tv4 = ((@:checkr _dig ?? throw "null pointer dereference")._h[(4 : go.GoInt)] : go.GoUInt32);
var _h4 = __tv4, _h3 = __tv3, _h2 = __tv2, _h1 = __tv1, _h0 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L24"
        while (((_p.length) >= (64 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L27"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (16 : go.GoInt) : Bool)) {
                    var _j = (_i * (4 : go.GoInt) : go.GoInt);
_w[(_i : go.GoInt)] = (((((_p[(_j : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((_p[(_j + (1 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(_j + (2 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_p[(_j + (3 : go.GoInt) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                    _i++;
                };
            };
            var __tv0 = (_h0 : go.GoUInt32), __tv1 = (_h1 : go.GoUInt32), __tv2 = (_h2 : go.GoUInt32), __tv3 = (_h3 : go.GoUInt32), __tv4 = (_h4 : go.GoUInt32);
var _e = __tv4, _d = __tv3, _c = __tv2, _b = __tv1, _a = __tv0;
            var _i = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L38"
            while ((_i < (16 : go.GoInt) : Bool)) {
                var _f = ((_b & _c : go.GoUInt32) | (((-1 ^ _b)) & _d : go.GoUInt32) : go.GoUInt32);
var _t = ((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (5 : go.GoInt)) + _f : go.GoUInt32) + _e : go.GoUInt32) + _w[(_i & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) + (1518500249u32 : go.GoUInt32) : go.GoUInt32);
{
                    final __tmp__0 = _t;
                    final __tmp__1 = _a;
                    final __tmp__2 = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (30 : go.GoInt));
                    final __tmp__3 = _c;
                    final __tmp__4 = _d;
                    _a = @:binopAssign __tmp__0;
                    _b = @:binopAssign __tmp__1;
                    _c = @:binopAssign __tmp__2;
                    _d = @:binopAssign __tmp__3;
                    _e = @:binopAssign __tmp__4;
                };
                _i++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L43"
            while ((_i < (20 : go.GoInt) : Bool)) {
                var _tmp = (((_w[(((_i - (3 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] ^ _w[(((_i - (8 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[(((_i - (14 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[((_i) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32);
_w[(_i & (15 : go.GoInt) : go.GoInt)] = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_tmp, (1 : go.GoInt));
var _f = ((_b & _c : go.GoUInt32) | (((-1 ^ _b)) & _d : go.GoUInt32) : go.GoUInt32);
var _t = ((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (5 : go.GoInt)) + _f : go.GoUInt32) + _e : go.GoUInt32) + _w[(_i & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) + (1518500249u32 : go.GoUInt32) : go.GoUInt32);
{
                    final __tmp__0 = _t;
                    final __tmp__1 = _a;
                    final __tmp__2 = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (30 : go.GoInt));
                    final __tmp__3 = _c;
                    final __tmp__4 = _d;
                    _a = @:binopAssign __tmp__0;
                    _b = @:binopAssign __tmp__1;
                    _c = @:binopAssign __tmp__2;
                    _d = @:binopAssign __tmp__3;
                    _e = @:binopAssign __tmp__4;
                };
                _i++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L51"
            while ((_i < (40 : go.GoInt) : Bool)) {
                var _tmp = (((_w[(((_i - (3 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] ^ _w[(((_i - (8 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[(((_i - (14 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[((_i) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32);
_w[(_i & (15 : go.GoInt) : go.GoInt)] = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_tmp, (1 : go.GoInt));
var _f = ((_b ^ _c : go.GoUInt32) ^ _d : go.GoUInt32);
var _t = ((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (5 : go.GoInt)) + _f : go.GoUInt32) + _e : go.GoUInt32) + _w[(_i & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) + (1859775393u32 : go.GoUInt32) : go.GoUInt32);
{
                    final __tmp__0 = _t;
                    final __tmp__1 = _a;
                    final __tmp__2 = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (30 : go.GoInt));
                    final __tmp__3 = _c;
                    final __tmp__4 = _d;
                    _a = @:binopAssign __tmp__0;
                    _b = @:binopAssign __tmp__1;
                    _c = @:binopAssign __tmp__2;
                    _d = @:binopAssign __tmp__3;
                    _e = @:binopAssign __tmp__4;
                };
                _i++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L58"
            while ((_i < (60 : go.GoInt) : Bool)) {
                var _tmp = (((_w[(((_i - (3 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] ^ _w[(((_i - (8 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[(((_i - (14 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[((_i) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32);
_w[(_i & (15 : go.GoInt) : go.GoInt)] = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_tmp, (1 : go.GoInt));
var _f = (((((_b | _c : go.GoUInt32)) & _d : go.GoUInt32)) | ((_b & _c : go.GoUInt32)) : go.GoUInt32);
var _t = ((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (5 : go.GoInt)) + _f : go.GoUInt32) + _e : go.GoUInt32) + _w[(_i & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) + (-1894007588u32 : go.GoUInt32) : go.GoUInt32);
{
                    final __tmp__0 = _t;
                    final __tmp__1 = _a;
                    final __tmp__2 = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (30 : go.GoInt));
                    final __tmp__3 = _c;
                    final __tmp__4 = _d;
                    _a = @:binopAssign __tmp__0;
                    _b = @:binopAssign __tmp__1;
                    _c = @:binopAssign __tmp__2;
                    _d = @:binopAssign __tmp__3;
                    _e = @:binopAssign __tmp__4;
                };
                _i++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1block.go#L65"
            while ((_i < (80 : go.GoInt) : Bool)) {
                var _tmp = (((_w[(((_i - (3 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] ^ _w[(((_i - (8 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[(((_i - (14 : go.GoInt) : go.GoInt)) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) ^ _w[((_i) & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32);
_w[(_i & (15 : go.GoInt) : go.GoInt)] = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_tmp, (1 : go.GoInt));
var _f = ((_b ^ _c : go.GoUInt32) ^ _d : go.GoUInt32);
var _t = ((((go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_a, (5 : go.GoInt)) + _f : go.GoUInt32) + _e : go.GoUInt32) + _w[(_i & (15 : go.GoInt) : go.GoInt)] : go.GoUInt32) + (-899497514u32 : go.GoUInt32) : go.GoUInt32);
{
                    final __tmp__0 = _t;
                    final __tmp__1 = _a;
                    final __tmp__2 = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (30 : go.GoInt));
                    final __tmp__3 = _c;
                    final __tmp__4 = _d;
                    _a = @:binopAssign __tmp__0;
                    _b = @:binopAssign __tmp__1;
                    _c = @:binopAssign __tmp__2;
                    _d = @:binopAssign __tmp__3;
                    _e = @:binopAssign __tmp__4;
                };
                _i++;
            };
            _h0 = (_h0 + (_a) : go.GoUInt32);
            _h1 = (_h1 + (_b) : go.GoUInt32);
            _h2 = (_h2 + (_c) : go.GoUInt32);
            _h3 = (_h3 + (_d) : go.GoUInt32);
            _h4 = (_h4 + (_e) : go.GoUInt32);
            _p = (_p.__slice__((64 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        {
            final __tmp__0 = _h0;
            final __tmp__1 = _h1;
            final __tmp__2 = _h2;
            final __tmp__3 = _h3;
            final __tmp__4 = _h4;
            final __tmp__5 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__6 = (0 : go.GoInt);
            final __tmp__7 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__8 = (1 : go.GoInt);
            final __tmp__9 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__10 = (2 : go.GoInt);
            final __tmp__11 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__12 = (3 : go.GoInt);
            final __tmp__13 = (@:checkr _dig ?? throw "null pointer dereference")._h;
            final __tmp__14 = (4 : go.GoInt);
            __tmp__5[__tmp__6] = @:binopAssign __tmp__0;
            __tmp__7[__tmp__8] = @:binopAssign __tmp__1;
            __tmp__9[__tmp__10] = @:binopAssign __tmp__2;
            __tmp__11[__tmp__12] = @:binopAssign __tmp__3;
            __tmp__13[__tmp__14] = @:binopAssign __tmp__4;
        };
    }
