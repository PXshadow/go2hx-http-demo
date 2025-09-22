package go._internal.unicode;
function isOneOf(_ranges:go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>, _r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L60"
        if (_ranges != null) for (__0 => _inside in _ranges) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L61"
            if (go._internal.unicode.Unicode_is_.is_(_inside, _r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L62"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L65"
        return false;
    }
