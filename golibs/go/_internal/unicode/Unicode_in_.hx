package go._internal.unicode;
function in_(_r:go.GoInt32, _ranges:haxe.Rest<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):Bool {
        var _ranges = new go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>(_ranges.length, 0, ..._ranges);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L70"
        if (_ranges != null) for (__0 => _inside in _ranges) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L71"
            if (go._internal.unicode.Unicode_is_.is_(_inside, _r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L72"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L75"
        return false;
    }
