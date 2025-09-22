package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _ksRotate(_in:go.GoUInt32):go.Slice<go.GoUInt32> {
        var _out = (null : go.Slice<go.GoUInt32>);
        _out = (new go.Slice<go.GoUInt32>((16 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt32>);
        var _last = (_in : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L216"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (16 : go.GoInt) : Bool)) {
                var _left = (((_last << (((4 : go.GoUInt8) + go._internal.crypto.des.Des__ksrotations._ksRotations[(_i : go.GoInt)] : go.GoUInt8)) : go.GoUInt32)) >> (4i64 : go.GoUInt64) : go.GoUInt32);
var _right = (((_last << (4i64 : go.GoUInt64) : go.GoUInt32)) >> (((32 : go.GoUInt8) - go._internal.crypto.des.Des__ksrotations._ksRotations[(_i : go.GoInt)] : go.GoUInt8)) : go.GoUInt32);
_out[(_i : go.GoInt)] = (_left | _right : go.GoUInt32);
_last = _out[(_i : go.GoInt)];
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L223"
        return _out;
    }
