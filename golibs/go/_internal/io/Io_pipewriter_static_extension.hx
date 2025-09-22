package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.PipeWriter_asInterface) class PipeWriter_static_extension {
    @:keep
    @:tdfield
    static public function closeWithError( _w:go.Ref<go._internal.io.Io_pipewriter.PipeWriter>, _err:go.Error):go.Error {
        @:recv var _w:go.Ref<go._internal.io.Io_pipewriter.PipeWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L181"
        return (@:checkr _w ?? throw "null pointer dereference")._p._closeWrite(_err);
    }
    @:keep
    @:tdfield
    static public function close( _w:go.Ref<go._internal.io.Io_pipewriter.PipeWriter>):go.Error {
        @:recv var _w:go.Ref<go._internal.io.Io_pipewriter.PipeWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L171"
        return _w.closeWithError((null : go.Error));
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.io.Io_pipewriter.PipeWriter>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.io.Io_pipewriter.PipeWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L165"
        return (@:checkr _w ?? throw "null pointer dereference")._p._write(_data);
    }
}
