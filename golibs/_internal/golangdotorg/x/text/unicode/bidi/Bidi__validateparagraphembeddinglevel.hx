package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _validateParagraphEmbeddingLevel(_embeddingLevel:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1027"
        if (((_embeddingLevel != ((-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) && _embeddingLevel != ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) : Bool) && (_embeddingLevel != (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1030"
            return go._internal.fmt.Fmt_errorf.errorf(("illegal paragraph embedding level: %d" : go.GoString), new go.AnyInterface(_embeddingLevel, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_leveldott_level.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_leveldotT_level)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1032"
        return (null : go.Error);
    }
