package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _reverseRange(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt):Void {
        var _i = (_a : go.GoInt);
        var _j = (_b - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L322"
        while ((_i < _j : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L323"
            _data.swap(_i, _j);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L324"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L325"
            _j--;
        };
    }
