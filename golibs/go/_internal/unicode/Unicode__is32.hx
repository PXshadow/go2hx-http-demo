package go._internal.unicode;
function _is32(_ranges:go.Slice<go._internal.unicode.Unicode_range32.Range32>, _r:go.GoUInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L125"
        if (((_ranges.length) <= (18 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L126"
            if (_ranges != null) for (_i => _ in _ranges) {
                var _range_ = (go.Go.setRef(_ranges[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotunicodedotunicode_range32dotrange32.__type__godot_internaldotunicodedotUnicode_range32dotRange32 })) : go.Ref<go._internal.unicode.Unicode_range32.Range32>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L128"
                if ((_r < (@:checkr _range_ ?? throw "null pointer dereference").lo : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L129"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L131"
                if ((_r <= (@:checkr _range_ ?? throw "null pointer dereference").hi : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L132"
                    return (((@:checkr _range_ ?? throw "null pointer dereference").stride == (1u32 : go.GoUInt32)) || ((((_r - (@:checkr _range_ ?? throw "null pointer dereference").lo : go.GoUInt32)) % (@:checkr _range_ ?? throw "null pointer dereference").stride : go.GoUInt32) == (0u32 : go.GoUInt32)) : Bool);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L135"
            return false;
        };
        var _lo = (0 : go.GoInt);
        var _hi = (_ranges.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L141"
        while ((_lo < _hi : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoInt)) / (2 : go.GoInt) : go.GoInt) : go.GoInt);
            var _range_ = (_ranges[(_m : go.GoInt)] : go._internal.unicode.Unicode_range32.Range32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L144"
            if (((_range_.lo <= _r : Bool) && (_r <= _range_.hi : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L145"
                return ((_range_.stride == (1u32 : go.GoUInt32)) || ((((_r - _range_.lo : go.GoUInt32)) % _range_.stride : go.GoUInt32) == (0u32 : go.GoUInt32)) : Bool);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L147"
            if ((_r < _range_.lo : Bool)) {
                _hi = _m;
            } else {
                _lo = (_m + (1 : go.GoInt) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L153"
        return false;
    }
