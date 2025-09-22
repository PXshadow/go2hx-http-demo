package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function indexRune(_s:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L161"
        if ((((0 : go.GoInt32) <= _r : Bool) && (_r < (128 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L163"
            return go._internal.bytes.Bytes_indexbyte.indexByte(_s, (_r : go.GoUInt8));
        } else if (_r == ((65533 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L165"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (_s.length) : Bool)) {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_i) : go.Slice<go.GoUInt8>)), _r1:go.GoInt32 = __tmp__._0, _n:go.GoInt = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L167"
                    if (_r1 == ((65533 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L168"
                        return _i;
                    };
                    _i = (_i + (_n) : go.GoInt);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L172"
            return (-1 : go.GoInt);
        } else if (!go._internal.unicode.utf8.Utf8_validrune.validRune(_r)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L174"
            return (-1 : go.GoInt);
        } else {
            var _b:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
            var _n = (go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_b.__slice__(0) : go.Slice<go.GoUInt8>), _r) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L178"
            return go._internal.bytes.Bytes_index.index(_s, (_b.__slice__(0, _n) : go.Slice<go.GoUInt8>));
        };
    }
