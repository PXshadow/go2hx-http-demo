package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _resolvePairedBrackets(_s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>):Void {
        var _p = ({ _sos : (@:checkr _s ?? throw "null pointer dereference")._sos, _openers : go._internal.container.list.List_new_.new_(), _codesIsolatedRun : (@:checkr _s ?? throw "null pointer dereference")._types, _indexes : (@:checkr _s ?? throw "null pointer dereference")._indexes } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer);
        var _dirEmbed = (0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L83"
        if (((@:checkr _s ?? throw "null pointer dereference")._level & (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) != ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level))) {
            _dirEmbed = (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L86"
        _p._locateBrackets((@:checkr (@:checkr _s ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._pairTypes, (@:checkr (@:checkr _s ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._pairValues);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L87"
        _p._resolveBrackets(_dirEmbed, (@:checkr (@:checkr _s ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._initialTypes);
    }
