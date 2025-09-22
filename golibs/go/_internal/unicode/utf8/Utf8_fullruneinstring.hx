package go._internal.unicode.utf8;
function fullRuneInString(_s:go.GoString):Bool {
        var _n = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L126"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L127"
            return false;
        };
        var _x = (go._internal.unicode.utf8.Utf8__first._first[(_s[(0 : go.GoInt)] : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L130"
        if ((_n >= ((_x & (7 : go.GoUInt8) : go.GoUInt8) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L131"
            return true;
        };
        var _accept = (go._internal.unicode.utf8.Utf8__acceptranges._acceptRanges[((_x >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] : go._internal.unicode.utf8.Utf8_t_acceptrange.T_acceptRange);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L135"
        if (((_n > (1 : go.GoInt) : Bool) && (((_s[(1 : go.GoInt)] < _accept._lo : Bool) || (_accept._hi < _s[(1 : go.GoInt)] : Bool) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L136"
            return true;
        } else if (((_n > (2 : go.GoInt) : Bool) && (((_s[(2 : go.GoInt)] < (128 : go.GoUInt8) : Bool) || ((191 : go.GoUInt8) < _s[(2 : go.GoInt)] : Bool) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L138"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L140"
        return false;
    }
