package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _siftDown(_data:go._internal.sort.Sort_interface.Interface, _lo:go.GoInt, _hi:go.GoInt, _first:go.GoInt):Void {
        var _root = (_lo : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L22"
        while (true) {
            var _child = (((2 : go.GoInt) * _root : go.GoInt) + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L24"
            if ((_child >= _hi : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L25"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L27"
            if ((((_child + (1 : go.GoInt) : go.GoInt) < _hi : Bool) && _data.less((_first + _child : go.GoInt), ((_first + _child : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L28"
                _child++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L30"
            if (!_data.less((_first + _root : go.GoInt), (_first + _child : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L31"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L33"
            _data.swap((_first + _root : go.GoInt), (_first + _child : go.GoInt));
            _root = _child;
        };
    }
