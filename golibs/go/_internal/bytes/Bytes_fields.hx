package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function fields(_s:go.Slice<go.GoUInt8>):go.Slice<go.Slice<go.GoUInt8>> {
        var _n = (0 : go.GoInt);
        var _wasSpace = (1 : go.GoInt);
        var _setBits = ((0 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L429"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _r = (_s[(_i : go.GoInt)] : go.GoUInt8);
_setBits = (_setBits | (_r) : go.GoUInt8);
var _isSpace = (go._internal.bytes.Bytes__asciispace._asciiSpace[(_r : go.GoInt)] : go.GoInt);
_n = (_n + ((_wasSpace & (-1 ^ _isSpace) : go.GoInt)) : go.GoInt);
_wasSpace = _isSpace;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L437"
        if ((_setBits >= (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L439"
            return go._internal.bytes.Bytes_fieldsfunc.fieldsFunc(_s, go._internal.unicode.Unicode_isspace.isSpace);
        };
        var _a = (new go.Slice<go.Slice<go.GoUInt8>>((_n : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        var _na = (0 : go.GoInt);
        var _fieldStart = (0 : go.GoInt);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L448"
        while (((_i < (_s.length) : Bool) && (go._internal.bytes.Bytes__asciispace._asciiSpace[(_s[(_i : go.GoInt)] : go.GoInt)] != (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L449"
            _i++;
        };
        _fieldStart = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L452"
        while ((_i < (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L453"
            if (go._internal.bytes.Bytes__asciispace._asciiSpace[(_s[(_i : go.GoInt)] : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L454"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L455"
                continue;
            };
            _a[(_na : go.GoInt)] = (_s.__slice__(_fieldStart, _i, _i) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L458"
            _na++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L459"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L461"
            while (((_i < (_s.length) : Bool) && (go._internal.bytes.Bytes__asciispace._asciiSpace[(_s[(_i : go.GoInt)] : go.GoInt)] != (0 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L462"
                _i++;
            };
            _fieldStart = _i;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L466"
        if ((_fieldStart < (_s.length) : Bool)) {
            _a[(_na : go.GoInt)] = (_s.__slice__(_fieldStart, (_s.length), (_s.length)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L469"
        return _a;
    }
