package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function _doAppend(_t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer, _pDst:go.GoInt, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } {
        var _result = (null : go.Slice<go.GoUInt8>), _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L693"
        _t.reset();
        var _pSrc = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L695"
        while (true) {
            var __tmp__ = _t.transform((_dst.__slice__(_pDst) : go.Slice<go.GoUInt8>), (_src.__slice__(_pSrc) : go.Slice<go.GoUInt8>), true), _nDst:go.GoInt = __tmp__._0, _nSrc:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            _pDst = (_pDst + (_nDst) : go.GoInt);
            _pSrc = (_pSrc + (_nSrc) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L699"
            if (({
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
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L700"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_dst.__slice__(0, _pDst) : go.Slice<go.GoUInt8>), _1 : _pSrc, _2 : _err };
                    _result = __tmp__._0;
                    _n = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L705"
            if (_nDst == ((0 : go.GoInt))) {
                _dst = _internal.golangdotorg.x.text.transform.Transform__grow._grow(_dst, _pDst);
            };
        };
    }
