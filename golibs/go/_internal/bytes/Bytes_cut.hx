package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function cut(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; var _2 : Bool; } {
        var _before = (null : go.Slice<go.GoUInt8>), _after = (null : go.Slice<go.GoUInt8>), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1356"
        {
            var _i = (go._internal.bytes.Bytes_index.index(_s, _sep) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1357"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; var _2 : Bool; } = { _0 : (_s.__slice__(0, _i) : go.Slice<go.GoUInt8>), _1 : (_s.__slice__((_i + (_sep.length) : go.GoInt)) : go.Slice<go.GoUInt8>), _2 : true };
                    _before = __tmp__._0;
                    _after = __tmp__._1;
                    _found = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1359"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; var _2 : Bool; } = { _0 : _s, _1 : (null : go.Slice<go.GoUInt8>), _2 : false };
            _before = __tmp__._0;
            _after = __tmp__._1;
            _found = __tmp__._2;
            __tmp__;
        };
    }
