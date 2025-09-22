package go._internal.unicode.utf16;
function encode(_s:go.Slice<go.GoInt32>):go.Slice<go.GoUInt16> {
        var _n = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L58"
        if (_s != null) for (__0 => _v in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L59"
            if ((_v >= (65536 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L60"
                _n++;
            };
        };
        var _a = (new go.Slice<go.GoUInt16>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt16>);
        _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L66"
        if (_s != null) for (__1 => _v in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L67"
            if ((((0 : go.GoInt32) <= _v : Bool) && (_v < (55296 : go.GoInt32) : Bool) : Bool) || (((57344 : go.GoInt32) <= _v : Bool) && (_v < (65536 : go.GoInt32) : Bool) : Bool)) {
                _a[(_n : go.GoInt)] = (_v : go.GoUInt16);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L71"
                _n++;
            } else if ((((65536 : go.GoInt32) <= _v : Bool) && (_v <= (1114111 : go.GoInt32) : Bool) : Bool)) {
                var __tmp__ = go._internal.unicode.utf16.Utf16_encoderune.encodeRune(_v), _r1:go.GoInt32 = __tmp__._0, _r2:go.GoInt32 = __tmp__._1;
                _a[(_n : go.GoInt)] = (_r1 : go.GoUInt16);
                _a[(_n + (1 : go.GoInt) : go.GoInt)] = (_r2 : go.GoUInt16);
                _n = (_n + ((2 : go.GoInt)) : go.GoInt);
            } else {
                _a[(_n : go.GoInt)] = (65533 : go.GoUInt16);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L80"
                _n++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L83"
        return (_a.__slice__(0, _n) : go.Slice<go.GoUInt16>);
    }
