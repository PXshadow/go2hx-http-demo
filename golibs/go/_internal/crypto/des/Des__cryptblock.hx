package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _cryptBlock(_subkeys:go.Slice<go.GoUInt64>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _decrypt:Bool):Void {
        var _b = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_src) : go.GoUInt64);
        _b = go._internal.crypto.des.Des__permuteinitialblock._permuteInitialBlock(_b);
        var __tv0 = ((_b >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32), __tv1 = (_b : go.GoUInt32);
var _right = __tv1, _left = __tv0;
        _left = (((_left << (1i64 : go.GoUInt64) : go.GoUInt32)) | ((_left >> (31i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        _right = (((_right << (1i64 : go.GoUInt64) : go.GoUInt32)) | ((_right >> (31i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L20"
        if (_decrypt) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L21"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (8 : go.GoInt) : Bool)) {
                    {
                        var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_left, _right, _subkeys[((15 : go.GoInt) - ((2 : go.GoInt) * _i : go.GoInt) : go.GoInt)], _subkeys[((15 : go.GoInt) - ((((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.GoInt)]);
                        _left = @:tmpset0 __tmp__._0;
                        _right = @:tmpset0 __tmp__._1;
                    };
                    _i++;
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L25"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (8 : go.GoInt) : Bool)) {
                    {
                        var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_left, _right, _subkeys[((2 : go.GoInt) * _i : go.GoInt)], _subkeys[(((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)]);
                        _left = @:tmpset0 __tmp__._0;
                        _right = @:tmpset0 __tmp__._1;
                    };
                    _i++;
                };
            };
        };
        _left = (((_left << (31i64 : go.GoUInt64) : go.GoUInt32)) | ((_left >> (1i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        _right = (((_right << (31i64 : go.GoUInt64) : go.GoUInt32)) | ((_right >> (1i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        var _preOutput = ((((_right : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64)) | (_left : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L35"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64(_dst, go._internal.crypto.des.Des__permutefinalblock._permuteFinalBlock(_preOutput));
    }
