package go._internal.unicode.utf16;
function _decode(_s:go.Slice<go.GoUInt16>, _buf:go.Slice<go.GoInt32>):go.Slice<go.GoInt32> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L115"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _ar:go.GoInt32 = (0 : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L117"
                {
                    var _r = (_s[(_i : go.GoInt)] : go.GoUInt16);
                    if ((_r < (55296 : go.GoUInt16) : Bool) || ((57344 : go.GoUInt16) <= _r : Bool)) {
                        _ar = (_r : go.GoInt32);
                    } else if (((((((55296 : go.GoUInt16) <= _r : Bool) && (_r < (56320 : go.GoUInt16) : Bool) : Bool) && ((_i + (1 : go.GoInt) : go.GoInt) < (_s.length) : Bool) : Bool) && ((56320 : go.GoUInt16) <= _s[(_i + (1 : go.GoInt) : go.GoInt)] : Bool) : Bool) && (_s[(_i + (1 : go.GoInt) : go.GoInt)] < (57344 : go.GoUInt16) : Bool) : Bool)) {
                        _ar = go._internal.unicode.utf16.Utf16_decoderune.decodeRune((_r : go.GoInt32), (_s[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoInt32));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L125"
                        _i++;
                    } else {
                        _ar = (65533 : go.GoInt32);
                    };
                };
_buf = (_buf.__append__(_ar) : go.Slice<go.GoInt32>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L132"
        return _buf;
    }
