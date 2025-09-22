package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _feistel(_l:go.GoUInt32, _r:go.GoUInt32, _k0:go.GoUInt64, _k1:go.GoUInt64):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        var _lout = (0 : go.GoUInt32), _rout = (0 : go.GoUInt32);
        var _t:go.GoUInt32 = (0 : go.GoUInt32);
        _t = (_r ^ ((_k0 >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        _l = (_l ^ ((((go._internal.crypto.des.Des__feistelbox._feistelBox[(7 : go.GoInt)][((_t & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(5 : go.GoInt)][((((_t >> (8i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(3 : go.GoInt)][((((_t >> (16i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(1 : go.GoInt)][((((_t >> (24i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
        _t = (((((_r << (28i64 : go.GoUInt64) : go.GoUInt32)) | ((_r >> (4i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32)) ^ (_k0 : go.GoUInt32) : go.GoUInt32);
        _l = (_l ^ ((((go._internal.crypto.des.Des__feistelbox._feistelBox[(6 : go.GoInt)][(((_t) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(4 : go.GoInt)][((((_t >> (8i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(2 : go.GoInt)][((((_t >> (16i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(0 : go.GoInt)][((((_t >> (24i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
        _t = (_l ^ ((_k1 >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        _r = (_r ^ ((((go._internal.crypto.des.Des__feistelbox._feistelBox[(7 : go.GoInt)][((_t & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(5 : go.GoInt)][((((_t >> (8i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(3 : go.GoInt)][((((_t >> (16i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(1 : go.GoInt)][((((_t >> (24i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
        _t = (((((_l << (28i64 : go.GoUInt64) : go.GoUInt32)) | ((_l >> (4i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32)) ^ (_k1 : go.GoUInt32) : go.GoUInt32);
        _r = (_r ^ ((((go._internal.crypto.des.Des__feistelbox._feistelBox[(6 : go.GoInt)][(((_t) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(4 : go.GoInt)][((((_t >> (8i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(2 : go.GoInt)][((((_t >> (16i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.des.Des__feistelbox._feistelBox[(0 : go.GoInt)][((((_t >> (24i64 : go.GoUInt64) : go.GoUInt32)) & (63u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L77"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } = { _0 : _l, _1 : _r };
            _lout = __tmp__._0;
            _rout = __tmp__._1;
            __tmp__;
        };
    }
