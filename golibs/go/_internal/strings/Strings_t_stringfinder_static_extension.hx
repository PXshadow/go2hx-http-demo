package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_stringFinder_asInterface) class T_stringFinder_static_extension {
    @:keep
    @:tdfield
    static public function _next( _f:go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder>, _text:go.GoString):go.GoInt {
        @:recv var _f:go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder> = _f;
        var _i = (((@:checkr _f ?? throw "null pointer dereference")._pattern.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L104"
        while ((_i < (_text.length) : Bool)) {
            var _j = (((@:checkr _f ?? throw "null pointer dereference")._pattern.length) - (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L107"
            while (((_j >= (0 : go.GoInt) : Bool) && (_text[(_i : go.GoInt)] == (@:checkr _f ?? throw "null pointer dereference")._pattern[(_j : go.GoInt)]) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L108"
                _i--;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L109"
                _j--;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L111"
            if ((_j < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L112"
                return (_i + (1 : go.GoInt) : go.GoInt);
            };
            _i = (_i + (go._internal.strings.Strings__max._max((@:checkr _f ?? throw "null pointer dereference")._badCharSkip[(_text[(_i : go.GoInt)] : go.GoInt)], (@:checkr _f ?? throw "null pointer dereference")._goodSuffixSkip[(_j : go.GoInt)])) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L116"
        return (-1 : go.GoInt);
    }
}
