package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.Class__asInterface) class Class__static_extension {
    @:keep
    @:tdfield
    static public function _in( _c:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_, _set:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):Bool {
        var _set = new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>(_set.length, 0, ..._set);
        @:recv var _c:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L62"
        if (_set != null) for (__0 => _s in _set) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L63"
            if (_c == (_s)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L64"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L67"
        return false;
    }
}
