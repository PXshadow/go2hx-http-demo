package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _unquote(_in:go.GoString, _unescape:Bool):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } {
        var _out = ("" : go.GoString), _rem = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L399"
        if (((_in.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L400"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _in?.__copy__(), _2 : go._internal.strconv.Strconv_errsyntax.errSyntax };
                _out = __tmp__._0;
                _rem = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _quote = (_in[(0 : go.GoInt)] : go.GoUInt8);
        var _end = (go._internal.strconv.Strconv__index._index((_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), _quote) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L404"
        if ((_end < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L405"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _in?.__copy__(), _2 : go._internal.strconv.Strconv_errsyntax.errSyntax };
                _out = __tmp__._0;
                _rem = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        _end = (_end + ((2 : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L409"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _quote;
                    if (__value__ == ((96 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L411"
                        if (!_unescape) {
                            _out = (_in.__slice__(0, _end) : go.GoString)?.__copy__();
                        } else if (!go._internal.strconv.Strconv__contains._contains((_in.__slice__(0, _end) : go.GoString)?.__copy__(), (13 : go.GoUInt8))) {
                            _out = (_in.__slice__(((("`" : go.GoString) : go.GoString).length), (_end - ((("`" : go.GoString) : go.GoString).length) : go.GoInt)) : go.GoString)?.__copy__();
                        } else {
                            var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (((_end - ((("`" : go.GoString) : go.GoString).length) : go.GoInt) - ((("\r" : go.GoString) : go.GoString).length) : go.GoInt) - ((("`" : go.GoString) : go.GoString).length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L420"
                            {
                                var _i = (("`" : go.GoString).length : go.GoInt);
                                while ((_i < (_end - ((("`" : go.GoString) : go.GoString).length) : go.GoInt) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L421"
                                    if (_in[(_i : go.GoInt)] != ((13 : go.GoUInt8))) {
                                        _buf = (_buf.__append__(_in[(_i : go.GoInt)]) : go.Slice<go.GoUInt8>);
                                    };
                                    _i++;
                                };
                            };
                            _out = (_buf : go.GoString)?.__copy__();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L432"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : _out?.__copy__(), _1 : (_in.__slice__(_end) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
                            _out = __tmp__._0;
                            _rem = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                        break;
                    } else if (__value__ == ((34 : go.GoUInt8)) || __value__ == ((39 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L435"
                        if ((!go._internal.strconv.Strconv__contains._contains((_in.__slice__(0, _end) : go.GoString)?.__copy__(), (92 : go.GoUInt8)) && !go._internal.strconv.Strconv__contains._contains((_in.__slice__(0, _end) : go.GoString)?.__copy__(), (10 : go.GoUInt8)) : Bool)) {
                            var _valid:Bool = false;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L437"
                            {
                                final __value__ = _quote;
                                if (__value__ == ((34 : go.GoUInt8))) {
                                    _valid = go._internal.unicode.utf8.Utf8_validstring.validString((_in.__slice__(((("\"" : go.GoString) : go.GoString).length), (_end - ((("\"" : go.GoString) : go.GoString).length) : go.GoInt)) : go.GoString)?.__copy__());
                                } else if (__value__ == ((39 : go.GoUInt8))) {
                                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_in.__slice__(((("\'" : go.GoString) : go.GoString).length), (_end - ((("\'" : go.GoString) : go.GoString).length) : go.GoInt)) : go.GoString)?.__copy__()), _r:go.GoInt32 = __tmp__._0, _n:go.GoInt = __tmp__._1;
                                    _valid = ((((((("\'" : go.GoString) : go.GoString).length) + _n : go.GoInt) + ((("\'" : go.GoString) : go.GoString).length) : go.GoInt) == _end) && (((_r != (65533 : go.GoInt32)) || (_n != (1 : go.GoInt)) : Bool)) : Bool);
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L444"
                            if (_valid) {
                                _out = (_in.__slice__(0, _end) : go.GoString)?.__copy__();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L446"
                                if (_unescape) {
                                    _out = (_out.__slice__((1 : go.GoInt), (_end - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L449"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : _out?.__copy__(), _1 : (_in.__slice__(_end) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
                                    _out = __tmp__._0;
                                    _rem = __tmp__._1;
                                    _err = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        };
                        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                        var _in0 = (_in?.__copy__() : go.GoString);
                        _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L457"
                        if (_unescape) {
                            _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (((3 : go.GoInt) * _end : go.GoInt) / (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L460"
                        while ((((_in.length) > (0 : go.GoInt) : Bool) && (_in[(0 : go.GoInt)] != _quote) : Bool)) {
                            var __tmp__ = go._internal.strconv.Strconv_unquotechar.unquoteChar(_in?.__copy__(), _quote), _r:go.GoInt32 = __tmp__._0, _multibyte:Bool = __tmp__._1, _rem:go.GoString = __tmp__._2, _err:go.Error = __tmp__._3;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L464"
                            if (((_in[(0 : go.GoInt)] == (10 : go.GoUInt8)) || (_err != null) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L465"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _in0?.__copy__(), _2 : go._internal.strconv.Strconv_errsyntax.errSyntax };
                                    _out = __tmp__._0;
                                    _rem = __tmp__._1;
                                    _err = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            _in = _rem?.__copy__();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L470"
                            if (_unescape) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L471"
                                if (((_r < (128 : go.GoInt32) : Bool) || !_multibyte : Bool)) {
                                    _buf = (_buf.__append__((_r : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                } else {
                                    var _arr:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
                                    var _n = (go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_arr.__slice__(0) : go.Slice<go.GoUInt8>), _r) : go.GoInt);
                                    _buf = (_buf.__append__(...((_arr.__slice__(0, _n) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L481"
                            if (_quote == ((39 : go.GoUInt8))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L482"
                                break;
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L487"
                        if (!((((_in.length) > (0 : go.GoInt) : Bool) && (_in[(0 : go.GoInt)] == _quote) : Bool))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L488"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _in0?.__copy__(), _2 : go._internal.strconv.Strconv_errsyntax.errSyntax };
                                _out = __tmp__._0;
                                _rem = __tmp__._1;
                                _err = __tmp__._2;
                                __tmp__;
                            };
                        };
                        _in = (_in.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L492"
                        if (_unescape) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L493"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (_buf : go.GoString)?.__copy__(), _1 : _in?.__copy__(), _2 : (null : go.Error) };
                                _out = __tmp__._0;
                                _rem = __tmp__._1;
                                _err = __tmp__._2;
                                __tmp__;
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L495"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (_in0.__slice__(0, ((_in0.length) - (_in.length) : go.GoInt)) : go.GoString)?.__copy__(), _1 : _in?.__copy__(), _2 : (null : go.Error) };
                            _out = __tmp__._0;
                            _rem = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L497"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _in?.__copy__(), _2 : go._internal.strconv.Strconv_errsyntax.errSyntax };
                            _out = __tmp__._0;
                            _rem = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                };
                break;
            };
            return { _0 : _out, _1 : _rem, _2 : _err };
        };
    }
