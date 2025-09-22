package go._internal.unicode;
function simpleFold(_r:go.GoInt32):go.GoInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L341"
        if (((_r < (0 : go.GoInt32) : Bool) || (_r > (1114111 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L342"
            return _r;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L345"
        if (((_r : go.GoInt) < (go._internal.unicode.Unicode__asciifold._asciiFold.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L346"
            return (go._internal.unicode.Unicode__asciifold._asciiFold[(_r : go.GoInt)] : go.GoInt32);
        };
        var _lo = (0 : go.GoInt);
        var _hi = (go._internal.unicode.Unicode__caseorbit._caseOrbit.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L352"
        while ((_lo < _hi : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoInt)) / (2 : go.GoInt) : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L354"
            if (((go._internal.unicode.Unicode__caseorbit._caseOrbit[(_m : go.GoInt)].from : go.GoInt32) < _r : Bool)) {
                _lo = (_m + (1 : go.GoInt) : go.GoInt);
            } else {
                _hi = _m;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L360"
        if (((_lo < (go._internal.unicode.Unicode__caseorbit._caseOrbit.length) : Bool) && ((go._internal.unicode.Unicode__caseorbit._caseOrbit[(_lo : go.GoInt)].from : go.GoInt32) == _r) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L361"
            return (go._internal.unicode.Unicode__caseorbit._caseOrbit[(_lo : go.GoInt)].to : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L367"
        {
            var _l = (go._internal.unicode.Unicode_tolower.toLower(_r) : go.GoInt32);
            if (_l != (_r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L368"
                return _l;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L370"
        return go._internal.unicode.Unicode_toupper.toUpper(_r);
    }
