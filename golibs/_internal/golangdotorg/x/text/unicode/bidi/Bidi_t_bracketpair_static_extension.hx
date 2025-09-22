package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_bracketPair_asInterface) class T_bracketPair_static_extension {
    @:keep
    @:tdfield
    static public function string( _b:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair>):go.GoString {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L57"
        return go._internal.fmt.Fmt_sprintf.sprintf(("(%v, %v)" : go.GoString), new go.AnyInterface((@:checkr _b ?? throw "null pointer dereference")._opener, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((@:checkr _b ?? throw "null pointer dereference")._closer, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__();
    }
}
