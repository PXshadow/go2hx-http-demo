package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function map_(_mapping:go.GoInt32 -> go.GoInt32, _s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (_s.length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L579"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _wid = (1 : go.GoInt);
                var _r = (_s[(_i : go.GoInt)] : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L582"
                if ((_r >= (128 : go.GoInt32) : Bool)) {
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_i) : go.Slice<go.GoUInt8>));
                        _r = @:tmpset0 __tmp__._0;
                        _wid = @:tmpset0 __tmp__._1;
                    };
                };
                _r = _mapping(_r);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L586"
                if ((_r >= (0 : go.GoInt32) : Bool)) {
                    _b = go._internal.unicode.utf8.Utf8_appendrune.appendRune(_b, _r);
                };
                _i = (_i + (_wid) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L591"
        return _b;
    }
