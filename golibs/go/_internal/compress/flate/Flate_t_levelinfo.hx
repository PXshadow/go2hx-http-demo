package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_levelinfo_static_extension.T_levelInfo_static_extension) @:using(go._internal.compress.flate.Flate_t_levelinfo_static_extension.T_levelInfo_static_extension) class T_levelInfo {
    public var _level : go.GoInt32 = 0;
    public var _lastFreq : go.GoInt32 = 0;
    public var _nextCharFreq : go.GoInt32 = 0;
    public var _nextPairFreq : go.GoInt32 = 0;
    public var _needed : go.GoInt32 = 0;
    public function new(?_level:go.GoInt32, ?_lastFreq:go.GoInt32, ?_nextCharFreq:go.GoInt32, ?_nextPairFreq:go.GoInt32, ?_needed:go.GoInt32) {
        if (_level != null) this._level = _level;
        if (_lastFreq != null) this._lastFreq = _lastFreq;
        if (_nextCharFreq != null) this._nextCharFreq = _nextCharFreq;
        if (_nextPairFreq != null) this._nextPairFreq = _nextPairFreq;
        if (_needed != null) this._needed = _needed;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_level", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }, { name : "_lastFreq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }, { name : "_nextCharFreq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }, { name : "_nextPairFreq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }, { name : "_needed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_levelInfo(_level, _lastFreq, _nextCharFreq, _nextPairFreq, _needed);
    }
}
