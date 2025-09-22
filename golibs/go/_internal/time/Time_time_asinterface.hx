package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
class Time_asInterface {
    @:keep
    public dynamic function round(_d:go._internal.time.Time_duration.Duration):go._internal.time.Time_time.Time return @:_0 __self__.value.round(_d);
    @:keep
    public dynamic function truncate(_d:go._internal.time.Time_duration.Duration):go._internal.time.Time_time.Time return @:_0 __self__.value.truncate(_d);
    @:keep
    public dynamic function isDST():Bool return @:_0 __self__.value.isDST();
    @:keep
    public dynamic function unmarshalText(_data:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalText(_data);
    @:keep
    public dynamic function marshalText():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalText();
    @:keep
    public dynamic function unmarshalJSON(_data:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalJSON(_data);
    @:keep
    public dynamic function marshalJSON():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalJSON();
    @:keep
    public dynamic function gobDecode(_data:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.gobDecode(_data);
    @:keep
    public dynamic function gobEncode():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.gobEncode();
    @:keep
    public dynamic function unmarshalBinary(_data:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalBinary(_data);
    @:keep
    public dynamic function marshalBinary():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalBinary();
    @:keep
    public dynamic function unixNano():go.GoInt64 return @:_0 __self__.value.unixNano();
    @:keep
    public dynamic function unixMicro():go.GoInt64 return @:_0 __self__.value.unixMicro();
    @:keep
    public dynamic function unixMilli():go.GoInt64 return @:_0 __self__.value.unixMilli();
    @:keep
    public dynamic function unix():go.GoInt64 return @:_0 __self__.value.unix();
    @:keep
    public dynamic function zoneBounds():{ var _0 : go._internal.time.Time_time.Time; var _1 : go._internal.time.Time_time.Time; } return @:_0 __self__.value.zoneBounds();
    @:keep
    public dynamic function zone():{ var _0 : go.GoString; var _1 : go.GoInt; } return @:_0 __self__.value.zone();
    @:keep
    public dynamic function location():go.Ref<go._internal.time.Time_location.Location> return @:_0 __self__.value.location();
    @:keep
    public dynamic function in_(_loc:go.Ref<go._internal.time.Time_location.Location>):go._internal.time.Time_time.Time return @:_0 __self__.value.in_(_loc);
    @:keep
    public dynamic function local():go._internal.time.Time_time.Time return @:_0 __self__.value.local();
    @:keep
    public dynamic function uTC():go._internal.time.Time_time.Time return @:_0 __self__.value.uTC();
    @:keep
    public dynamic function _date(_full:Bool):{ var _0 : go.GoInt; var _1 : go._internal.time.Time_month.Month; var _2 : go.GoInt; var _3 : go.GoInt; } return @:_0 __self__.value._date(_full);
    @:keep
    public dynamic function addDate(_years:go.GoInt, _months:go.GoInt, _days:go.GoInt):go._internal.time.Time_time.Time return @:_0 __self__.value.addDate(_years, _months, _days);
    @:keep
    public dynamic function sub(_u:go._internal.time.Time_time.Time):go._internal.time.Time_duration.Duration return @:_0 __self__.value.sub(_u);
    @:keep
    public dynamic function add(_d:go._internal.time.Time_duration.Duration):go._internal.time.Time_time.Time return @:_0 __self__.value.add(_d);
    @:keep
    public dynamic function yearDay():go.GoInt return @:_0 __self__.value.yearDay();
    @:keep
    public dynamic function nanosecond():go.GoInt return @:_0 __self__.value.nanosecond();
    @:keep
    public dynamic function second():go.GoInt return @:_0 __self__.value.second();
    @:keep
    public dynamic function minute():go.GoInt return @:_0 __self__.value.minute();
    @:keep
    public dynamic function hour():go.GoInt return @:_0 __self__.value.hour();
    @:keep
    public dynamic function clock():{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; } return @:_0 __self__.value.clock();
    @:keep
    public dynamic function iSOWeek():{ var _0 : go.GoInt; var _1 : go.GoInt; } return @:_0 __self__.value.iSOWeek();
    @:keep
    public dynamic function weekday():go._internal.time.Time_weekday.Weekday return @:_0 __self__.value.weekday();
    @:keep
    public dynamic function day():go.GoInt return @:_0 __self__.value.day();
    @:keep
    public dynamic function month():go._internal.time.Time_month.Month return @:_0 __self__.value.month();
    @:keep
    public dynamic function year():go.GoInt return @:_0 __self__.value.year();
    @:keep
    public dynamic function date():{ var _0 : go.GoInt; var _1 : go._internal.time.Time_month.Month; var _2 : go.GoInt; } return @:_0 __self__.value.date();
    @:keep
    public dynamic function _locabs():{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoUInt64; } return @:_0 __self__.value._locabs();
    @:keep
    public dynamic function _abs():go.GoUInt64 return @:_0 __self__.value._abs();
    @:keep
    public dynamic function isZero():Bool return @:_0 __self__.value.isZero();
    @:keep
    public dynamic function equal(_u:go._internal.time.Time_time.Time):Bool return @:_0 __self__.value.equal(_u);
    @:keep
    public dynamic function compare(_u:go._internal.time.Time_time.Time):go.GoInt return @:_0 __self__.value.compare(_u);
    @:keep
    public dynamic function before(_u:go._internal.time.Time_time.Time):Bool return @:_0 __self__.value.before(_u);
    @:keep
    public dynamic function after(_u:go._internal.time.Time_time.Time):Bool return @:_0 __self__.value.after(_u);
    @:keep
    public dynamic function _mono():go.GoInt64 return @:_0 __self__.value._mono();
    @:keep
    public dynamic function _setMono(_m:go.GoInt64):Void @:_0 __self__.value._setMono(_m);
    @:keep
    public dynamic function _stripMono():Void @:_0 __self__.value._stripMono();
    @:keep
    public dynamic function _setLoc(_loc:go.Ref<go._internal.time.Time_location.Location>):Void @:_0 __self__.value._setLoc(_loc);
    @:keep
    public dynamic function _addSec(_d:go.GoInt64):Void @:_0 __self__.value._addSec(_d);
    @:keep
    public dynamic function _unixSec():go.GoInt64 return @:_0 __self__.value._unixSec();
    @:keep
    public dynamic function _sec():go.GoInt64 return @:_0 __self__.value._sec();
    @:keep
    public dynamic function _nsec():go.GoInt32 return @:_0 __self__.value._nsec();
    @:keep
    public dynamic function _appendStrictRFC3339(_b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._appendStrictRFC3339(_b);
    @:keep
    public dynamic function _appendFormatRFC3339(_b:go.Slice<go.GoUInt8>, _nanos:Bool):go.Slice<go.GoUInt8> return @:_0 __self__.value._appendFormatRFC3339(_b, _nanos);
    @:keep
    public dynamic function _appendFormat(_b:go.Slice<go.GoUInt8>, _layout:go.GoString):go.Slice<go.GoUInt8> return @:_0 __self__.value._appendFormat(_b, _layout);
    @:keep
    public dynamic function appendFormat(_b:go.Slice<go.GoUInt8>, _layout:go.GoString):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendFormat(_b, _layout);
    @:keep
    public dynamic function format(_layout:go.GoString):go.GoString return @:_0 __self__.value.format(_layout);
    @:keep
    public dynamic function goString():go.GoString return @:_0 __self__.value.goString();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.time.Time_timepointer.TimePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
