package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _permuteInitialBlock(_block:go.GoUInt64):go.GoUInt64 {
        var _b1 = (_block >> (48i64 : go.GoUInt64) : go.GoUInt64);
        var _b2 = (_block << (48i64 : go.GoUInt64) : go.GoUInt64);
        _block = (_block ^ ((((_b1 ^ _b2 : go.GoUInt64) ^ (_b1 << (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) ^ (_b2 >> (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _b1 = ((_block >> (32i64 : go.GoUInt64) : go.GoUInt64) & (16711935i64 : go.GoUInt64) : go.GoUInt64);
        _b2 = ((_block & (4278255360i64 : go.GoUInt64) : go.GoUInt64));
        _block = (_block ^ (((((_b1 << (32i64 : go.GoUInt64) : go.GoUInt64) ^ _b2 : go.GoUInt64) ^ (_b1 << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) ^ (_b2 << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _b1 = (_block & (1085086035472220160i64 : go.GoUInt64) : go.GoUInt64);
        _b2 = (_block & (264913582878960i64 : go.GoUInt64) : go.GoUInt64);
        _block = (_block ^ ((((_b1 ^ _b2 : go.GoUInt64) ^ (_b1 >> (12i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) ^ (_b2 << (12i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _b1 = (_block & (3674993371882992384i64 : go.GoUInt64) : go.GoUInt64);
        _b2 = (_block & (57421771435671756i64 : go.GoUInt64) : go.GoUInt64);
        _block = (_block ^ ((((_b1 ^ _b2 : go.GoUInt64) ^ (_b1 >> (6i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) ^ (_b2 << (6i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _b1 = (_block & (-6148914692668172971i64 : go.GoUInt64) : go.GoUInt64);
        _block = (_block ^ (((_b1 ^ (_b1 >> (33i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) ^ (_b1 << (33i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L182"
        return _block;
    }
