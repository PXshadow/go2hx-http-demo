package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _validateTypes(_types:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1015"
        if ((_types.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1016"
            return go._internal.fmt.Fmt_errorf.errorf(("types is null" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1018"
        if ((_types.__slice__(0, ((_types.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>) != null) for (_i => _t in (_types.__slice__(0, ((_types.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1019"
            if (_t == ((7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1020"
                return go._internal.fmt.Fmt_errorf.errorf(("B type before end of paragraph at index: %d" : go.GoString), new go.AnyInterface(_i, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1023"
        return (null : go.Error);
    }
