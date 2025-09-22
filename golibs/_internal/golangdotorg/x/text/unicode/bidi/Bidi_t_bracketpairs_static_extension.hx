package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_bracketPairs_asInterface) class T_bracketPairs_static_extension {
    @:keep
    @:tdfield
    static public function less( _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L65"
        return (_b[(_i : go.GoInt)]._opener < _b[(_j : go.GoInt)]._opener : Bool);
    }
    @:keep
    @:tdfield
    static public function swap( _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs = _b;
        {
            final __tmp__0 = _b[(_j : go.GoInt)];
            final __tmp__1 = _b[(_i : go.GoInt)];
            final __tmp__2 = _b;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = _b;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function len( _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs):go.GoInt {
        @:recv var _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L63"
        return (_b.length);
    }
}
