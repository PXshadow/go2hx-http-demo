package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _patchTail(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Bool {
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__lastrunestart._lastRuneStart((go.Go.setRef((@:checkr _rb ?? throw "null pointer dereference")._f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_forminfodott_forminfo.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_forminfodotT_formInfo })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>), (@:checkr _rb ?? throw "null pointer dereference")._out), _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties = __tmp__._0, _p:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L151"
        if (((_p == (-1 : go.GoInt)) || (_info._size == (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L152"
            return true;
        };
        var _end = (_p + (_info._size : go.GoInt) : go.GoInt);
        var _extra = (((@:checkr _rb ?? throw "null pointer dereference")._out.length) - _end : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L156"
        if ((_extra > (0 : go.GoInt) : Bool)) {
            var _x = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            _x = (_x.__append__(...(((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__((((@:checkr _rb ?? throw "null pointer dereference")._out.length) - _extra : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            (@:checkr _rb ?? throw "null pointer dereference")._out = ((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(0, _end) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L162"
            _internal.golangdotorg.x.text.unicode.norm.Norm__decomposetolastboundary._decomposeToLastBoundary(_rb);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L163"
            _rb._doFlush();
            (@:checkr _rb ?? throw "null pointer dereference")._out = ((@:checkr _rb ?? throw "null pointer dereference")._out.__append__(...(_x : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L165"
            return false;
        };
        var _buf = ((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(_p) : go.Slice<go.GoUInt8>);
        (@:checkr _rb ?? throw "null pointer dereference")._out = ((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(0, _p) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L169"
        _internal.golangdotorg.x.text.unicode.norm.Norm__decomposetolastboundary._decomposeToLastBoundary(_rb);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L170"
        {
            var _s = ((go.Go.pointer((@:checkr _rb ?? throw "null pointer dereference")._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next(_info?.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
            if (_s == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L171"
                _rb._doFlush();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L172"
                (go.Go.pointer((@:checkr _rb ?? throw "null pointer dereference")._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first(_info?.__copy__());
            } else if (_s == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L174"
                _rb._doFlush();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L175"
                _rb._insertCGJ();
                (@:checkr _rb ?? throw "null pointer dereference")._ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L178"
        _rb._insertUnsafe(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_buf)?.__copy__(), (0 : go.GoInt), _info?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L179"
        return true;
    }
