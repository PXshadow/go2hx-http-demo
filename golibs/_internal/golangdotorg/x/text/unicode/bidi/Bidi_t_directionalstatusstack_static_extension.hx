package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_directionalStatusStack_asInterface) class T_directionalStatusStack_static_extension {
    @:keep
    @:tdfield
    static public function _lastDirectionalIsolateStatus( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>):Bool {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L298"
        return (@:checkr _s ?? throw "null pointer dereference")._isolateStatusStack[((@:checkr _s ?? throw "null pointer dereference")._stackCounter - (1 : go.GoInt) : go.GoInt)];
    }
    @:keep
    @:tdfield
    static public function _lastDirectionalOverrideStatus( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L294"
        return (@:checkr _s ?? throw "null pointer dereference")._overrideStatusStack[((@:checkr _s ?? throw "null pointer dereference")._stackCounter - (1 : go.GoInt) : go.GoInt)];
    }
    @:keep
    @:tdfield
    static public function _lastEmbeddingLevel( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L290"
        return (@:checkr _s ?? throw "null pointer dereference")._embeddingLevelStack[((@:checkr _s ?? throw "null pointer dereference")._stackCounter - (1 : go.GoInt) : go.GoInt)];
    }
    @:keep
    @:tdfield
    static public function _push( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>, _level:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level, _overrideStatus:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_, _isolateStatus:Bool):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        (@:checkr _s ?? throw "null pointer dereference")._embeddingLevelStack[((@:checkr _s ?? throw "null pointer dereference")._stackCounter : go.GoInt)] = _level;
        (@:checkr _s ?? throw "null pointer dereference")._overrideStatusStack[((@:checkr _s ?? throw "null pointer dereference")._stackCounter : go.GoInt)] = _overrideStatus;
        (@:checkr _s ?? throw "null pointer dereference")._isolateStatusStack[((@:checkr _s ?? throw "null pointer dereference")._stackCounter : go.GoInt)] = _isolateStatus;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L286"
        (@:checkr _s ?? throw "null pointer dereference")._stackCounter++;
    }
    @:keep
    @:tdfield
    static public function _depth( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>):go.GoInt {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L280"
        return (@:checkr _s ?? throw "null pointer dereference")._stackCounter;
    }
    @:keep
    @:tdfield
    static public function _pop( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L279"
        (@:checkr _s ?? throw "null pointer dereference")._stackCounter--;
    }
    @:keep
    @:tdfield
    static public function _empty( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack> = _s;
        (@:checkr _s ?? throw "null pointer dereference")._stackCounter = (0 : go.GoInt);
    }
}
