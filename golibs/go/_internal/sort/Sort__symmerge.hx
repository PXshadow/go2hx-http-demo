package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _symMerge(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _m:go.GoInt, _b:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L382"
        if ((_m - _a : go.GoInt) == ((1 : go.GoInt))) {
            var _i = (_m : go.GoInt);
            var _j = (_b : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L388"
            while ((_i < _j : Bool)) {
                var _h = ((((_i + _j : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L390"
                if (_data.less(_h, _a)) {
                    _i = (_h + (1 : go.GoInt) : go.GoInt);
                } else {
                    _j = _h;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L397"
            {
                var _k = (_a : go.GoInt);
                while ((_k < (_i - (1 : go.GoInt) : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L398"
                    _data.swap(_k, (_k + (1 : go.GoInt) : go.GoInt));
                    _k++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L400"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L406"
        if ((_b - _m : go.GoInt) == ((1 : go.GoInt))) {
            var _i = (_a : go.GoInt);
            var _j = (_m : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L412"
            while ((_i < _j : Bool)) {
                var _h = ((((_i + _j : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L414"
                if (!_data.less(_m, _h)) {
                    _i = (_h + (1 : go.GoInt) : go.GoInt);
                } else {
                    _j = _h;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L421"
            {
                var _k = (_m : go.GoInt);
                while ((_k > _i : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L422"
                    _data.swap(_k, (_k - (1 : go.GoInt) : go.GoInt));
                    _k--;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L424"
            return;
        };
        var _mid = ((((_a + _b : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
        var _n = (_mid + _m : go.GoInt);
        var _start:go.GoInt = (0 : go.GoInt), _r:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L430"
        if ((_m > _mid : Bool)) {
            _start = (_n - _b : go.GoInt);
            _r = _mid;
        } else {
            _start = _a;
            _r = _m;
        };
        var _p = (_n - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L439"
        while ((_start < _r : Bool)) {
            var _c = ((((_start + _r : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L441"
            if (!_data.less((_p - _c : go.GoInt), _c)) {
                _start = (_c + (1 : go.GoInt) : go.GoInt);
            } else {
                _r = _c;
            };
        };
        var _end = (_n - _start : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L449"
        if (((_start < _m : Bool) && (_m < _end : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L450"
            go._internal.sort.Sort__rotate._rotate(_data, _start, _m, _end);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L452"
        if (((_a < _start : Bool) && (_start < _mid : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L453"
            go._internal.sort.Sort__symmerge._symMerge(_data, _a, _start, _mid);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L455"
        if (((_mid < _end : Bool) && (_end < _b : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L456"
            go._internal.sort.Sort__symmerge._symMerge(_data, _mid, _end, _b);
        };
    }
