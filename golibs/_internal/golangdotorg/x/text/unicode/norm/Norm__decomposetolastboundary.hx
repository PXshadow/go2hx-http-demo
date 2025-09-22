package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _decomposeToLastBoundary(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Void {
        var _fd = (go.Go.setRef((@:checkr _rb ?? throw "null pointer dereference")._f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_forminfodott_forminfo.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_forminfodotT_formInfo })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>);
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__lastrunestart._lastRuneStart(_fd, (@:checkr _rb ?? throw "null pointer dereference")._out), _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties = __tmp__._0, _i:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L571"
        if ((_info._size : go.GoInt) != ((((@:checkr _rb ?? throw "null pointer dereference")._out.length) - _i : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L573"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L575"
        if (_info.boundaryAfter()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L576"
            return;
        };
        var _add:go.GoArray<_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties> = new go.GoArray<_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties>(31, 31, ...[for (i in 0 ... (31 > 31 ? 31 : 31 : go.GoInt).toBasic()) ({} : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties)]);
        var _padd = (0 : go.GoInt);
        var _ss = ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
        var _p = ((@:checkr _rb ?? throw "null pointer dereference")._out.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L582"
        while (true) {
            _add[(_padd : go.GoInt)] = _info?.__copy__();
            var _v = ((go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._backwards(_info?.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L585"
            if (_v == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L588"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L590"
            _padd++;
            _p = (_p - ((_info._size : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L592"
            if (((_v == (1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState)) || (_p < (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L593"
                break;
            };
            {
                var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__lastrunestart._lastRuneStart(_fd, ((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(0, _p) : go.Slice<go.GoUInt8>));
                _info = @:tmpset0 __tmp__._0?.__copy__();
                _i = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L596"
            if ((_info._size : go.GoInt) != ((_p - _i : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L597"
                break;
            };
        };
        (@:checkr _rb ?? throw "null pointer dereference")._ss = _ss;
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(128, 128).__setNumber32__();
        var _cp = (_buf.__slice__(0, (_buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(_p) : go.Slice<go.GoUInt8>))) : go.Slice<go.GoUInt8>);
        (@:checkr _rb ?? throw "null pointer dereference")._out = ((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(0, _p) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L605"
        {
            _padd--;
            while ((_padd >= (0 : go.GoInt) : Bool)) {
                _info = _add[(_padd : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L607"
                _rb._insertUnsafe(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_cp).__copy__(), (0 : go.GoInt), _info.__copy__());
_cp = (_cp.__slice__(_info._size) : go.Slice<go.GoUInt8>);
                _padd--;
            };
        };
    }
