package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _partitionEqual(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt, _pivot:go.GoInt):go.GoInt {
        var _newpivot = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L174"
        _data.swap(_a, _pivot);
        var __tv0 = (_a + (1 : go.GoInt) : go.GoInt), __tv1 = (_b - (1 : go.GoInt) : go.GoInt);
var _j = __tv1, _i = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L177"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L178"
            while (((_i <= _j : Bool) && !_data.less(_a, _i) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L179"
                _i++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L181"
            while (((_i <= _j : Bool) && _data.less(_a, _j) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L182"
                _j--;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L184"
            if ((_i > _j : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L185"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L187"
            _data.swap(_i, _j);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L188"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L189"
            _j--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L191"
        return _newpivot = _i;
    }
