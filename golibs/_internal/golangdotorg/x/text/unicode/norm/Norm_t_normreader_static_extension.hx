package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_normReader_asInterface) class T_normReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normreader.T_normReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normreader.T_normReader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L84"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L85"
            if ((((@:checkr _r ?? throw "null pointer dereference")._lastBoundary - (@:checkr _r ?? throw "null pointer dereference")._bufStart : go.GoInt) > (0 : go.GoInt) : Bool)) {
                var _n = (_p.__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._outbuf.__slice__((@:checkr _r ?? throw "null pointer dereference")._bufStart, (@:checkr _r ?? throw "null pointer dereference")._lastBoundary) : go.Slice<go.GoUInt8>)) : go.GoInt);
                (@:checkr _r ?? throw "null pointer dereference")._bufStart = ((@:checkr _r ?? throw "null pointer dereference")._bufStart + (_n) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L88"
                if ((((@:checkr _r ?? throw "null pointer dereference")._lastBoundary - (@:checkr _r ?? throw "null pointer dereference")._bufStart : go.GoInt) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L89"
                    return { _0 : _n, _1 : (null : go.Error) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L91"
                return { _0 : _n, _1 : (@:checkr _r ?? throw "null pointer dereference")._err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L93"
            if ((@:checkr _r ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L94"
                return { _0 : (0 : go.GoInt), _1 : (@:checkr _r ?? throw "null pointer dereference")._err };
            };
            var _outn = ((@:checkr _r ?? throw "null pointer dereference")._outbuf.__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._outbuf.__slice__((@:checkr _r ?? throw "null pointer dereference")._lastBoundary) : go.Slice<go.GoUInt8>)) : go.GoInt);
            (@:checkr _r ?? throw "null pointer dereference")._outbuf = ((@:checkr _r ?? throw "null pointer dereference")._outbuf.__slice__((0 : go.GoInt), _outn) : go.Slice<go.GoUInt8>);
            (@:checkr _r ?? throw "null pointer dereference")._bufStart = (0 : go.GoInt);
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._r.read((@:checkr _r ?? throw "null pointer dereference")._inbuf), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            (@:checkr _r ?? throw "null pointer dereference")._rb._src = _internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(((@:checkr _r ?? throw "null pointer dereference")._inbuf.__slice__((0 : go.GoInt), _n) : go.Slice<go.GoUInt8>))?.__copy__();
            {
                final __tmp__0 = _n;
                final __tmp__1 = _err;
                (@:checkr _r ?? throw "null pointer dereference")._rb._nsrc = @:binopAssign __tmp__0;
                (@:checkr _r ?? throw "null pointer dereference")._err = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L103"
            if ((_n > (0 : go.GoInt) : Bool)) {
                (@:checkr _r ?? throw "null pointer dereference")._outbuf = _internal.golangdotorg.x.text.unicode.norm.Norm__doappend._doAppend((go.Go.setRef((@:checkr _r ?? throw "null pointer dereference")._rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), (@:checkr _r ?? throw "null pointer dereference")._outbuf, (0 : go.GoInt));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L106"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                (@:checkr _r ?? throw "null pointer dereference")._lastBoundary = ((@:checkr _r ?? throw "null pointer dereference")._outbuf.length);
            } else {
                (@:checkr _r ?? throw "null pointer dereference")._lastBoundary = _internal.golangdotorg.x.text.unicode.norm.Norm__lastboundary._lastBoundary((go.Go.setRef((@:checkr _r ?? throw "null pointer dereference")._rb._f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_forminfodott_forminfo.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_forminfodotT_formInfo })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>), (@:checkr _r ?? throw "null pointer dereference")._outbuf);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L110"
                if ((@:checkr _r ?? throw "null pointer dereference")._lastBoundary == ((-1 : go.GoInt))) {
                    (@:checkr _r ?? throw "null pointer dereference")._lastBoundary = (0 : go.GoInt);
                };
            };
        };
    }
}
