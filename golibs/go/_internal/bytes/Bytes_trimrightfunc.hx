package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimRightFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> {
        var _i = (go._internal.bytes.Bytes__lastindexfunc._lastIndexFunc(_s, _f, false) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L820"
        if (((_i >= (0 : go.GoInt) : Bool) && (_s[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool) : Bool)) {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_i) : go.Slice<go.GoUInt8>)), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
            _i = (_i + (_wid) : go.GoInt);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L824"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L826"
        return (_s.__slice__((0 : go.GoInt), _i) : go.Slice<go.GoUInt8>);
    }
