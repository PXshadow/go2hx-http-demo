package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_run_static_extension.Run_static_extension) @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_run_static_extension.Run_static_extension) class Run {
    public var _runes : go.Slice<go.GoInt32> = (null : go.Slice<go.GoInt32>);
    public var _direction : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
    public var _startpos : go.GoInt = 0;
    public function new(?_runes:go.Slice<go.GoInt32>, ?_direction:_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction, ?_startpos:go.GoInt) {
        if (_runes != null) this._runes = _runes;
        if (_direction != null) this._direction = _direction;
        if (_startpos != null) this._startpos = _startpos;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_runes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }) }, optional : false }, { name : "_direction", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_directiondotdirection.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_directiondotDirection }, optional : false }, { name : "_startpos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new Run(_runes, _direction, _startpos);
    }
}
