package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimRight(_s:go.Slice<go.GoUInt8>, _cutset:go.GoString):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1027"
        if (((_s.length == (0 : go.GoInt)) || (_cutset == (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1028"
            return _s;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1030"
        if (((_cutset.length == (1 : go.GoInt)) && (_cutset[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1031"
            return go._internal.bytes.Bytes__trimrightbyte._trimRightByte(_s, _cutset[(0 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1033"
        {
            var __tmp__ = go._internal.bytes.Bytes__makeasciiset._makeASCIISet(_cutset?.__copy__()), _as:go._internal.bytes.Bytes_t_asciiset.T_asciiSet = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1034"
                return go._internal.bytes.Bytes__trimrightascii._trimRightASCII(_s, (go.Go.setRef(_as, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_t_asciisetdott_asciiset.__type__godot_internaldotbytesdotBytes_t_asciisetdotT_asciiSet })) : go.Ref<go._internal.bytes.Bytes_t_asciiset.T_asciiSet>));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1036"
        return go._internal.bytes.Bytes__trimrightunicode._trimRightUnicode(_s, _cutset?.__copy__());
    }
