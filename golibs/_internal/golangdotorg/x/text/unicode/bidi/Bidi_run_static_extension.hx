package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.Run_asInterface) class Run_static_extension {
    @:keep
    @:tdfield
    static public function pos( _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run>):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run> = _r;
        var _start = (0 : go.GoInt), _end = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L317"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; } = { _0 : (@:checkr _r ?? throw "null pointer dereference")._startpos, _1 : (((@:checkr _r ?? throw "null pointer dereference")._startpos + ((@:checkr _r ?? throw "null pointer dereference")._runes.length) : go.GoInt) - (1 : go.GoInt) : go.GoInt) };
            _start = __tmp__._0;
            _end = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function direction( _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L311"
        return (@:checkr _r ?? throw "null pointer dereference")._direction;
    }
    @:keep
    @:tdfield
    static public function bytes( _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run>):go.Slice<go.GoUInt8> {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L301"
        return ((_r.string() : go.GoString) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function string( _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L296"
        return ((@:checkr _r ?? throw "null pointer dereference")._runes : go.GoString)?.__copy__();
    }
}
