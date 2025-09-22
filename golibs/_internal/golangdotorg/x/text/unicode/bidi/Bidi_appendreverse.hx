package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function appendReverse(_out:go.Slice<go.GoUInt8>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _ret = (new go.Slice<go.GoUInt8>(((_in.length) + (_out.length) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L325"
        _ret.__copyTo__(_out);
        var _inRunes = go._internal.bytes.Bytes_runes.runes(_in);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L328"
        if (_inRunes != null) for (_i => _r in _inRunes) {
            var __tmp__ = _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookuprune.lookupRune(_r), _prop:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = __tmp__._0, __0:go.GoInt = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L330"
            if (_prop.isBracket()) {
                _inRunes[(_i : go.GoInt)] = _prop._reverseBracket(_r);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L335"
        {
            var __tv0 = (0 : go.GoInt), __tv1 = ((_inRunes.length) - (1 : go.GoInt) : go.GoInt);
var _j = __tv1, _i = __tv0;
            while ((_i < _j : Bool)) {
                {
                    final __tmp__0 = _inRunes[(_j : go.GoInt)];
                    final __tmp__1 = _inRunes[(_i : go.GoInt)];
                    final __tmp__2 = _inRunes;
                    final __tmp__3 = (_i : go.GoInt);
                    final __tmp__4 = _inRunes;
                    final __tmp__5 = (_j : go.GoInt);
                    __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                    __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
                };
                {
                    final __tmp__0 = (_i + (1 : go.GoInt) : go.GoInt);
                    final __tmp__1 = (_j - (1 : go.GoInt) : go.GoInt);
                    _i = @:binopAssign __tmp__0;
                    _j = @:binopAssign __tmp__1;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L338"
        (_ret.__slice__((_out.length)) : go.Slice<go.GoUInt8>).__copyTo__((_inRunes : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L340"
        return _ret;
    }
