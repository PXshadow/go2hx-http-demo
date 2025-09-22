package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function scanBytes(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _advance = (0 : go.GoInt), _token = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L290"
        if ((_atEOF && (_data.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L291"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L293"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (1 : go.GoInt), _1 : (_data.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
            _advance = __tmp__._0;
            _token = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
