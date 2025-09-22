package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function scanWords(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _advance = (0 : go.GoInt), _token = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L398"
        {
            var _width = (0 : go.GoInt);
            while ((_start < (_data.length) : Bool)) {
                var _r:go.GoInt32 = (0 : go.GoInt32);
{
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_data.__slice__(_start) : go.Slice<go.GoUInt8>));
                    _r = @:tmpset0 __tmp__._0;
                    _width = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L401"
                if (!go._internal.bufio.Bufio__isspace._isSpace(_r)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L402"
                    break;
                };
                _start = (_start + (_width) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L406"
        {
            var __tv0 = (0 : go.GoInt), __tv1 = (_start : go.GoInt);
var _i = __tv1, _width = __tv0;
            while ((_i < (_data.length) : Bool)) {
                var _r:go.GoInt32 = (0 : go.GoInt32);
{
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_data.__slice__(_i) : go.Slice<go.GoUInt8>));
                    _r = @:tmpset0 __tmp__._0;
                    _width = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L409"
                if (go._internal.bufio.Bufio__isspace._isSpace(_r)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L410"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (_i + _width : go.GoInt), _1 : (_data.__slice__(_start, _i) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                        _advance = __tmp__._0;
                        _token = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                _i = (_i + (_width) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L414"
        if ((_atEOF && ((_data.length) > _start : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L415"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (_data.length), _1 : (_data.__slice__(_start) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _advance = __tmp__._0;
                _token = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L418"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _start, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
            _advance = __tmp__._0;
            _token = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
