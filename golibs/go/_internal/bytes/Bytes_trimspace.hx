package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimSpace(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1075"
        while ((_start < (_s.length) : Bool)) {
            var _c = (_s[(_start : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1077"
            if ((_c >= (128 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1080"
                return go._internal.bytes.Bytes_trimfunc.trimFunc((_s.__slice__(_start) : go.Slice<go.GoUInt8>), go._internal.unicode.Unicode_isspace.isSpace);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1082"
            if (go._internal.bytes.Bytes__asciispace._asciiSpace[(_c : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1083"
                break;
            };
            _start++;
        };
        var _stop = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1089"
        while ((_stop > _start : Bool)) {
            var _c = (_s[(_stop - (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1091"
            if ((_c >= (128 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1092"
                return go._internal.bytes.Bytes_trimfunc.trimFunc((_s.__slice__(_start, _stop) : go.Slice<go.GoUInt8>), go._internal.unicode.Unicode_isspace.isSpace);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1094"
            if (go._internal.bytes.Bytes__asciispace._asciiSpace[(_c : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1095"
                break;
            };
            _stop--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1102"
        if (_start == (_stop)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1105"
            return (null : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1107"
        return (_s.__slice__(_start, _stop) : go.Slice<go.GoUInt8>);
    }
