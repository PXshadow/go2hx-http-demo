package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trim(_s:go.Slice<go.GoUInt8>, _cutset:go.GoString):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L946"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L948"
            return (null : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L950"
        if (_cutset == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L951"
            return _s;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L953"
        if (((_cutset.length == (1 : go.GoInt)) && (_cutset[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L954"
            return go._internal.bytes.Bytes__trimleftbyte._trimLeftByte(go._internal.bytes.Bytes__trimrightbyte._trimRightByte(_s, _cutset[(0 : go.GoInt)]), _cutset[(0 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L956"
        {
            var __tmp__ = go._internal.bytes.Bytes__makeasciiset._makeASCIISet(_cutset?.__copy__()), _as:go._internal.bytes.Bytes_t_asciiset.T_asciiSet = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L957"
                return go._internal.bytes.Bytes__trimleftascii._trimLeftASCII(go._internal.bytes.Bytes__trimrightascii._trimRightASCII(_s, (go.Go.setRef(_as, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_t_asciisetdott_asciiset.__type__godot_internaldotbytesdotBytes_t_asciisetdotT_asciiSet })) : go.Ref<go._internal.bytes.Bytes_t_asciiset.T_asciiSet>)), (go.Go.setRef(_as, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_t_asciisetdott_asciiset.__type__godot_internaldotbytesdotBytes_t_asciisetdotT_asciiSet })) : go.Ref<go._internal.bytes.Bytes_t_asciiset.T_asciiSet>));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L959"
        return go._internal.bytes.Bytes__trimleftunicode._trimLeftUnicode(go._internal.bytes.Bytes__trimrightunicode._trimRightUnicode(_s, _cutset?.__copy__()), _cutset?.__copy__());
    }
