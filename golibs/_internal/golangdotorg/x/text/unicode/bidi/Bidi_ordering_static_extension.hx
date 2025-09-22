package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.Ordering_asInterface) class Ordering_static_extension {
    @:keep
    @:tdfield
    static public function run( _o:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering>, _i:go.GoInt):_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run {
        @:recv var _o:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering> = _o;
        var _r = ({ _runes : (@:checkr _o ?? throw "null pointer dereference")._runes[(_i : go.GoInt)], _direction : (@:checkr _o ?? throw "null pointer dereference")._directions[(_i : go.GoInt)], _startpos : (@:checkr _o ?? throw "null pointer dereference")._startpos[(_i : go.GoInt)] } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L277"
        return _r?.__copy__();
    }
    @:keep
    @:tdfield
    static public function numRuns( _o:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering>):go.GoInt {
        @:recv var _o:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L267"
        return ((@:checkr _o ?? throw "null pointer dereference")._runes.length);
    }
    @:keep
    @:tdfield
    static public function direction( _o:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction {
        @:recv var _o:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L262"
        return (@:checkr _o ?? throw "null pointer dereference")._directions[(0 : go.GoInt)];
    }
}
