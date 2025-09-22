package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextDecomposed(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _next = (null : go.Slice<go.GoUInt8>);
        var _v_168:_internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
        var _prevCC_111:go.GoUInt8 = (0 : go.GoUInt8);
        var _prevCC_108:go.GoUInt8 = (0 : go.GoUInt8);
        var _d_106:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _sz_104:go.GoInt = (0 : go.GoInt);
        var _outCopyStart_103:go.GoInt = (0 : go.GoInt);
        var _outp_101:go.GoInt = (0 : go.GoInt);
        var _p_110:go.GoInt = (0 : go.GoInt);
        var _r_109:go.GoInt32 = (0 : go.GoInt32);
        var _p_107:go.GoInt = (0 : go.GoInt);
        var _p_105:go.GoInt = (0 : go.GoInt);
        var _inCopyStart_102:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _outp_101 = (0 : go.GoInt);
                    {
                        final __tmp__0 = (@:checkr _i ?? throw "null pointer dereference")._p;
                        final __tmp__1 = (0 : go.GoInt);
                        _inCopyStart_102 = @:binopAssign __tmp__0;
                        _outCopyStart_103 = @:binopAssign __tmp__1;
                    };
                    0i64;
                    _gotoNext = 5135439i64;
                } else if (__value__ == (5135439i64)) {
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 5135443i64;
                    } else {
                        _gotoNext = 5137958i64;
                    };
                } else if (__value__ == (5135443i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L229"
                    {
                        _sz_104 = ((@:checkr _i ?? throw "null pointer dereference")._info._size : go.GoInt);
                        if ((_sz_104 <= (1 : go.GoInt) : Bool)) {
                            _gotoNext = 5135482i64;
                        } else {
                            _d_106 = (@:checkr _i ?? throw "null pointer dereference")._info.decomposition();
                            if (_d_106 != null) {
                                _gotoNext = 5135818i64;
                            } else {
                                _r_109 = (@:checkr _i ?? throw "null pointer dereference")._rb._src._hangul((@:checkr _i ?? throw "null pointer dereference")._p);
                                if (_r_109 != ((0 : go.GoInt32))) {
                                    _gotoNext = 5137316i64;
                                } else {
                                    _gotoNext = 5137577i64;
                                };
                            };
                        };
                    };
                } else if (__value__ == (5135482i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._rb._ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
                    _p_105 = (@:checkr _i ?? throw "null pointer dereference")._p;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L232"
                    (@:checkr _i ?? throw "null pointer dereference")._p++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L233"
                    if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                        _gotoNext = 5135596i64;
                    } else if (((@:checkr _i ?? throw "null pointer dereference")._rb._src.__byte((@:checkr _i ?? throw "null pointer dereference")._p) < (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 5135696i64;
                    } else {
                        _gotoNext = 5135761i64;
                    };
                } else if (__value__ == (5135596i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L234"
                    _i._setDone();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L235"
                    return _next = _i._returnSlice(_p_105, (@:checkr _i ?? throw "null pointer dereference")._p);
                    _gotoNext = 5135761i64;
                } else if (__value__ == (5135696i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._asciiF;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L238"
                    return _next = _i._returnSlice(_p_105, (@:checkr _i ?? throw "null pointer dereference")._p);
                    _gotoNext = 5135761i64;
                } else if (__value__ == (5135761i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L240"
                    _outp_101++;
                    _gotoNext = 5137666i64;
                } else if (__value__ == (5135818i64)) {
                    _p_107 = (_outp_101 + (_d_106.length) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L247"
                    if ((_outp_101 > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 5136149i64;
                    } else if ((@:checkr _i ?? throw "null pointer dereference")._info._multiSegment()) {
                        _gotoNext = 5136406i64;
                    } else {
                        _gotoNext = 5136729i64;
                    };
                } else if (__value__ == (5136149i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L248"
                    (@:checkr _i ?? throw "null pointer dereference")._rb._src._copySlice(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(_outCopyStart_103) : go.Slice<go.GoUInt8>), _inCopyStart_102, (@:checkr _i ?? throw "null pointer dereference")._p);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L251"
                    if ((_p_107 > ((@:checkr _i ?? throw "null pointer dereference")._buf.length) : Bool)) {
                        _gotoNext = 5136338i64;
                    } else {
                        _gotoNext = 5136729i64;
                    };
                } else if (__value__ == (5136338i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L252"
                    return _next = ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, _outp_101) : go.Slice<go.GoUInt8>);
                    _gotoNext = 5136729i64;
                } else if (__value__ == (5136406i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L257"
                    if ((@:checkr _i ?? throw "null pointer dereference")._multiSeg == null) {
                        _gotoNext = 5136522i64;
                    } else {
                        _gotoNext = 5136670i64;
                    };
                } else if (__value__ == (5136522i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._multiSeg = _d_106;
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextmulti._nextMulti;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L260"
                    return _next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextmulti._nextMulti(_i);
                    _gotoNext = 5136670i64;
                } else if (__value__ == (5136670i64)) {
                    _d_106 = (@:checkr _i ?? throw "null pointer dereference")._multiSeg;
                    (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (null : go.Slice<go.GoUInt8>);
                    _p_107 = (_d_106.length);
                    _gotoNext = 5136729i64;
                } else if (__value__ == (5136729i64)) {
                    _prevCC_108 = (@:checkr _i ?? throw "null pointer dereference")._info._tccc;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L268"
                    {
                        (@:checkr _i ?? throw "null pointer dereference")._p = ((@:checkr _i ?? throw "null pointer dereference")._p + (_sz_104) : go.GoInt);
                        if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                            _gotoNext = 5136785i64;
                        } else {
                            _gotoNext = 5136875i64;
                        };
                    };
                } else if (__value__ == (5136785i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L269"
                    _i._setDone();
                    (@:checkr _i ?? throw "null pointer dereference")._info = (new _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
                    _gotoNext = 5136925i64;
                } else if (__value__ == (5136875i64)) {
                    _gotoNext = 5136875i64;
                    (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
                    0i64;
                    _gotoNext = 5136925i64;
                } else if (__value__ == (5136925i64)) {
                    _gotoNext = 5136925i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L274"
                    {
                        final __value__ = (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
                        if (__value__ == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5136958i64;
                        } else if (__value__ == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5137024i64;
                        } else {
                            _gotoNext = 5137134i64;
                        };
                    };
                } else if (__value__ == (5136958i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcgjdecompose._nextCGJDecompose;
                    _gotoNext = 5137024i64;
                } else if (__value__ == (5137024i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L279"
                    if ((_outp_101 > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 5137056i64;
                    } else {
                        _gotoNext = 5137117i64;
                    };
                } else if (__value__ == (5137056i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L280"
                    ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(_outp_101) : go.Slice<go.GoUInt8>).__copyTo__(_d_106);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L281"
                    return _next = ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, _p_107) : go.Slice<go.GoUInt8>);
                    _gotoNext = 5137117i64;
                } else if (__value__ == (5137117i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L283"
                    return _next = _d_106;
                    _gotoNext = 5137134i64;
                } else if (__value__ == (5137134i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L285"
                    ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(_outp_101) : go.Slice<go.GoUInt8>).__copyTo__(_d_106);
                    _outp_101 = _p_107;
                    {
                        final __tmp__0 = (@:checkr _i ?? throw "null pointer dereference")._p;
                        final __tmp__1 = _outp_101;
                        _inCopyStart_102 = @:binopAssign __tmp__0;
                        _outCopyStart_103 = @:binopAssign __tmp__1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L288"
                    if (((@:checkr _i ?? throw "null pointer dereference")._info._ccc < _prevCC_108 : Bool)) {
                        _gotoNext = 5137235i64;
                    } else {
                        _gotoNext = 5137261i64;
                    };
                } else if (__value__ == (5137235i64)) {
                    _gotoNext = 5138138i64;
                } else if (__value__ == (5137261i64)) {
                    0i64;
                    _gotoNext = 5135439i64;
                } else if (__value__ == (5137316i64)) {
                    _outp_101 = _internal.golangdotorg.x.text.unicode.norm.Norm__decomposehangul._decomposeHangul(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>), _r_109);
                    (@:checkr _i ?? throw "null pointer dereference")._p = ((@:checkr _i ?? throw "null pointer dereference")._p + ((3 : go.GoInt)) : go.GoInt);
                    {
                        final __tmp__0 = (@:checkr _i ?? throw "null pointer dereference")._p;
                        final __tmp__1 = _outp_101;
                        _inCopyStart_102 = @:binopAssign __tmp__0;
                        _outCopyStart_103 = @:binopAssign __tmp__1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L296"
                    if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                        _gotoNext = 5137446i64;
                    } else if ((@:checkr _i ?? throw "null pointer dereference")._rb._src._hangul((@:checkr _i ?? throw "null pointer dereference")._p) != ((0 : go.GoInt32))) {
                        _gotoNext = 5137513i64;
                    } else {
                        _gotoNext = 5137666i64;
                    };
                } else if (__value__ == (5137446i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L297"
                    _i._setDone();
                    _gotoNext = 5137958i64;
                } else if (__value__ == (5137513i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nexthangul._nextHangul;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L301"
                    return _next = ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, _outp_101) : go.Slice<go.GoUInt8>);
                    _gotoNext = 5137666i64;
                } else if (__value__ == (5137577i64)) {
                    _gotoNext = 5137577i64;
                    _p_110 = (_outp_101 + _sz_104 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L305"
                    if ((_p_110 > ((@:checkr _i ?? throw "null pointer dereference")._buf.length) : Bool)) {
                        _gotoNext = 5137618i64;
                    } else {
                        _gotoNext = 5137638i64;
                    };
                } else if (__value__ == (5137618i64)) {
                    _gotoNext = 5137958i64;
                } else if (__value__ == (5137638i64)) {
                    _outp_101 = _p_110;
                    (@:checkr _i ?? throw "null pointer dereference")._p = ((@:checkr _i ?? throw "null pointer dereference")._p + (_sz_104) : go.GoInt);
                    0i64;
                    _gotoNext = 5137666i64;
                } else if (__value__ == (5137666i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L311"
                    if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                        _gotoNext = 5137686i64;
                    } else {
                        _gotoNext = 5137718i64;
                    };
                } else if (__value__ == (5137686i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L312"
                    _i._setDone();
                    _gotoNext = 5137958i64;
                } else if (__value__ == (5137718i64)) {
                    _prevCC_111 = (@:checkr _i ?? throw "null pointer dereference")._info._tccc;
                    (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L317"
                    {
                        _v_168 = (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
                        if (_v_168 == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5137825i64;
                        } else if (_v_168 == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                            _gotoNext = 5137864i64;
                        } else {
                            _gotoNext = 5137910i64;
                        };
                    };
                } else if (__value__ == (5137825i64)) {
                    _gotoNext = 5137958i64;
                } else if (__value__ == (5137864i64)) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcgjdecompose._nextCGJDecompose;
                    _gotoNext = 5137958i64;
                } else if (__value__ == (5137910i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L323"
                    if (((@:checkr _i ?? throw "null pointer dereference")._info._ccc < _prevCC_111 : Bool)) {
                        _gotoNext = 5137933i64;
                    } else {
                        _gotoNext = 5135439i64;
                    };
                } else if (__value__ == (5137933i64)) {
                    _gotoNext = 5138138i64;
                } else if (__value__ == (5137958i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L327"
                    if (_outCopyStart_103 == ((0 : go.GoInt))) {
                        _gotoNext = 5137979i64;
                    } else if ((_inCopyStart_102 < (@:checkr _i ?? throw "null pointer dereference")._p : Bool)) {
                        _gotoNext = 5138051i64;
                    } else {
                        _gotoNext = 5138118i64;
                    };
                } else if (__value__ == (5137979i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L328"
                    return _next = _i._returnSlice(_inCopyStart_102, (@:checkr _i ?? throw "null pointer dereference")._p);
                    _gotoNext = 5138118i64;
                } else if (__value__ == (5138051i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L330"
                    (@:checkr _i ?? throw "null pointer dereference")._rb._src._copySlice(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(_outCopyStart_103) : go.Slice<go.GoUInt8>), _inCopyStart_102, (@:checkr _i ?? throw "null pointer dereference")._p);
                    _gotoNext = 5138118i64;
                } else if (__value__ == (5138118i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L332"
                    return _next = ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, _outp_101) : go.Slice<go.GoUInt8>);
                    _gotoNext = 5138138i64;
                } else if (__value__ == (5138138i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L336"
                    (@:checkr _i ?? throw "null pointer dereference")._rb._src._copySlice(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(_outCopyStart_103) : go.Slice<go.GoUInt8>), _inCopyStart_102, (@:checkr _i ?? throw "null pointer dereference")._p);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L337"
                    (@:checkr _i ?? throw "null pointer dereference")._rb._insertDecomposed(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__((0 : go.GoInt), _outp_101) : go.Slice<go.GoUInt8>));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L338"
                    return _next = _internal.golangdotorg.x.text.unicode.norm.Norm__donormdecomposed._doNormDecomposed(_i);
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
