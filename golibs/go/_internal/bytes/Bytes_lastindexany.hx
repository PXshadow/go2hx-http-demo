package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function lastIndexAny(_s:go.Slice<go.GoUInt8>, _chars:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L265"
        if (_chars == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L267"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L269"
        if (((_s.length) > (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L270"
            {
                var __tmp__ = go._internal.bytes.Bytes__makeasciiset._makeASCIISet(_chars?.__copy__()), _as:go._internal.bytes.Bytes_t_asciiset.T_asciiSet = __tmp__._0, _isASCII:Bool = __tmp__._1;
                if (_isASCII) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L271"
                    {
                        var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
                        while ((_i >= (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L272"
                            if (_as._contains(_s[(_i : go.GoInt)])) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L273"
                                return _i;
                            };
                            _i--;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L276"
                    return (-1 : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L279"
        if ((_s.length) == ((1 : go.GoInt))) {
            var _r = (_s[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L281"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L282"
                if (_chars != null) for (__key__ => __value__ in _chars) {
                    _r = __value__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L283"
                    if (_r == ((65533 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L284"
                        return (0 : go.GoInt);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L287"
                return (-1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L289"
            if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_chars?.__copy__(), _s[(0 : go.GoInt)]) >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L290"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L292"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L294"
        if ((_chars.length) == ((1 : go.GoInt))) {
            var _cr = (_chars[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L296"
            if ((_cr >= (128 : go.GoInt32) : Bool)) {
                _cr = (65533 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L299"
            {
                var _i = (_s.length : go.GoInt);
                while ((_i > (0 : go.GoInt) : Bool)) {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastrune.decodeLastRune((_s.__slice__(0, _i) : go.Slice<go.GoUInt8>)), _r:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
                    _i = (_i - (_size) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L302"
                    if (_r == (_cr)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L303"
                        return _i;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L306"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L308"
        {
            var _i = (_s.length : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                var _r = (_s[(_i - (1 : go.GoInt) : go.GoInt)] : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L310"
                if ((_r < (128 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L311"
                    if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_chars?.__copy__(), _s[(_i - (1 : go.GoInt) : go.GoInt)]) >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L312"
                        return (_i - (1 : go.GoInt) : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L314"
                    _i--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L315"
                    continue;
                };
                var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastrune.decodeLastRune((_s.__slice__(0, _i) : go.Slice<go.GoUInt8>)), _r:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
                _i = (_i - (_size) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L319"
                if (_r != ((65533 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L321"
                    if ((_chars.length) == (_size)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L322"
                        if (_chars == ((_r : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L323"
                            return _i;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L325"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L328"
                    if ((go._internal.internal.bytealg.Bytealg_maxlen.maxLen >= _size : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L329"
                        if ((go._internal.internal.bytealg.Bytealg_indexstring.indexString(_chars?.__copy__(), (_r : go.GoString)?.__copy__()) >= (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L330"
                            return _i;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L332"
                        continue;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L335"
                if (_chars != null) for (__0 => _ch in _chars) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L336"
                    if (_r == (_ch)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L337"
                        return _i;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L341"
        return (-1 : go.GoInt);
    }
