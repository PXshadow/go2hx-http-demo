package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function lookup(_s:go.Slice<go.GoUInt8>):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } {
        var _p = ({} : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _sz = (0 : go.GoInt);
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L87"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L89"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : ({ _entry : _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidivalues._bidiValues[(_c0 : go.GoInt)] } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                _p = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (194 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L91"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                _p = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L93"
            if (((_s.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L94"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (0 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L98"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L99"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L101"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : ({ _entry : _internal.golangdotorg.x.text.unicode.bidi.Bidi__trie._trie._lookupValue((_i : go.GoUInt32), _c1) } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (2 : go.GoInt) };
                _p = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L103"
            if (((_s.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L104"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (0 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L108"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L109"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L114"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L115"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L117"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : ({ _entry : _internal.golangdotorg.x.text.unicode.bidi.Bidi__trie._trie._lookupValue((_i : go.GoUInt32), _c2), _last : _c2 } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (3 : go.GoInt) };
                _p = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L119"
            if (((_s.length) < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L120"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (0 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L124"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L125"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L130"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L131"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c2 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c3 = (_s[(3 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L136"
            if (((_c3 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c3 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L137"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
                    _p = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L139"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : ({ _entry : _internal.golangdotorg.x.text.unicode.bidi.Bidi__trie._trie._lookupValue((_i : go.GoUInt32), _c3) } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (4 : go.GoInt) };
                _p = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L142"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } = { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties), _1 : (1 : go.GoInt) };
            _p = __tmp__._0;
            _sz = __tmp__._1;
            __tmp__;
        };
    }
