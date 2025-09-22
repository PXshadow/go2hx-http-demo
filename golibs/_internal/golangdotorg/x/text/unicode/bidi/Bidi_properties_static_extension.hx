package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.Properties_asInterface) class Properties_static_extension {
    @:keep
    @:tdfield
    static public function _reverseBracket( _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties, _r:go.GoInt32):go.GoInt32 {
        @:recv var _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L45"
        return (_internal.golangdotorg.x.text.unicode.bidi.Bidi__xormasks._xorMasks[((_p._entry >> (5i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)] ^ _r : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function isOpeningBracket( _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties):Bool {
        @:recv var _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L41"
        return (_p._entry & (16 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function isBracket( _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties):Bool {
        @:recv var _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L37"
        return (_p._entry & (240 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function class_( _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties):_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ {
        @:recv var _p:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = _p?.__copy__();
        var _c = ((_p._entry & (15 : go.GoUInt8) : go.GoUInt8) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L30"
        if (_c == ((14u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
            _c = _internal.golangdotorg.x.text.unicode.bidi.Bidi__controlbytetoclass._controlByteToClass[((_p._last & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/prop.go#L33"
        return _c;
    }
}
