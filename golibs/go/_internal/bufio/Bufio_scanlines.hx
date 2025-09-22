package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function scanLines(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _advance = (0 : go.GoInt), _token = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L351"
        if ((_atEOF && (_data.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L352"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L354"
        {
            var _i = (go._internal.bytes.Bytes_indexbyte.indexByte(_data, (10 : go.GoUInt8)) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L356"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (_i + (1 : go.GoInt) : go.GoInt), _1 : go._internal.bufio.Bufio__dropcr._dropCR((_data.__slice__((0 : go.GoInt), _i) : go.Slice<go.GoUInt8>)), _2 : (null : go.Error) };
                    _advance = __tmp__._0;
                    _token = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L359"
        if (_atEOF) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L360"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (_data.length), _1 : go._internal.bufio.Bufio__dropcr._dropCR(_data), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L363"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
            _advance = __tmp__._0;
            _token = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
