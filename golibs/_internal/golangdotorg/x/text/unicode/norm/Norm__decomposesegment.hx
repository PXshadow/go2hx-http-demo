package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _decomposeSegment(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _sp:go.GoInt, _atEOF:Bool):go.GoInt {
        var _info_257:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties = ({} : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        var _err_261:_internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr);
        var _s_260:_internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
        var _err_259:_internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr);
        var _s_258:_internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _info_257 = (@:checkr _rb ?? throw "null pointer dereference")._f._info((@:checkr _rb ?? throw "null pointer dereference")._src?.__copy__(), _sp)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L507"
                    if (_info_257._size == ((0 : go.GoUInt8))) {
                        _gotoNext = 5031968i64;
                    } else {
                        _gotoNext = 5031985i64;
                    };
                } else if (__value__ == (5031968i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L508"
                    return (0 : go.GoInt);
                    _gotoNext = 5031985i64;
                } else if (__value__ == (5031985i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L510"
                    {
                        _s_258 = (go.Go.pointer((@:checkr _rb ?? throw "null pointer dereference")._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next(_info_257?.__copy__());
                        if (_s_258 == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5032026i64;
                        } else if (_s_258 == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5032153i64;
                        } else {
                            _gotoNext = 5032187i64;
                        };
                    };
                } else if (__value__ == (5032026i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L512"
                    if (((@:checkr _rb ?? throw "null pointer dereference")._nrune > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 5032108i64;
                    } else {
                        _gotoNext = 5032187i64;
                    };
                } else if (__value__ == (5032108i64)) {
                    _gotoNext = 5032722i64;
                } else if (__value__ == (5032153i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L516"
                    _rb._insertCGJ();
                    _gotoNext = 5032722i64;
                } else if (__value__ == (5032187i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L519"
                    {
                        _err_259 = _rb._insertFlush((@:checkr _rb ?? throw "null pointer dereference")._src?.__copy__(), _sp, _info_257?.__copy__());
                        if (_err_259 != ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr))) {
                            _gotoNext = 5032247i64;
                        } else {
                            _gotoNext = 5032271i64;
                        };
                    };
                } else if (__value__ == (5032247i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L520"
                    return (_err_259 : go.GoInt);
                    _gotoNext = 5032271i64;
                } else if (__value__ == (5032271i64)) {
                    0i64;
                    _gotoNext = 5032271i64;
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 5032275i64;
                    } else {
                        _gotoNext = 5032722i64;
                    };
                } else if (__value__ == (5032275i64)) {
                    _sp = (_sp + ((_info_257._size : go.GoInt)) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L524"
                    if ((_sp >= (@:checkr _rb ?? throw "null pointer dereference")._nsrc : Bool)) {
                        _gotoNext = 5032319i64;
                    } else {
                        _gotoNext = 5032407i64;
                    };
                } else if (__value__ == (5032319i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L525"
                    if ((!_atEOF && !_info_257.boundaryAfter() : Bool)) {
                        _gotoNext = 5032359i64;
                    } else {
                        _gotoNext = 5032395i64;
                    };
                } else if (__value__ == (5032359i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L526"
                    return ((-2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr) : go.GoInt);
                    _gotoNext = 5032395i64;
                } else if (__value__ == (5032395i64)) {
                    _gotoNext = 5032722i64;
                } else if (__value__ == (5032407i64)) {
                    _info_257 = (@:checkr _rb ?? throw "null pointer dereference")._f._info((@:checkr _rb ?? throw "null pointer dereference")._src?.__copy__(), _sp)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L531"
                    if (_info_257._size == ((0 : go.GoUInt8))) {
                        _gotoNext = 5032456i64;
                    } else {
                        _gotoNext = 5032519i64;
                    };
                } else if (__value__ == (5032456i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L532"
                    if (!_atEOF) {
                        _gotoNext = 5032471i64;
                    } else {
                        _gotoNext = 5032507i64;
                    };
                } else if (__value__ == (5032471i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L533"
                    return ((-2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr) : go.GoInt);
                    _gotoNext = 5032507i64;
                } else if (__value__ == (5032507i64)) {
                    _gotoNext = 5032722i64;
                } else if (__value__ == (5032519i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L537"
                    {
                        _s_260 = (go.Go.pointer((@:checkr _rb ?? throw "null pointer dereference")._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next(_info_257?.__copy__());
                        if (_s_260 == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5032560i64;
                        } else if (_s_260 == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5032599i64;
                        } else {
                            _gotoNext = 5032634i64;
                        };
                    };
                } else if (__value__ == (5032560i64)) {
                    _gotoNext = 5032722i64;
                } else if (__value__ == (5032599i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L540"
                    _rb._insertCGJ();
                    _gotoNext = 5032722i64;
                } else if (__value__ == (5032634i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L543"
                    {
                        _err_261 = _rb._insertFlush((@:checkr _rb ?? throw "null pointer dereference")._src?.__copy__(), _sp, _info_257?.__copy__());
                        if (_err_261 != ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr))) {
                            _gotoNext = 5032694i64;
                        } else {
                            _gotoNext = 5032271i64;
                        };
                    };
                } else if (__value__ == (5032694i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L544"
                    return (_err_261 : go.GoInt);
                    _gotoNext = 5032271i64;
                } else if (__value__ == (5032722i64)) {
                    _gotoNext = 5032722i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L548"
                    if (!_rb._doFlush()) {
                        _gotoNext = 5032745i64;
                    } else {
                        _gotoNext = 5032775i64;
                    };
                } else if (__value__ == (5032745i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L549"
                    return ((-1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr) : go.GoInt);
                    _gotoNext = 5032775i64;
                } else if (__value__ == (5032775i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L551"
                    return _sp;
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
