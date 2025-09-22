package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _initFeistelBox():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L96"
        for (_s => _ in go._internal.crypto.des.Des__sboxes._sBoxes.__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L97"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (4 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L98"
                    {
                        var _j = (0 : go.GoInt);
                        while ((_j < (16 : go.GoInt) : Bool)) {
                            var _f = ((go._internal.crypto.des.Des__sboxes._sBoxes[(_s : go.GoInt)][(_i : go.GoInt)][(_j : go.GoInt)] : go.GoUInt64) << (((4u32 : go.GoUInt) * (((7u32 : go.GoUInt) - (_s : go.GoUInt) : go.GoUInt)) : go.GoUInt)) : go.GoUInt64);
_f = go._internal.crypto.des.Des__permuteblock._permuteBlock(_f, (go._internal.crypto.des.Des__permutationfunction._permutationFunction.__slice__(0) : go.Slice<go.GoUInt8>));
var _row = ((((((_i & (2 : go.GoInt) : go.GoInt)) << (4i64 : go.GoUInt64) : go.GoInt)) | (_i & (1 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8);
var _col = ((_j << (1i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
var _t = (_row | _col : go.GoUInt8);
_f = (((_f << (1i64 : go.GoUInt64) : go.GoUInt64)) | ((_f >> (31i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
go._internal.crypto.des.Des__feistelbox._feistelBox[(_s : go.GoInt)][(_t : go.GoInt)] = (_f : go.GoUInt32);
                            _j++;
                        };
                    };
                    _i++;
                };
            };
        };
    }
