package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function validateLabels(_enable:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L88"
        return function(_o:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_options.T_options>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L91"
            if ((((@:checkr _o ?? throw "null pointer dereference")._mapping == null) && _enable : Bool)) {
                (@:checkr _o ?? throw "null pointer dereference")._mapping = _internal.golangdotorg.x.net.idna.Idna__normalize._normalize;
            };
            (@:checkr _o ?? throw "null pointer dereference")._trie = _internal.golangdotorg.x.net.idna.Idna__trie._trie;
            (@:checkr _o ?? throw "null pointer dereference")._checkJoiners = _enable;
            (@:checkr _o ?? throw "null pointer dereference")._checkHyphens = _enable;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L97"
            if (_enable) {
                (@:checkr _o ?? throw "null pointer dereference")._fromPuny = _internal.golangdotorg.x.net.idna.Idna__validatefrompunycode._validateFromPunycode;
            } else {
                (@:checkr _o ?? throw "null pointer dereference")._fromPuny = null;
            };
        };
    }
