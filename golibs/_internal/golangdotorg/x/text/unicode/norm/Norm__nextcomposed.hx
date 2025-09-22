package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextComposed(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _info_256:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties = ({} : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        var _d_230:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _v_229:_internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
        var _p_173:go.GoInt = (0 : go.GoInt);
        var _sz_172:go.GoInt = (0 : go.GoInt);
        var _prevCC_171:go.GoUInt8 = (0 : go.GoUInt8);
        var _startp_170:go.GoInt = (0 : go.GoInt);
        var _outp_169:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    {
                        final __tmp__0 = (0 : go.GoInt);
                        final __tmp__1 = (@:checkr _i ?? throw "null pointer dereference")._p;
                        _outp_169 = @:binopAssign __tmp__0;
                        _startp_170 = @:binopAssign __tmp__1;
                    };
                    0i64;
                    _gotoNext = 5139162i64;
                } else if (__value__ == (5139162i64)) {
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 5139166i64;
                    } else {
                        _gotoNext = 5139761i64;
                    };
                } else if (__value__ == (5139166i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L375"
                    if (!(@:checkr _i ?? throw "null pointer dereference")._info._isYesC()) {
                        _gotoNext = 5139190i64;
                    } else {
                        _gotoNext = 5139213i64;
                    };
                } else if (__value__ == (5139190i64)) {
                    _gotoNext = 5139795i64;
                } else if (__value__ == (5139213i64)) {
                    _prevCC_171 = (@:checkr _i ?? throw "null pointer dereference")._info._tccc;
                    _sz_172 = ((@:checkr _i ?? throw "null pointer dereference")._info._size : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L380"
                    if (_sz_172 == ((0 : go.GoInt))) {
                        _gotoNext = 5139272i64;
                    } else {
                        _gotoNext = 5139325i64;
                    };
                } else if (__value__ == (5139272i64)) {
                    _sz_172 = (1 : go.GoInt);
                    _gotoNext = 5139325i64;
                } else if (__value__ == (5139325i64)) {
                    _p_173 = (_outp_169 + _sz_172 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L384"
                    if ((_p_173 > ((@:checkr _i ?? throw "null pointer dereference")._buf.length) : Bool)) {
                        _gotoNext = 5139360i64;
                    } else {
                        _gotoNext = 5139377i64;
                    };
                } else if (__value__ == (5139360i64)) {
                    _gotoNext = 5139761i64;
                } else if (__value__ == (5139377i64)) {
                    _outp_169 = _p_173;
                    (@:checkr _i ?? throw "null pointer dereference")._p = ((@:checkr _i ?? throw "null pointer dereference")._p + (_sz_172) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L389"
                    if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                        _gotoNext = 5139420i64;
                    } else if (((@:checkr _i ?? throw "null pointer dereference")._rb._src.__byte((@:checkr _i ?? throw "null pointer dereference")._p) < (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 5139494i64;
                    } else {
                        _gotoNext = 5139547i64;
                    };
                } else if (__value__ == (5139420i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L390"
                    _i._setDone();
                    _gotoNext = 5139761i64;
                } else if (__value__ == (5139494i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._rb._ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
                    (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._asciiF;
                    _gotoNext = 5139761i64;
                } else if (__value__ == (5139547i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L398"
                    {
                        _v_229 = (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
                        if (_v_229 == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5139630i64;
                        } else if (_v_229 == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5139669i64;
                        } else {
                            _gotoNext = 5139713i64;
                        };
                    };
                } else if (__value__ == (5139630i64)) {
                    _gotoNext = 5139761i64;
                } else if (__value__ == (5139669i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcgjcompose._nextCGJCompose;
                    _gotoNext = 5139761i64;
                } else if (__value__ == (5139713i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L404"
                    if (((@:checkr _i ?? throw "null pointer dereference")._info._ccc < _prevCC_171 : Bool)) {
                        _gotoNext = 5139736i64;
                    } else {
                        _gotoNext = 5139162i64;
                    };
                } else if (__value__ == (5139736i64)) {
                    _gotoNext = 5139795i64;
                } else if (__value__ == (5139761i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L408"
                    return _i._returnSlice(_startp_170, (@:checkr _i ?? throw "null pointer dereference")._p);
                    _gotoNext = 5139795i64;
                } else if (__value__ == (5139795i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._p = _startp_170;
                    (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L413"
                    (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L414"
                    if ((@:checkr _i ?? throw "null pointer dereference")._info._multiSegment()) {
                        _gotoNext = 5139931i64;
                    } else {
                        _gotoNext = 5140140i64;
                    };
                } else if (__value__ == (5139931i64)) {
                    _d_230 = (@:checkr _i ?? throw "null pointer dereference")._info.decomposition();
                    _info_256 = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info(({ _bytes : _d_230 } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), (0 : go.GoInt))?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L417"
                    (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe(({ _bytes : _d_230 } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), (0 : go.GoInt), _info_256?.__copy__());
                    (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (_d_230.__slice__((_info_256._size : go.GoInt)) : go.Slice<go.GoUInt8>);
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextmultinorm._nextMultiNorm;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L420"
                    return _internal.golangdotorg.x.text.unicode.norm.Norm__nextmultinorm._nextMultiNorm(_i);
                    _gotoNext = 5140140i64;
                } else if (__value__ == (5140140i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L422"
                    (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L423"
                    (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p, (@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L424"
                    return _internal.golangdotorg.x.text.unicode.norm.Norm__donormcomposed._doNormComposed(_i);
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
