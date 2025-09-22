package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function string(_t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer, _s:go.GoString):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } {
        var _result = ("" : go.GoString), _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L569"
        _t.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L570"
        if (_s == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L573"
            {
                var __tmp__ = _t.transform((null : go.Slice<go.GoUInt8>), (null : go.Slice<go.GoUInt8>), true), __0:go.GoInt = __tmp__._0, __1:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L574"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : (null : go.Error) };
                        _result = __tmp__._0;
                        _n = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
        };
        var _buf = (new go.GoArray<go.GoUInt8>(256, 256, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__();
        var _dst = (_buf.__slice__(0, (128 : go.GoInt), (128 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _src = (_buf.__slice__((128 : go.GoInt), (256 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _nSrc = __tv1, _nDst = __tv0;
        var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _pSrc = __tv1, _pDst = __tv0;
        var _pPrefix = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L597"
        while (true) {
            var _n = (_src.__copyTo__((_s.__slice__(_pSrc) : go.GoString)) : go.GoInt);
            {
                var __tmp__ = _t.transform(_dst, (_src.__slice__(0, _n) : go.Slice<go.GoUInt8>), (_pSrc + _n : go.GoInt) == ((_s.length)));
                _nDst = @:tmpset0 __tmp__._0;
                _nSrc = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            _pDst = (_pDst + (_nDst) : go.GoInt);
            _pSrc = (_pSrc + (_nSrc) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L607"
            if (!go._internal.bytes.Bytes_equal.equal((_dst.__slice__(0, _nDst) : go.Slice<go.GoUInt8>), (_src.__slice__(0, _nSrc) : go.Slice<go.GoUInt8>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L608"
                break;
            };
            _pPrefix = _pSrc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L611"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L613"
                break;
            } else if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L615"
                if (_nSrc == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L617"
                    break;
                };
            } else if (((_err != null) || (_pPrefix == (_s.length)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L621"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_s.__slice__(0, _pPrefix) : go.GoString)?.__copy__(), _1 : _pPrefix, _2 : _err };
                    _result = __tmp__._0;
                    _n = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L631"
        if (_pPrefix != ((0 : go.GoInt))) {
            var _newDst = _dst;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L633"
            if ((_pDst > (_newDst.length) : Bool)) {
                _newDst = (new go.Slice<go.GoUInt8>((((_s.length) + _nDst : go.GoInt) - _nSrc : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L636"
            (_newDst.__slice__(_pPrefix, _pDst) : go.Slice<go.GoUInt8>).__copyTo__((_dst.__slice__(0, _nDst) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L637"
            (_newDst.__slice__(0, _pPrefix) : go.Slice<go.GoUInt8>).__copyTo__((_s.__slice__(0, _pPrefix) : go.GoString));
            _dst = _newDst;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L643"
        if (((((_err == null) && (_pSrc == (_s.length)) : Bool)) || (((_err != null && ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != (({
            final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != ({
            final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L645"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : ((_dst.__slice__(0, _pDst) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), _1 : _pSrc, _2 : _err };
                _result = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L649"
        while (true) {
            var _n = (_src.__copyTo__((_s.__slice__(_pSrc) : go.GoString)) : go.GoInt);
            var _atEOF = ((_pSrc + _n : go.GoInt) == ((_s.length)) : Bool);
            var __tmp__ = _t.transform((_dst.__slice__(_pDst) : go.Slice<go.GoUInt8>), (_src.__slice__(0, _n) : go.Slice<go.GoUInt8>), _atEOF), _nDst:go.GoInt = __tmp__._0, _nSrc:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            _pDst = (_pDst + (_nDst) : go.GoInt);
            _pSrc = (_pSrc + (_nSrc) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L658"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L659"
                if (_nDst == ((0 : go.GoInt))) {
                    _dst = _internal.golangdotorg.x.text.transform.Transform__grow._grow(_dst, _pDst);
                };
            } else if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L663"
                if (_atEOF) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L664"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : ((_dst.__slice__(0, _pDst) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), _1 : _pSrc, _2 : _err };
                        _result = __tmp__._0;
                        _n = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L666"
                if (_nSrc == ((0 : go.GoInt))) {
                    _src = _internal.golangdotorg.x.text.transform.Transform__grow._grow(_src, (0 : go.GoInt));
                };
            } else if (((_err != null) || (_pSrc == (_s.length)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L670"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : ((_dst.__slice__(0, _pDst) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), _1 : _pSrc, _2 : _err };
                    _result = __tmp__._0;
                    _n = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
    }
