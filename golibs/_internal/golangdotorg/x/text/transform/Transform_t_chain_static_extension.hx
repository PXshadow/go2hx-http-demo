package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(_internal.golangdotorg.x.text.transform.Transform.T_chain_asInterface) class T_chain_static_extension {
    @:keep
    @:tdfield
    static public function transform( _c:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain> = _c;
        var _nDst = (0 : go.GoInt), _nSrc = (0 : go.GoInt), _err = (null : go.Error);
        var _srcL = (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference")._link[(0 : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_linkdott_link.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_linkdotT_link })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>);
        var _dstL = (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference")._link[(((@:checkr _c ?? throw "null pointer dereference")._link.length) - (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_linkdott_link.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_linkdotT_link })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>);
        {
            final __tmp__0 = _src;
            final __tmp__1 = (0 : go.GoInt);
            final __tmp__2 = (_src.length);
            (@:checkr _srcL ?? throw "null pointer dereference")._b = @:binopAssign __tmp__0;
            (@:checkr _srcL ?? throw "null pointer dereference")._p = @:binopAssign __tmp__1;
            (@:checkr _srcL ?? throw "null pointer dereference")._n = @:binopAssign __tmp__2;
        };
        {
            final __tmp__0 = _dst;
            final __tmp__1 = (0 : go.GoInt);
            (@:checkr _dstL ?? throw "null pointer dereference")._b = @:binopAssign __tmp__0;
            (@:checkr _dstL ?? throw "null pointer dereference")._n = @:binopAssign __tmp__1;
        };
        var _lastFull:Bool = false, _needProgress:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L420"
        {
            var __tv0 = ((@:checkr _c ?? throw "null pointer dereference")._errStart : go.GoInt), __tv1 = ((@:checkr _c ?? throw "null pointer dereference")._errStart : go.GoInt), __tv2 = (((@:checkr _c ?? throw "null pointer dereference")._link.length) - (2 : go.GoInt) : go.GoInt);
var _high = __tv2, _i = __tv1, _low = __tv0;
            while (((_low <= _i : Bool) && (_i <= _high : Bool) : Bool)) {
                var __tv0 = (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference")._link[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_linkdott_link.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_linkdotT_link })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>), __tv1 = (go.Go.setRef((@:checkr _c ?? throw "null pointer dereference")._link[(_i + (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_linkdott_link.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_linkdotT_link })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>);
var _out = __tv1, _in = __tv0;
                var __tmp__ = (@:checkr _in ?? throw "null pointer dereference")._t.transform(_out._dst(), _in._src(), (_atEOF && (_low == _i) : Bool)), _nDst:go.GoInt = __tmp__._0, _nSrc:go.GoInt = __tmp__._1, _err0:go.Error = __tmp__._2;
                (@:checkr _out ?? throw "null pointer dereference")._n = ((@:checkr _out ?? throw "null pointer dereference")._n + (_nDst) : go.GoInt);
                (@:checkr _in ?? throw "null pointer dereference")._p = ((@:checkr _in ?? throw "null pointer dereference")._p + (_nSrc) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L425"
                if (((_i > (0 : go.GoInt) : Bool) && ((@:checkr _in ?? throw "null pointer dereference")._p == (@:checkr _in ?? throw "null pointer dereference")._n) : Bool)) {
                    {
                        final __tmp__0 = (0 : go.GoInt);
                        final __tmp__1 = (0 : go.GoInt);
                        (@:checkr _in ?? throw "null pointer dereference")._p = @:binopAssign __tmp__0;
                        (@:checkr _in ?? throw "null pointer dereference")._n = @:binopAssign __tmp__1;
                    };
                };
                {
                    final __tmp__0 = _lastFull;
                    final __tmp__1 = false;
                    _needProgress = @:binopAssign __tmp__0;
                    _lastFull = @:binopAssign __tmp__1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L429"
                {
                    var __continue__ = false;
                    var __switchIndex__ = -1;
                    var __run__ = true;
                    while (__run__) {
                        __run__ = false;
                        {
                            final __value__ = _err0;
                            if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (({
                                final __t__ = __value__;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }) == ({
                                final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            })))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L433"
                                if (_i == (_high)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L434"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (@:checkr _dstL ?? throw "null pointer dereference")._n, _1 : (@:checkr _srcL ?? throw "null pointer dereference")._p, _2 : _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst };
                                        _nDst = __tmp__._0;
                                        _nSrc = __tmp__._1;
                                        _err = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L436"
                                if ((@:checkr _out ?? throw "null pointer dereference")._n != ((0 : go.GoInt))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L437"
                                    _i++;
                                    _lastFull = true;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L443"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L447"
                                _c._fatalError(_i, _internal.golangdotorg.x.text.transform.Transform__errshortinternal._errShortInternal);
                                break;
                                break;
                            } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (({
                                final __t__ = __value__;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }) == ({
                                final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            })))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L449"
                                if (_i == ((0 : go.GoInt))) {
                                    _err = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L452"
                                    break;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L457"
                                if (((_needProgress && _nSrc == ((0 : go.GoInt)) : Bool) || (((@:checkr _in ?? throw "null pointer dereference")._n - (@:checkr _in ?? throw "null pointer dereference")._p : go.GoInt) == ((@:checkr _in ?? throw "null pointer dereference")._b.length)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L461"
                                    _c._fatalError(_i, _internal.golangdotorg.x.text.transform.Transform__errshortinternal._errShortInternal);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L462"
                                    break;
                                };
                                {
                                    final __tmp__0 = (0 : go.GoInt);
                                    final __tmp__1 = (@:checkr _in ?? throw "null pointer dereference")._b.__copyTo__(_in._src());
                                    (@:checkr _in ?? throw "null pointer dereference")._p = @:binopAssign __tmp__0;
                                    (@:checkr _in ?? throw "null pointer dereference")._n = @:binopAssign __tmp__1;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L466"
                                @:fallthrough {
                                    __switchIndex__ = 2;
                                    __run__ = true;
                                    continue;
                                };
                                break;
                            } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == null))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L471"
                                if ((_i > _low : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L472"
                                    _i--;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L473"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                };
                                break;
                                break;
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L476"
                                _c._fatalError(_i, _err0);
                                break;
                            };
                        };
                        break;
                    };
                    if (__continue__) continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L480"
                _i++;
                _low = _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L487"
        if (((@:checkr _c ?? throw "null pointer dereference")._errStart > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L488"
            {
                var _i = (1 : go.GoInt);
                while ((_i < (@:checkr _c ?? throw "null pointer dereference")._errStart : Bool)) {
                    {
                        final __tmp__0 = (0 : go.GoInt);
                        final __tmp__1 = (0 : go.GoInt);
                        (@:checkr _c ?? throw "null pointer dereference")._link[(_i : go.GoInt)]._p = @:binopAssign __tmp__0;
                        (@:checkr _c ?? throw "null pointer dereference")._link[(_i : go.GoInt)]._n = @:binopAssign __tmp__1;
                    };
                    _i++;
                };
            };
            {
                final __tmp__0 = (@:checkr _c ?? throw "null pointer dereference")._err;
                final __tmp__1 = (0 : go.GoInt);
                final __tmp__2 = (null : go.Error);
                _err = @:binopAssign __tmp__0;
                (@:checkr _c ?? throw "null pointer dereference")._errStart = @:binopAssign __tmp__1;
                (@:checkr _c ?? throw "null pointer dereference")._err = @:binopAssign __tmp__2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L493"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (@:checkr _dstL ?? throw "null pointer dereference")._n, _1 : (@:checkr _srcL ?? throw "null pointer dereference")._p, _2 : _err };
            _nDst = __tmp__._0;
            _nSrc = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function reset( _c:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain>):Void {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L396"
        if ((@:checkr _c ?? throw "null pointer dereference")._link != null) for (_i => _l in (@:checkr _c ?? throw "null pointer dereference")._link) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L397"
            if (_l._t != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L398"
                _l._t.reset();
            };
            {
                final __tmp__0 = (0 : go.GoInt);
                final __tmp__1 = (0 : go.GoInt);
                (@:checkr _c ?? throw "null pointer dereference")._link[(_i : go.GoInt)]._p = @:binopAssign __tmp__0;
                (@:checkr _c ?? throw "null pointer dereference")._link[(_i : go.GoInt)]._n = @:binopAssign __tmp__1;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fatalError( _c:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain>, _errIndex:go.GoInt, _err:go.Error):Void {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L355"
        {
            var _i = (_errIndex + (1 : go.GoInt) : go.GoInt);
            if ((_i > (@:checkr _c ?? throw "null pointer dereference")._errStart : Bool)) {
                (@:checkr _c ?? throw "null pointer dereference")._errStart = _i;
                (@:checkr _c ?? throw "null pointer dereference")._err = _err;
            };
        };
    }
}
