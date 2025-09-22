package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.net.http.internal.Internal.T_chunkedWriter_asInterface) class T_chunkedWriter_static_extension {
    @:keep
    @:tdfield
    static public function close( _cw:go.Ref<go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter>):go.Error {
        @:recv var _cw:go.Ref<go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter> = _cw;
        var __tmp__ = go._internal.io.Io_writestring.writeString((@:checkr _cw ?? throw "null pointer dereference").wire, ("0\r\n" : go.GoString)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L231"
        return _err;
    }
    @:keep
    @:tdfield
    static public function write( _cw:go.Ref<go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _cw:go.Ref<go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter> = _cw;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L206"
        if ((_data.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L207"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L210"
        {
            {
                var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf((@:checkr _cw ?? throw "null pointer dereference").wire, ("%x\r\n" : go.GoString), new go.AnyInterface((_data.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L211"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L213"
        {
            {
                var __tmp__ = (@:checkr _cw ?? throw "null pointer dereference").wire.write(_data);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L214"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L216"
        if (_n != ((_data.length))) {
            _err = go._internal.io.Io_errshortwrite.errShortWrite;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L218"
            return { _0 : _n, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L220"
        {
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString((@:checkr _cw ?? throw "null pointer dereference").wire, ("\r\n" : go.GoString));
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L221"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L223"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _cw ?? throw "null pointer dereference").wire;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_flushafterchunkwriterdotflushafterchunkwriter.__type__godot_internaldotnetdothttpdotinternaldotInternal_flushafterchunkwriterdotFlushAfterChunkWriter })) : go.Ref<go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter>), _1 : false };
            }, _bw = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                _err = _bw.flush();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L226"
        return { _0 : _n, _1 : _err };
    }
}
