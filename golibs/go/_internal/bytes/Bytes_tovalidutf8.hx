package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function toValidUTF8(_s:go.Slice<go.GoUInt8>, _replacement:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((_s.length) + (_replacement.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _invalid = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L735"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L737"
                if ((_c < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L738"
                    _i++;
                    _invalid = false;
                    _b = (_b.__append__(_c) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L741"
                    continue;
                };
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_i) : go.Slice<go.GoUInt8>)), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L744"
                if (_wid == ((1 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L745"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L746"
                    if (!_invalid) {
                        _invalid = true;
                        _b = (_b.__append__(...(_replacement : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L750"
                    continue;
                };
                _invalid = false;
                _b = (_b.__append__(...((_s.__slice__(_i, (_i + _wid : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _i = (_i + (_wid) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L756"
        return _b;
    }
