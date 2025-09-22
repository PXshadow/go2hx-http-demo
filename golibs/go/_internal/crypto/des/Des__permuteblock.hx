package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _permuteBlock(_src:go.GoUInt64, _permutation:go.Slice<go.GoUInt8>):go.GoUInt64 {
        var _block = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L88"
        if (_permutation != null) for (_position => _n in _permutation) {
            var _bit = (((_src >> _n : go.GoUInt64)) & (1i64 : go.GoUInt64) : go.GoUInt64);
            _block = (_block | ((_bit << (((((_permutation.length) - (1 : go.GoInt) : go.GoInt)) - _position : go.GoInt) : go.GoUInt) : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L92"
        return _block;
    }
