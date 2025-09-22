package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function indexAny(_s:go.Slice<go.GoUInt8>, _chars:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L187"
        if (_chars == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L189"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L191"
        if ((_s.length) == ((1 : go.GoInt))) {
            var _r = (_s[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L193"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L195"
                if (_chars != null) for (__key__ => __value__ in _chars) {
                    _r = __value__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L196"
                    if (_r == ((65533 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L197"
                        return (0 : go.GoInt);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L200"
                return (-1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L202"
            if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_chars?.__copy__(), _s[(0 : go.GoInt)]) >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L203"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L205"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L207"
        if ((_chars.length) == ((1 : go.GoInt))) {
            var _r = (_chars[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L209"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                _r = (65533 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L212"
            return go._internal.bytes.Bytes_indexrune.indexRune(_s, _r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L214"
        if (((_s.length) > (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L215"
            {
                var __tmp__ = go._internal.bytes.Bytes__makeasciiset._makeASCIISet(_chars?.__copy__()), _as:go._internal.bytes.Bytes_t_asciiset.T_asciiSet = __tmp__._0, _isASCII:Bool = __tmp__._1;
                if (_isASCII) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L216"
                    if (_s != null) for (_i => _c in _s) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L217"
                        if (_as._contains(_c)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L218"
                            return _i;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L221"
                    return (-1 : go.GoInt);
                };
            };
        };
        var _width:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L225"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _r = (_s[(_i : go.GoInt)] : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L227"
                if ((_r < (128 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L228"
                    if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_chars.__copy__(), _s[(_i : go.GoInt)]) >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L229"
                        return _i;
                    };
                    _width = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L232"
                    {
                        _i = (_i + (_width) : go.GoInt);
                        continue;
                    };
                };
{
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_i) : go.Slice<go.GoUInt8>));
                    _r = @:tmpset0 __tmp__._0;
                    _width = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L235"
                if (_r != ((65533 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L237"
                    if ((_chars.length) == (_width)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L238"
                        if (_chars == ((_r : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L239"
                            return _i;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L241"
                        {
                            _i = (_i + (_width) : go.GoInt);
                            continue;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L244"
                    if ((go._internal.internal.bytealg.Bytealg_maxlen.maxLen >= _width : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L245"
                        if ((go._internal.internal.bytealg.Bytealg_indexstring.indexString(_chars.__copy__(), (_r : go.GoString).__copy__()) >= (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L246"
                            return _i;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L248"
                        {
                            _i = (_i + (_width) : go.GoInt);
                            continue;
                        };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L251"
                if (_chars != null) for (__0 => _ch in _chars) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L252"
                    if (_r == (_ch)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L253"
                        return _i;
                    };
                };
                _i = (_i + (_width) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L257"
        return (-1 : go.GoInt);
    }
