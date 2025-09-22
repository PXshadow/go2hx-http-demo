package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function reverseString(_s:go.GoString):go.GoString {
        var _input = (_s : go.Slice<go.GoInt32>);
        var _li = (_input.length : go.GoInt);
        var _ret = (new go.Slice<go.GoInt32>((_li : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt32>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L350"
        if (_input != null) for (_i => _r in _input) {
            var __tmp__ = _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookuprune.lookupRune(_r), _prop:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = __tmp__._0, __0:go.GoInt = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L352"
            if (_prop.isBracket()) {
                _ret[((_li - _i : go.GoInt) - (1 : go.GoInt) : go.GoInt)] = _prop._reverseBracket(_r);
            } else {
                _ret[((_li - _i : go.GoInt) - (1 : go.GoInt) : go.GoInt)] = _r;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L358"
        return (_ret : go.GoString)?.__copy__();
    }
