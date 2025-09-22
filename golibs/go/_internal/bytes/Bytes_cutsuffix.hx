package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function cutSuffix(_s:go.Slice<go.GoUInt8>, _suffix:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } {
        var _before = (null : go.Slice<go.GoUInt8>), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1392"
        if (!go._internal.bytes.Bytes_hassuffix.hasSuffix(_s, _suffix)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1393"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } = { _0 : _s, _1 : false };
                _before = __tmp__._0;
                _found = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1395"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } = { _0 : (_s.__slice__(0, ((_s.length) - (_suffix.length) : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : true };
            _before = __tmp__._0;
            _found = __tmp__._1;
            __tmp__;
        };
    }
