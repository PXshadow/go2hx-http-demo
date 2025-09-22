package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties_static_extension.Properties_static_extension) @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties_static_extension.Properties_static_extension) class Properties {
    public var _entry : go.GoUInt8 = 0;
    public var _last : go.GoUInt8 = 0;
    public function new(?_entry:go.GoUInt8, ?_last:go.GoUInt8) {
        if (_entry != null) this._entry = _entry;
        if (_last != null) this._last = _last;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_entry", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_last", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new Properties(_entry, _last);
    }
}
