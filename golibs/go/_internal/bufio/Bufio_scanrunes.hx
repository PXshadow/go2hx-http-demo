package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function scanRunes(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _advance = (0 : go.GoInt), _token = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L305"
        if ((_atEOF && (_data.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L306"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L310"
        if ((_data[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L311"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (1 : go.GoInt), _1 : (_data.__slice__((0 : go.GoInt), (1 : go.GoInt)) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_data), __0:go.GoInt32 = __tmp__._0, _width:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L316"
        if ((_width > (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L319"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _width, _1 : (_data.__slice__((0 : go.GoInt), _width) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L325"
        if ((!_atEOF && !go._internal.unicode.utf8.Utf8_fullrune.fullRune(_data) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L327"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L333"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (1 : go.GoInt), _1 : go._internal.bufio.Bufio__errorrune._errorRune, _2 : (null : go.Error) };
            _advance = __tmp__._0;
            _token = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
