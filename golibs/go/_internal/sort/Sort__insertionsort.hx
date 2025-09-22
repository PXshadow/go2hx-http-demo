package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _insertionSort(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L11"
        {
            var _i = (_a + (1 : go.GoInt) : go.GoInt);
            while ((_i < _b : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L12"
                {
                    var _j = (_i : go.GoInt);
                    while (((_j > _a : Bool) && _data.less(_j, (_j - (1 : go.GoInt) : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L13"
                        _data.swap(_j, (_j - (1 : go.GoInt) : go.GoInt));
                        _j--;
                    };
                };
                _i++;
            };
        };
    }
