package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _partialInsertionSort(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt):Bool {
        {};
        var _i = (_a + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L201"
        {
            var _j = (0 : go.GoInt);
            while ((_j < (5 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L202"
                while (((_i < _b : Bool) && !_data.less(_i, (_i - (1 : go.GoInt) : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L203"
                    _i++;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L206"
                if (_i == (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L207"
                    return true;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L210"
                if (((_b - _a : go.GoInt) < (50 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L211"
                    return false;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L214"
                _data.swap(_i, (_i - (1 : go.GoInt) : go.GoInt));
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L217"
                if (((_i - _a : go.GoInt) >= (2 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L218"
                    {
                        var _j = (_i - (1 : go.GoInt) : go.GoInt);
                        while ((_j >= (1 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L219"
                            if (!_data.less(_j, (_j - (1 : go.GoInt) : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L220"
                                break;
                            };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L222"
                            _data.swap(_j, (_j - (1 : go.GoInt) : go.GoInt));
                            _j--;
                        };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L226"
                if (((_b - _i : go.GoInt) >= (2 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L227"
                    {
                        var _j = (_i + (1 : go.GoInt) : go.GoInt);
                        while ((_j < _b : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L228"
                            if (!_data.less(_j, (_j - (1 : go.GoInt) : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L229"
                                break;
                            };
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L231"
                            _data.swap(_j, (_j - (1 : go.GoInt) : go.GoInt));
                            _j++;
                        };
                    };
                };
                _j++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L235"
        return false;
    }
