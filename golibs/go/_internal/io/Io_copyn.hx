package go._internal.io;
import go._internal.errors.Errors;
function copyN(_dst:go._internal.io.Io_writer.Writer, _src:go._internal.io.Io_reader.Reader, _n:go.GoInt64):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _written = (0 : go.GoInt64), _err = (null : go.Error);
        {
            var __tmp__ = go._internal.io.Io_copy.copy(_dst, go._internal.io.Io_limitreader.limitReader(_src, _n));
            _written = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L366"
        if (_written == (_n)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L367"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                _written = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L369"
        if (((_written < _n : Bool) && (_err == null) : Bool)) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L373"
        return { _0 : _written, _1 : _err };
    }
