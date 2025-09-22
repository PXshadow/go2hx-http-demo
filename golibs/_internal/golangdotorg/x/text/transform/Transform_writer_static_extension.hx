package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(_internal.golangdotorg.x.text.transform.Transform.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function close( _w:go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer> = _w;
        var _src = ((@:checkr _w ?? throw "null pointer dereference")._src.__slice__(0, (@:checkr _w ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L298"
        while (true) {
            var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._t.transform((@:checkr _w ?? throw "null pointer dereference")._dst, _src, true), _nDst:go.GoInt = __tmp__._0, _nSrc:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L300"
            {
                var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._w.write(((@:checkr _w ?? throw "null pointer dereference")._dst.__slice__(0, _nDst) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _werr:go.Error = __tmp__._1;
                if (_werr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L301"
                    return _werr;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L303"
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L304"
                return _err;
            };
            _src = (_src.__slice__(_nSrc) : go.Slice<go.GoUInt8>);
        };
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _src = _data;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L236"
        if (((@:checkr _w ?? throw "null pointer dereference")._n > (0 : go.GoInt) : Bool)) {
            _n = ((@:checkr _w ?? throw "null pointer dereference")._src.__slice__((@:checkr _w ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>).__copyTo__(_data);
            (@:checkr _w ?? throw "null pointer dereference")._n = ((@:checkr _w ?? throw "null pointer dereference")._n + (_n) : go.GoInt);
            _src = ((@:checkr _w ?? throw "null pointer dereference")._src.__slice__(0, (@:checkr _w ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L243"
        while (true) {
            var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._t.transform((@:checkr _w ?? throw "null pointer dereference")._dst, _src, false), _nDst:go.GoInt = __tmp__._0, _nSrc:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L245"
            {
                var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._w.write(((@:checkr _w ?? throw "null pointer dereference")._dst.__slice__(0, _nDst) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _werr:go.Error = __tmp__._1;
                if (_werr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L246"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _werr };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _src = (_src.__slice__(_nSrc) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L249"
            if ((@:checkr _w ?? throw "null pointer dereference")._n == ((0 : go.GoInt))) {
                _n = (_n + (_nSrc) : go.GoInt);
            } else if (((_src.length) <= _n : Bool)) {
                (@:checkr _w ?? throw "null pointer dereference")._n = (0 : go.GoInt);
                _n = (_n - ((_src.length)) : go.GoInt);
                _src = (_data.__slice__(_n) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L257"
                if (((_n < (_data.length) : Bool) && (((_err == null) || (({
                    final __t__ = _err;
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
                })) : Bool)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L258"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L261"
            {
                final __value__ = _err;
                if (({
                    final __t__ = __value__;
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L264"
                    if (((_nDst > (0 : go.GoInt) : Bool) || (_nSrc > (0 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L265"
                        continue;
                    };
                } else if (({
                    final __t__ = __value__;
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L268"
                    if (((_src.length) < ((@:checkr _w ?? throw "null pointer dereference")._src.length) : Bool)) {
                        var _m = ((@:checkr _w ?? throw "null pointer dereference")._src.__copyTo__(_src) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L272"
                        if ((@:checkr _w ?? throw "null pointer dereference")._n == ((0 : go.GoInt))) {
                            _n = (_n + (_m) : go.GoInt);
                        };
                        (@:checkr _w ?? throw "null pointer dereference")._n = _m;
                        _err = (null : go.Error);
                    } else if (((_nDst > (0 : go.GoInt) : Bool) || (_nSrc > (0 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L284"
                        continue;
                    };
                } else if (__value__ == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L287"
                    if (((@:checkr _w ?? throw "null pointer dereference")._n > (0 : go.GoInt) : Bool)) {
                        _err = _internal.golangdotorg.x.text.transform.Transform__errinconsistentbytecount._errInconsistentByteCount;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L291"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
    }
}
