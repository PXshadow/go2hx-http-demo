package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_multiWriter_asInterface) class T_multiWriter_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _t:go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter> = _t;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _p:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L101"
        if ((@:checkr _t ?? throw "null pointer dereference")._writers != null) for (__3 => _w in (@:checkr _t ?? throw "null pointer dereference")._writers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L102"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _w;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotiodotio_stringwriterdotstringwriter.__type__godot_internaldotiodotIo_stringwriterdotStringWriter) : go._internal.io.Io_stringwriter.StringWriter), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.io.Io_stringwriter.StringWriter), _1 : false };
                }, _sw = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    {
                        var __tmp__ = _sw.writeString(_s?.__copy__());
                        _n = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L105"
                    if (_p == null) {
                        _p = (_s : go.Slice<go.GoUInt8>);
                    };
                    {
                        var __tmp__ = _w.write(_p);
                        _n = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L110"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L111"
                return { _0 : _n, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L113"
            if (_n != ((_s.length))) {
                _err = go._internal.io.Io_errshortwrite.errShortWrite;
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L115"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L118"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_s.length), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function write( _t:go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter> = _t;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L84"
        if ((@:checkr _t ?? throw "null pointer dereference")._writers != null) for (__3 => _w in (@:checkr _t ?? throw "null pointer dereference")._writers) {
            {
                var __tmp__ = _w.write(_p);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L86"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L87"
                return { _0 : _n, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L89"
            if (_n != ((_p.length))) {
                _err = go._internal.io.Io_errshortwrite.errShortWrite;
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L91"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L94"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
