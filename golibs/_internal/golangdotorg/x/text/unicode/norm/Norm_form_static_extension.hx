package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.Form_asInterface) class Form_static_extension {
    @:keep
    @:tdfield
    static public function _transform( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _nDst = (0 : go.GoInt), _nSrc = (0 : go.GoInt), _err = (null : go.Error);
        var _rb = (new _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L58"
        _rb._init(_f, _src);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L59"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L61"
            _rb._setFlusher((_dst.__slice__(_nDst) : go.Slice<go.GoUInt8>), _internal.golangdotorg.x.text.unicode.norm.Norm__flushtransform._flushTransform);
            var _end = (_internal.golangdotorg.x.text.unicode.norm.Norm__decomposesegment._decomposeSegment((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _nSrc, _atEOF) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L63"
            if ((_end < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L64"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _nDst, _1 : _nSrc, _2 : _internal.golangdotorg.x.text.unicode.norm.Norm__errs._errs[(-_end : go.GoInt)] };
                    _nDst = __tmp__._0;
                    _nSrc = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            _nDst = ((_dst.length) - (_rb._out.length) : go.GoInt);
            _nSrc = _end;
            _end = _rb._nsrc;
            var _eof = (_atEOF : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L72"
            {
                var _n = ((_nSrc + (_dst.length) : go.GoInt) - _nDst : go.GoInt);
                if ((_n < _end : Bool)) {
                    _err = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                    _end = _n;
                    _eof = false;
                };
            };
            var __tmp__ = _rb._f._quickSpan(_rb._src?.__copy__(), _nSrc, _end, _eof), _end:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
            var _n = ((_dst.__slice__(_nDst) : go.Slice<go.GoUInt8>).__copyTo__((_rb._src._bytes.__slice__(_nSrc, _end) : go.Slice<go.GoUInt8>)) : go.GoInt);
            _nSrc = (_nSrc + (_n) : go.GoInt);
            _nDst = (_nDst + (_n) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L81"
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L82"
                if (((_err == null && (_n < _rb._nsrc : Bool) : Bool) && !_atEOF : Bool)) {
                    _err = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L85"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _nDst, _1 : _nSrc, _2 : _err };
                    _nDst = __tmp__._0;
                    _nSrc = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function transform( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _nDst = (0 : go.GoInt), _nSrc = (0 : go.GoInt), _err = (null : go.Error);
        var _b = _src;
        var _eof = (_atEOF : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L24"
        {
            var _ns = (_dst.length : go.GoInt);
            if ((_ns < (_b.length) : Bool)) {
                _err = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                _eof = false;
                _b = (_b.__slice__(0, _ns) : go.Slice<go.GoUInt8>);
            };
        };
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)]._quickSpan(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__(), (0 : go.GoInt), (_b.length), _eof), _i:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        var _n = (_dst.__copyTo__((_b.__slice__(0, _i) : go.Slice<go.GoUInt8>)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L31"
        if (!_ok) {
            {
                var __tmp__ = _f._transform((_dst.__slice__(_n) : go.Slice<go.GoUInt8>), (_src.__slice__(_n) : go.Slice<go.GoUInt8>), _atEOF);
                _nDst = @:tmpset0 __tmp__._0;
                _nSrc = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L33"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_nDst + _n : go.GoInt), _1 : (_nSrc + _n : go.GoInt), _2 : _err };
                _nDst = __tmp__._0;
                _nSrc = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L36"
        if (((_err == null && (_n < (_src.length) : Bool) : Bool) && !_atEOF : Bool)) {
            _err = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L39"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _n, _1 : _n, _2 : _err };
            _nDst = __tmp__._0;
            _nSrc = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function reset( _:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form):Void {
        @:recv var _:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _;
    }
    @:keep
    @:tdfield
    static public function reader( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _r:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        {};
        var _buf = (new go.Slice<go.GoUInt8>((4000 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _rr = (go.Go.setRef(({ _rb : (new _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer), _r : _r, _inbuf : _buf } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_normreader.T_normReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_normreaderdott_normreader.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_normreaderdotT_normReader })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normreader.T_normReader>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L123"
        (@:checkr _rr ?? throw "null pointer dereference")._rb._init(_f, _buf);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L124"
        return go.Go.asInterface(_rr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_normreaderdott_normreader.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_normreaderdotT_normReader }));
    }
    @:keep
    @:tdfield
    static public function writer( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _wr = (go.Go.setRef(({ _rb : (new _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer), _w : _w } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_normwriter.T_normWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_normwriterdott_normwriter.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_normwriterdotT_normWriter })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_normwriter.T_normWriter>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L68"
        (@:checkr _wr ?? throw "null pointer dereference")._rb._init(_f, (null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/readwriter.go#L69"
        return go.Go.asInterface(_wr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_normwriterdott_normwriter.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_normwriterdotT_normWriter }));
    }
    @:keep
    @:tdfield
    static public function lastBoundary( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L459"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__lastboundary._lastBoundary(_internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)], _b);
    }
    @:keep
    @:tdfield
    static public function _nextBoundary( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _nsrc:go.GoInt, _atEOF:Bool):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L419"
        if (_nsrc == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L420"
            if (_atEOF) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L421"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L423"
            return (-1 : go.GoInt);
        };
        var _fd = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        var _info = ((@:checkr _fd ?? throw "null pointer dereference")._info(_src?.__copy__(), (0 : go.GoInt))?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L427"
        if (_info._size == ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L428"
            if (_atEOF) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L429"
                return (1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L431"
            return (-1 : go.GoInt);
        };
        var _ss = ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L434"
        (go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first(_info?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L436"
        {
            var _i = (_info._size : go.GoInt);
            while ((_i < _nsrc : Bool)) {
                _info = (@:checkr _fd ?? throw "null pointer dereference")._info(_src.__copy__(), _i).__copy__();
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L438"
                if (_info._size == ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L439"
                    if (_atEOF) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L440"
                        return _i;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L442"
                    return (-1 : go.GoInt);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L446"
                {
                    var _s = ((go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next(_info.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
                    if (_s != ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L447"
                        return _i;
                    };
                };
                _i = (_i + ((_info._size : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L450"
        if (((!_atEOF && !_info.boundaryAfter() : Bool) && !_ss._isMax() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L451"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L453"
        return _nsrc;
    }
    @:keep
    @:tdfield
    static public function nextBoundaryInString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString, _atEOF:Bool):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L415"
        return _f._nextBoundary(_internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_s?.__copy__())?.__copy__(), (_s.length), _atEOF);
    }
    @:keep
    @:tdfield
    static public function nextBoundary( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>, _atEOF:Bool):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L408"
        return _f._nextBoundary(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__(), (_b.length), _atEOF);
    }
    @:keep
    @:tdfield
    static public function firstBoundaryInString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L401"
        return _f._firstBoundary(_internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_s?.__copy__())?.__copy__(), (_s.length));
    }
    @:keep
    @:tdfield
    static public function _firstBoundary( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _nsrc:go.GoInt):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _i = (_src._skipContinuationBytes((0 : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L372"
        if ((_i >= _nsrc : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L373"
            return (-1 : go.GoInt);
        };
        var _fd = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        var _ss = ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L380"
        while (true) {
            var _info = ((@:checkr _fd ?? throw "null pointer dereference")._info(_src?.__copy__(), _i)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L382"
            if (_info._size == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L383"
                return (-1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L385"
            {
                var _s = ((go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next(_info?.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
                if (_s != ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L386"
                    return _i;
                };
            };
            _i = (_i + ((_info._size : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L389"
            if ((_i >= _nsrc : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L390"
                if ((!_info.boundaryAfter() && !_ss._isMax() : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L391"
                    return (-1 : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L393"
                return _nsrc;
            };
        };
    }
    @:keep
    @:tdfield
    static public function firstBoundary( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L367"
        return _f._firstBoundary(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__(), (_b.length));
    }
    @:keep
    @:tdfield
    static public function quickSpanString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)]._quickSpan(_internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_s?.__copy__())?.__copy__(), (0 : go.GoInt), (_s.length), true), _n:go.GoInt = __tmp__._0, __0:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L361"
        return _n;
    }
    @:keep
    @:tdfield
    static public function spanString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)]._quickSpan(_internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_s?.__copy__())?.__copy__(), (0 : go.GoInt), (_s.length), _atEOF), _n:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L290"
        if ((_n < (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L291"
            if (!_ok) {
                _err = _internal.golangdotorg.x.text.transform.Transform_errendofspan.errEndOfSpan;
            } else {
                _err = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L297"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function span( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)]._quickSpan(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__(), (0 : go.GoInt), (_b.length), _atEOF), _n:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L276"
        if ((_n < (_b.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L277"
            if (!_ok) {
                _err = _internal.golangdotorg.x.text.transform.Transform_errendofspan.errEndOfSpan;
            } else {
                _err = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L283"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function quickSpan( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)]._quickSpan(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__(), (0 : go.GoInt), (_b.length), true), _n:go.GoInt = __tmp__._0, __0:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L269"
        return _n;
    }
    @:keep
    @:tdfield
    static public function appendString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _out:go.Slice<go.GoUInt8>, _src:go.GoString):go.Slice<go.GoUInt8> {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L262"
        return _f._doAppend(_out, _internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_src?.__copy__())?.__copy__(), (_src.length));
    }
    @:keep
    @:tdfield
    static public function _doAppend( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _out:go.Slice<go.GoUInt8>, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _n:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L198"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L199"
            return _out;
        };
        var _ft = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L203"
        if ((_out.length) == ((0 : go.GoInt))) {
            var __tmp__ = _ft._quickSpan(_src?.__copy__(), (0 : go.GoInt), _n, true), _p:go.GoInt = __tmp__._0, __0:Bool = __tmp__._1;
            _out = _src._appendSlice(_out, (0 : go.GoInt), _p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L206"
            if (_p == (_n)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L207"
                return _out;
            };
            var _rb = ({ _f : (_ft : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__(), _src : _src?.__copy__(), _nsrc : _n, _out : _out, _flushF : _internal.golangdotorg.x.text.unicode.norm.Norm__appendflush._appendFlush } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L210"
            return _internal.golangdotorg.x.text.unicode.norm.Norm__doappendinner._doAppendInner((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _p);
        };
        var _rb = ({ _f : (_ft : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__(), _src : _src?.__copy__(), _nsrc : _n } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L213"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__doappend._doAppend((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _out, (0 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function append( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _out:go.Slice<go.GoUInt8>, _src:haxe.Rest<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _src = new go.Slice<go.GoUInt8>(_src.length, 0, ..._src);
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L194"
        return _f._doAppend(_out, _internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_src)?.__copy__(), (_src.length));
    }
    @:keep
    @:tdfield
    static public function isNormalString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString):Bool {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _src = (_internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_s?.__copy__())?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input);
        var _ft = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        var __tmp__ = _ft._quickSpan(_src?.__copy__(), (0 : go.GoInt), (_s.length), true), _bp:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L116"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L117"
            return true;
        };
        var _rb = ({ _f : (_ft : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__(), _src : _src?.__copy__(), _nsrc : (_s.length) } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L120"
        _rb._setFlusher((null : go.Slice<go.GoUInt8>), function(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L121"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (@:checkr _rb ?? throw "null pointer dereference")._nrune : Bool)) {
                    var _info = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L123"
                    if (((_bp + (_info._size : go.GoInt) : go.GoInt) > (_s.length) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L124"
                        return false;
                    };
var _p = (_info._pos : go.GoUInt8);
var _pe = (_p + _info._size : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L128"
                    while ((_p < _pe : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L129"
                        if (_s[(_bp : go.GoInt)] != ((@:checkr _rb ?? throw "null pointer dereference")._byte[(_p : go.GoInt)])) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L130"
                            return false;
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L132"
                        _bp++;
                        _p++;
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L135"
            return true;
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L137"
        while ((_bp < (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L138"
            {
                _bp = _internal.golangdotorg.x.text.unicode.norm.Norm__decomposesegment._decomposeSegment((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _bp, true);
                if ((_bp < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L139"
                    return false;
                };
            };
            {
                var __tmp__ = _rb._f._quickSpan(_rb._src?.__copy__(), _bp, (_s.length), true);
                _bp = @:tmpset0 __tmp__._0;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L143"
        return true;
    }
    @:keep
    @:tdfield
    static public function isNormal( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>):Bool {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _src = (_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input);
        var _ft = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        var __tmp__ = _ft._quickSpan(_src?.__copy__(), (0 : go.GoInt), (_b.length), true), _bp:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L77"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L78"
            return true;
        };
        var _rb = ({ _f : (_ft : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__(), _src : _src?.__copy__(), _nsrc : (_b.length) } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L81"
        _rb._setFlusher((null : go.Slice<go.GoUInt8>), _internal.golangdotorg.x.text.unicode.norm.Norm__cmpnormalbytes._cmpNormalBytes);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L82"
        while ((_bp < (_b.length) : Bool)) {
            _rb._out = (_b.__slice__(_bp) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L84"
            {
                _bp = _internal.golangdotorg.x.text.unicode.norm.Norm__decomposesegment._decomposeSegment((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _bp, true);
                if ((_bp < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L85"
                    return false;
                };
            };
            {
                var __tmp__ = _rb._f._quickSpan(_rb._src?.__copy__(), _bp, (_b.length), true);
                _bp = @:tmpset0 __tmp__._0;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L89"
        return true;
    }
    @:keep
    @:tdfield
    static public function string( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString):go.GoString {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _src = (_internal.golangdotorg.x.text.unicode.norm.Norm__inputstring._inputString(_s?.__copy__())?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input);
        var _ft = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        var __tmp__ = _ft._quickSpan(_src?.__copy__(), (0 : go.GoInt), (_s.length), true), _n:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L63"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L64"
            return _s?.__copy__();
        };
        var _out = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), (_s.length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L67"
        _out.__copyTo__((_s.__slice__((0 : go.GoInt), _n) : go.GoString));
        var _rb = ({ _f : (_ft : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__(), _src : _src?.__copy__(), _nsrc : (_s.length), _out : _out, _flushF : _internal.golangdotorg.x.text.unicode.norm.Norm__appendflush._appendFlush } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L69"
        return (_internal.golangdotorg.x.text.unicode.norm.Norm__doappendinner._doAppendInner((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _n) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function bytes( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        var _src = (_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_b)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input);
        var _ft = _internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)];
        var __tmp__ = _ft._quickSpan(_src?.__copy__(), (0 : go.GoInt), (_b.length), true), _n:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L49"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L50"
            return _b;
        };
        var _out = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), (_b.length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L53"
        _out.__copyTo__((_b.__slice__((0 : go.GoInt), _n) : go.Slice<go.GoUInt8>));
        var _rb = ({ _f : (_ft : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__(), _src : _src?.__copy__(), _nsrc : (_b.length), _out : _out, _flushF : _internal.golangdotorg.x.text.unicode.norm.Norm__appendflush._appendFlush } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L55"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__doappendinner._doAppendInner((go.Go.setRef(_rb, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>), _n);
    }
    @:keep
    @:tdfield
    static public function propertiesString( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.GoString):_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L234"
        if (((_f == (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form)) || (_f == (1 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L235"
            return ({
                @:tupleArg var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcdata._nfcData._lookupString(_s?.__copy__());
                var __f__ = _internal.golangdotorg.x.text.unicode.norm.Norm__compinfo._compInfo;
                var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcdata._nfcData._lookupString(_s?.__copy__());
                __f__((__tmp__._0 : go.GoUInt16), (__tmp__._1 : go.GoInt));
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L237"
        return ({
            @:tupleArg var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfkcdata._nfkcData._lookupString(_s?.__copy__());
            var __f__ = _internal.golangdotorg.x.text.unicode.norm.Norm__compinfo._compInfo;
            var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfkcdata._nfkcData._lookupString(_s?.__copy__());
            __f__((__tmp__._0 : go.GoUInt16), (__tmp__._1 : go.GoInt));
        });
    }
    @:keep
    @:tdfield
    static public function properties( _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _s:go.Slice<go.GoUInt8>):_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties {
        @:recv var _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L226"
        if (((_f == (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form)) || (_f == (1 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L227"
            return ({
                @:tupleArg var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcdata._nfcData._lookup(_s);
                var __f__ = _internal.golangdotorg.x.text.unicode.norm.Norm__compinfo._compInfo;
                var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcdata._nfcData._lookup(_s);
                __f__((__tmp__._0 : go.GoUInt16), (__tmp__._1 : go.GoInt));
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L229"
        return ({
            @:tupleArg var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfkcdata._nfkcData._lookup(_s);
            var __f__ = _internal.golangdotorg.x.text.unicode.norm.Norm__compinfo._compInfo;
            var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__nfkcdata._nfkcData._lookup(_s);
            __f__((__tmp__._0 : go.GoUInt16), (__tmp__._1 : go.GoInt));
        });
    }
}
