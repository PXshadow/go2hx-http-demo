package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _validatePbTypes(_pairTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1050"
        if ((_pairTypes.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1051"
            return go._internal.fmt.Fmt_errorf.errorf(("pairTypes is null" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1053"
        if (_pairTypes != null) for (_i => _pt in _pairTypes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1054"
            {
                final __value__ = _pt;
                if (__value__ == ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType)) || __value__ == ((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType)) || __value__ == ((2 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType))) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1057"
                    return go._internal.fmt.Fmt_errorf.errorf(("illegal pairType value at %d: %v" : go.GoString), new go.AnyInterface(_i, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_pairTypes[(_i : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_brackettypedott_brackettype.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_brackettypedotT_bracketType)));
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L1060"
        return (null : go.Error);
    }
