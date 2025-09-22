package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _newParagraph(_types:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>, _pairTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>, _pairValues:go.Slice<go.GoInt32>, _levels:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level):{ var _0 : go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>; var _1 : go.Error; } {
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L105"
        {
            _err = _internal.golangdotorg.x.text.unicode.bidi.Bidi__validatetypes._validateTypes(_types);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L106"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L108"
        {
            _err = _internal.golangdotorg.x.text.unicode.bidi.Bidi__validatepbtypes._validatePbTypes(_pairTypes);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L109"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L111"
        {
            _err = _internal.golangdotorg.x.text.unicode.bidi.Bidi__validatepbvalues._validatePbValues(_pairValues, _pairTypes);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L112"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L114"
        {
            _err = _internal.golangdotorg.x.text.unicode.bidi.Bidi__validateparagraphembeddinglevel._validateParagraphEmbeddingLevel(_levels);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L115"
                return { _0 : null, _1 : _err };
            };
        };
        var _p = (go.Go.setRef(({ _initialTypes : ((null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>).__append__(...(_types : Array<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>), _embeddingLevel : _levels, _pairTypes : _pairTypes, _pairValues : _pairValues, _resultTypes : ((null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>).__append__(...(_types : Array<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>) } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_paragraphdott_paragraph.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_paragraphdotT_paragraph })) : go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L127"
        _p._run();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L128"
        return { _0 : _p, _1 : (null : go.Error) };
    }
