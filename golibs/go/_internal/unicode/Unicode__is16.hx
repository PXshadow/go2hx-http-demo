package go._internal.unicode;
function _is16(_ranges:go.Slice<go._internal.unicode.Unicode_range16.Range16>, _r:go.GoUInt16):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L92"
        if ((((_ranges.length) <= (18 : go.GoInt) : Bool) || (_r <= (255 : go.GoUInt16) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L93"
            if (_ranges != null) for (_i => _ in _ranges) {
                var _range_ = (go.Go.setRef(_ranges[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotunicodedotunicode_range16dotrange16.__type__godot_internaldotunicodedotUnicode_range16dotRange16 })) : go.Ref<go._internal.unicode.Unicode_range16.Range16>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L95"
                if ((_r < (@:checkr _range_ ?? throw "null pointer dereference").lo : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L96"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L98"
                if ((_r <= (@:checkr _range_ ?? throw "null pointer dereference").hi : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L99"
                    return (((@:checkr _range_ ?? throw "null pointer dereference").stride == (1 : go.GoUInt16)) || ((((_r - (@:checkr _range_ ?? throw "null pointer dereference").lo : go.GoUInt16)) % (@:checkr _range_ ?? throw "null pointer dereference").stride : go.GoUInt16) == (0 : go.GoUInt16)) : Bool);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L102"
            return false;
        };
        var _lo = (0 : go.GoInt);
        var _hi = (_ranges.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L108"
        while ((_lo < _hi : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoInt)) / (2 : go.GoInt) : go.GoInt) : go.GoInt);
            var _range_ = (go.Go.setRef(_ranges[(_m : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotunicodedotunicode_range16dotrange16.__type__godot_internaldotunicodedotUnicode_range16dotRange16 })) : go.Ref<go._internal.unicode.Unicode_range16.Range16>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L111"
            if ((((@:checkr _range_ ?? throw "null pointer dereference").lo <= _r : Bool) && (_r <= (@:checkr _range_ ?? throw "null pointer dereference").hi : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L112"
                return (((@:checkr _range_ ?? throw "null pointer dereference").stride == (1 : go.GoUInt16)) || ((((_r - (@:checkr _range_ ?? throw "null pointer dereference").lo : go.GoUInt16)) % (@:checkr _range_ ?? throw "null pointer dereference").stride : go.GoUInt16) == (0 : go.GoUInt16)) : Bool);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L114"
            if ((_r < (@:checkr _range_ ?? throw "null pointer dereference").lo : Bool)) {
                _hi = _m;
            } else {
                _lo = (_m + (1 : go.GoInt) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L120"
        return false;
    }
