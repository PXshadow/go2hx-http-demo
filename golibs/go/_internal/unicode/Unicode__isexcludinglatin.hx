package go._internal.unicode;
function _isExcludingLatin(_rangeTab:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>, _r:go.GoInt32):Bool {
        var _r16 = (@:checkr _rangeTab ?? throw "null pointer dereference").r16;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L173"
        {
            var _off = ((@:checkr _rangeTab ?? throw "null pointer dereference").latinOffset : go.GoInt);
            if ((((_r16.length) > _off : Bool) && ((_r : go.GoUInt32) <= (_r16[((_r16.length) - (1 : go.GoInt) : go.GoInt)].hi : go.GoUInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L174"
                return go._internal.unicode.Unicode__is16._is16((_r16.__slice__(_off) : go.Slice<go._internal.unicode.Unicode_range16.Range16>), (_r : go.GoUInt16));
            };
        };
        var _r32 = (@:checkr _rangeTab ?? throw "null pointer dereference").r32;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L177"
        if ((((_r32.length) > (0 : go.GoInt) : Bool) && (_r >= (_r32[(0 : go.GoInt)].lo : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L178"
            return go._internal.unicode.Unicode__is32._is32(_r32, (_r : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L180"
        return false;
    }
