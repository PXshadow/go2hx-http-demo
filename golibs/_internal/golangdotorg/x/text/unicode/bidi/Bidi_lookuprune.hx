package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function lookupRune(_r:go.GoInt32):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } {
        var _p = ({} : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _size = (0 : go.GoInt);
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        var _n = (go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_buf.__slice__(0) : go.Slice<go.GoUInt8>), _r) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L64"
        return _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookup.lookup((_buf.__slice__(0, _n) : go.Slice<go.GoUInt8>));
    }
