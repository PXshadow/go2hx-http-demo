package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _breakPatterns(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt):Void {
        var _length = (_b - _a : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L242"
        if ((_length >= (8 : go.GoInt) : Bool)) {
            var _random = (_length : go._internal.sort.Sort_t_xorshift.T_xorshift);
            var _modulus = (go._internal.sort.Sort__nextpoweroftwo._nextPowerOfTwo(_length) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L246"
            {
                var _idx = ((_a + (((_length / (4 : go.GoInt) : go.GoInt)) * (2 : go.GoInt) : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt);
                while ((_idx <= ((_a + (((_length / (4 : go.GoInt) : go.GoInt)) * (2 : go.GoInt) : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt) : Bool)) {
                    var _other = ((((go.Go.pointer(_random) : go._internal.sort.Sort_t_xorshiftpointer.T_xorshiftPointer).next() : go.GoUInt) & ((_modulus - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L248"
                    if ((_other >= _length : Bool)) {
                        _other = (_other - (_length) : go.GoInt);
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L251"
                    _data.swap(_idx, (_a + _other : go.GoInt));
                    _idx++;
                };
            };
        };
    }
