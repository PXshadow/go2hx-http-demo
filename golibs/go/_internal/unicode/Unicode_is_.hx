package go._internal.unicode;
function is_(_rangeTab:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>, _r:go.GoInt32):Bool {
        var _r16 = (@:checkr _rangeTab ?? throw "null pointer dereference").r16;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L160"
        if ((((_r16.length) > (0 : go.GoInt) : Bool) && ((_r : go.GoUInt32) <= (_r16[((_r16.length) - (1 : go.GoInt) : go.GoInt)].hi : go.GoUInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L161"
            return go._internal.unicode.Unicode__is16._is16(_r16, (_r : go.GoUInt16));
        };
        var _r32 = (@:checkr _rangeTab ?? throw "null pointer dereference").r32;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L164"
        if ((((_r32.length) > (0 : go.GoInt) : Bool) && (_r >= (_r32[(0 : go.GoInt)].lo : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L165"
            return go._internal.unicode.Unicode__is32._is32(_r32, (_r : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L167"
        return false;
    }
