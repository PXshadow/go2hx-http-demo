package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.PipeReader_asInterface) class PipeReader_static_extension {
    @:keep
    @:tdfield
    static public function closeWithError( _r:go.Ref<go._internal.io.Io_pipereader.PipeReader>, _err:go.Error):go.Error {
        @:recv var _r:go.Ref<go._internal.io.Io_pipereader.PipeReader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L151"
        return (@:checkr _r ?? throw "null pointer dereference")._p._closeRead(_err);
    }
    @:keep
    @:tdfield
    static public function close( _r:go.Ref<go._internal.io.Io_pipereader.PipeReader>):go.Error {
        @:recv var _r:go.Ref<go._internal.io.Io_pipereader.PipeReader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L142"
        return _r.closeWithError((null : go.Error));
    }
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.io.Io_pipereader.PipeReader>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.io.Io_pipereader.PipeReader> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L136"
        return (@:checkr _r ?? throw "null pointer dereference")._p._read(_data);
    }
}
