package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function cutPrefix(_s:go.Slice<go.GoUInt8>, _prefix:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } {
        var _after = (null : go.Slice<go.GoUInt8>), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1379"
        if (!go._internal.bytes.Bytes_hasprefix.hasPrefix(_s, _prefix)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1380"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } = { _0 : _s, _1 : false };
                _after = __tmp__._0;
                _found = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1382"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } = { _0 : (_s.__slice__((_prefix.length)) : go.Slice<go.GoUInt8>), _1 : true };
            _after = __tmp__._0;
            _found = __tmp__._1;
            __tmp__;
        };
    }
