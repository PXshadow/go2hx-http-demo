package go._internal.reflect;
class Value_asInterface {
    @:keep
    public dynamic function equal(_u:go._internal.reflect.Reflect_value.Value):Bool return @:_0 __self__.value.equal(_u);
    @:keep
    public dynamic function comparable_():Bool return @:_0 __self__.value.comparable_();
    @:keep
    public dynamic function canConvert(_t:go._internal.reflect.Reflect_type_.Type_):Bool return @:_0 __self__.value.canConvert(_t);
    @:keep
    public dynamic function convert(_t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.convert(_t);
    @:keep
    public dynamic function clear():Void @:_0 __self__.value.clear();
    @:keep
    public dynamic function grow(_n:go.GoInt):Void @:_0 __self__.value.grow(_n);
    @:keep
    public dynamic function unsafePointer():go._internal.unsafe.Unsafe.UnsafePointer return @:_0 __self__.value.unsafePointer();
    @:keep
    public dynamic function unsafeAddr():go.GoUIntptr return @:_0 __self__.value.unsafeAddr();
    @:keep
    public dynamic function uint():go.GoUInt64 return @:_0 __self__.value.uint();
    @:keep
    public dynamic function canUint():Bool return @:_0 __self__.value.canUint();
    @:keep
    public dynamic function type():go._internal.reflect.Reflect_type_.Type_ return @:_0 __self__.value.type();
    @:keep
    public dynamic function trySend(_x:go._internal.reflect.Reflect_value.Value):Bool return @:_0 __self__.value.trySend(_x);
    @:keep
    public dynamic function tryRecv():{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : Bool; } return @:_0 __self__.value.tryRecv();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function slice3(_i:go.GoInt, _j:go.GoInt, _k:go.GoInt):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.slice3(_i, _j, _k);
    @:keep
    public dynamic function slice(_i:go.GoInt, _j:go.GoInt):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.slice(_i, _j);
    @:keep
    public dynamic function setString(_x:go.GoString):Void @:_0 __self__.value.setString(_x);
    @:keep
    public dynamic function setPointer(_x:go._internal.unsafe.Unsafe.UnsafePointer):Void @:_0 __self__.value.setPointer(_x);
    @:keep
    public dynamic function setUint(_x:go.GoUInt64):Void @:_0 __self__.value.setUint(_x);
    @:keep
    public dynamic function setMapIndex(_key:go._internal.reflect.Reflect_value.Value, _elem:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value.setMapIndex(_key, _elem);
    @:keep
    public dynamic function setCap(_n:go.GoInt):Void @:_0 __self__.value.setCap(_n);
    @:keep
    public dynamic function setLen(_n:go.GoInt):Void @:_0 __self__.value.setLen(_n);
    @:keep
    public dynamic function setInt(_x:go.GoInt64):Void @:_0 __self__.value.setInt(_x);
    @:keep
    public dynamic function setFloat(_x:go.GoFloat64):Void @:_0 __self__.value.setFloat(_x);
    @:keep
    public dynamic function setComplex(_x:go.GoComplex128):Void @:_0 __self__.value.setComplex(_x);
    @:keep
    public dynamic function setBytes(_x:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.setBytes(_x);
    @:keep
    public dynamic function setBool(_x:Bool):Void @:_0 __self__.value.setBool(_x);
    @:keep
    public dynamic function set(_x:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value.set(_x);
    @:keep
    public dynamic function send(_x:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value.send(_x);
    @:keep
    public dynamic function recv():{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : Bool; } return @:_0 __self__.value.recv();
    @:keep
    public dynamic function pointer():go.GoUIntptr return @:_0 __self__.value.pointer();
    @:keep
    public dynamic function overflowUint(_x:go.GoUInt64):Bool return @:_0 __self__.value.overflowUint(_x);
    @:keep
    public dynamic function overflowInt(_x:go.GoInt64):Bool return @:_0 __self__.value.overflowInt(_x);
    @:keep
    public dynamic function overflowFloat(_x:go.GoFloat64):Bool return @:_0 __self__.value.overflowFloat(_x);
    @:keep
    public dynamic function overflowComplex(_x:go.GoComplex128):Bool return @:_0 __self__.value.overflowComplex(_x);
    @:keep
    public dynamic function numField():go.GoInt return @:_0 __self__.value.numField();
    @:keep
    public dynamic function methodByName(_name:go.GoString):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.methodByName(_name);
    @:keep
    public dynamic function numMethod():go.GoInt return @:_0 __self__.value.numMethod();
    @:keep
    public dynamic function method(_i:go.GoInt):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.method(_i);
    @:keep
    public dynamic function mapRange():go.Ref<go._internal.reflect.Reflect_mapiter.MapIter> return @:_0 __self__.value.mapRange();
    @:keep
    public dynamic function setIterValue(_iter:go.Ref<go._internal.reflect.Reflect_mapiter.MapIter>):Void @:_0 __self__.value.setIterValue(_iter);
    @:keep
    public dynamic function setIterKey(_iter:go.Ref<go._internal.reflect.Reflect_mapiter.MapIter>):Void @:_0 __self__.value.setIterKey(_iter);
    @:keep
    public dynamic function mapKeys():go.Slice<go._internal.reflect.Reflect_value.Value> return @:_0 __self__.value.mapKeys();
    @:keep
    public dynamic function mapIndex(_key:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.mapIndex(_key);
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function kind():go._internal.reflect.Reflect_kind.Kind return @:_0 __self__.value.kind();
    @:keep
    public dynamic function setZero():Void @:_0 __self__.value.setZero();
    @:keep
    public dynamic function isZero():Bool return @:_0 __self__.value.isZero();
    @:keep
    public dynamic function isValid():Bool return @:_0 __self__.value.isValid();
    @:keep
    public dynamic function isNil():Bool return @:_0 __self__.value.isNil();
    @:keep
    public dynamic function interfaceData():go.GoArray<go.GoUIntptr> return @:_0 __self__.value.interfaceData();
    @:keep
    public dynamic function interface_():go.AnyInterface return @:_0 __self__.value.interface_();
    @:keep
    public dynamic function canInterface():Bool return @:_0 __self__.value.canInterface();
    @:keep
    public dynamic function int_():go.GoInt64 return @:_0 __self__.value.int_();
    @:keep
    public dynamic function canInt():Bool return @:_0 __self__.value.canInt();
    @:keep
    public dynamic function index(_i:go.GoInt):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.index(_i);
    @:keep
    public dynamic function float_():go.GoFloat64 return @:_0 __self__.value.float_();
    @:keep
    public dynamic function canFloat():Bool return @:_0 __self__.value.canFloat();
    @:keep
    public dynamic function fieldByNameFunc(_match:go.GoString -> Bool):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.fieldByNameFunc(_match);
    @:keep
    public dynamic function fieldByName(_name:go.GoString):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.fieldByName(_name);
    @:keep
    public dynamic function fieldByIndexErr(_index:go.Slice<go.GoInt>):{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : go.Error; } return @:_0 __self__.value.fieldByIndexErr(_index);
    @:keep
    public dynamic function fieldByIndex(_index:go.Slice<go.GoInt>):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.fieldByIndex(_index);
    @:keep
    public dynamic function field(_i:go.GoInt):go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.field(_i);
    @:keep
    public dynamic function elem():go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.elem();
    @:keep
    public dynamic function complex():go.GoComplex128 return @:_0 __self__.value.complex();
    @:keep
    public dynamic function canComplex():Bool return @:_0 __self__.value.canComplex();
    @:keep
    public dynamic function close():Void @:_0 __self__.value.close();
    @:keep
    public dynamic function cap():go.GoInt return @:_0 __self__.value.cap();
    @:keep
    public dynamic function callSlice(_in:go.Slice<go._internal.reflect.Reflect_value.Value>):go.Slice<go._internal.reflect.Reflect_value.Value> return @:_0 __self__.value.callSlice(_in);
    @:keep
    public dynamic function call(_in:go.Slice<go._internal.reflect.Reflect_value.Value>):go.Slice<go._internal.reflect.Reflect_value.Value> return @:_0 __self__.value.call(_in);
    @:keep
    public dynamic function canSet():Bool return @:_0 __self__.value.canSet();
    @:keep
    public dynamic function canAddr():Bool return @:_0 __self__.value.canAddr();
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function bool_():Bool return @:_0 __self__.value.bool_();
    @:keep
    public dynamic function addr():go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.addr();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.reflect.Reflect_valuepointer.ValuePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
