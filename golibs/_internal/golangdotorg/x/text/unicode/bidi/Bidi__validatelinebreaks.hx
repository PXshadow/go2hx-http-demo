package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _validateLineBreaks(_linebreaks:go.Slice<go.GoInt>, _textLength:go.GoInt):go.Error {
        var _prev = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1037"
        if (_linebreaks != null) for (_i => _next in _linebreaks) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1038"
            if ((_next <= _prev : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1039"
                return go._internal.fmt.Fmt_errorf.errorf(("bad linebreak: %d at index: %d" : go.GoString), new go.AnyInterface(_next, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_i, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            };
            _prev = _next;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1043"
        if (_prev != (_textLength)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1044"
            return go._internal.fmt.Fmt_errorf.errorf(("last linebreak was %d, want %d" : go.GoString), new go.AnyInterface(_prev, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_textLength, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1046"
        return (null : go.Error);
    }
