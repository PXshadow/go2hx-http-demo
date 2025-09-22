package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_normWriter_asInterface) class T_normWriter_static_extension {
    @:keep
    @:tdfield
    static public function close( _w:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normwriter.T_normWriter>):go.Error {
        @:recv var _w:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normwriter.T_normWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L53"
        if ((((@:checkr _w ?? throw "null pointer dereference")._buf.length) > (0 : go.GoInt) : Bool)) {
            var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._w.write((@:checkr _w ?? throw "null pointer dereference")._buf), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L55"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L56"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L59"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normwriter.T_normWriter>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normwriter.T_normWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L22"
        while (((_data.length) > (0 : go.GoInt) : Bool)) {
            var _m = (_data.length : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L25"
            if ((_m > (4000 : go.GoInt) : Bool)) {
                _m = (4000 : go.GoInt);
            };
            (@:checkr _w ?? throw "null pointer dereference")._rb._src = _internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes((_data.__slice__(0, _m) : go.Slice<go.GoUInt8>))?.__copy__();
            (@:checkr _w ?? throw "null pointer dereference")._rb._nsrc = _m;
            (@:checkr _w ?? throw "null pointer dereference")._buf = _internal.golangdotorg.x.text.unicode.norm.Norm__doappend._doAppend((go.Go.setRef((@:checkr _w ?? throw "null pointer dereference")._rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), (@:checkr _w ?? throw "null pointer dereference")._buf, (0 : go.GoInt));
            _data = (_data.__slice__(_m) : go.Slice<go.GoUInt8>);
            _n = (_n + (_m) : go.GoInt);
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__lastboundary._lastBoundary((go.Go.setRef((@:checkr _w ?? throw "null pointer dereference")._rb._f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_forminfodott_forminfo.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_forminfodotT_formInfo })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>), (@:checkr _w ?? throw "null pointer dereference")._buf) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L37"
            if (_i == ((-1 : go.GoInt))) {
                _i = (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L40"
            if ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L41"
                {
                    {
                        var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._w.write(((@:checkr _w ?? throw "null pointer dereference")._buf.__slice__(0, _i) : go.Slice<go.GoUInt8>));
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L42"
                        break;
                    };
                };
                var _bn = ((@:checkr _w ?? throw "null pointer dereference")._buf.__copyTo__(((@:checkr _w ?? throw "null pointer dereference")._buf.__slice__(_i) : go.Slice<go.GoUInt8>)) : go.GoInt);
                (@:checkr _w ?? throw "null pointer dereference")._buf = ((@:checkr _w ?? throw "null pointer dereference")._buf.__slice__(0, _bn) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L48"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
