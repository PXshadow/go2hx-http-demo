package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function _writeVarint(_buf:go.Slice<go.GoUInt8>, _n:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L646"
        {
            var _i = (0 : go.GoInt);
            while (true) {
                var _b = ((_n & (127 : go.GoInt) : go.GoInt) : go.GoUInt8);
_n = (_n >> ((7i64 : go.GoUInt64)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L649"
                if (_n == ((0 : go.GoInt))) {
                    _buf[(_i : go.GoInt)] = _b;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L651"
                    return (_i + (1 : go.GoInt) : go.GoInt);
                };
_buf[(_i : go.GoInt)] = (_b | (128 : go.GoUInt8) : go.GoUInt8);
                _i++;
            };
        };
    }
