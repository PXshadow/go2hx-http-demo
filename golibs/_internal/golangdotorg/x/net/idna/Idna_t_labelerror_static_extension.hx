package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
@:keep @:allow(_internal.golangdotorg.x.net.idna.Idna.T_labelError_asInterface) class T_labelError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError):go.GoString {
        @:recv var _e:_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L325"
        return go._internal.fmt.Fmt_sprintf.sprintf(("idna: invalid label %q" : go.GoString), new go.AnyInterface(_e._label, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _code( _e:_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError):go.GoString {
        @:recv var _e:_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L323"
        return _e._code_?.__copy__();
    }
}
