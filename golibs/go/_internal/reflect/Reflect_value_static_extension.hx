package go._internal.reflect;
@:keep @:allow(go._internal.reflect.Reflect.Value_asInterface) class Value_static_extension {
    @:keep
    @:tdfield
    static public function equal( _v:go._internal.reflect.Reflect_value.Value, _u:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.equal is not yet implemented";
    @:keep
    @:tdfield
    static public function comparable_( _v:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.comparable_ is not yet implemented";
    @:keep
    @:tdfield
    static public function canConvert( _v:go._internal.reflect.Reflect_value.Value, _t:go._internal.reflect.Reflect_type_.Type_):Bool throw "Value:reflect.canConvert is not yet implemented";
    @:keep
    @:tdfield
    static public function convert( _v:go._internal.reflect.Reflect_value.Value, _t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_value.Value throw "Value:reflect.convert is not yet implemented";
    @:keep
    @:tdfield
    static public function clear( _v:go._internal.reflect.Reflect_value.Value):Void throw "Value:reflect.clear is not yet implemented";
    @:keep
    @:tdfield
    static public function grow( _v:go._internal.reflect.Reflect_value.Value, _n:go.GoInt):Void throw "Value:reflect.grow is not yet implemented";
    @:keep
    @:tdfield
    static public function unsafePointer( _v:go._internal.reflect.Reflect_value.Value):go._internal.unsafe.Unsafe.UnsafePointer throw "Value:reflect.unsafePointer is not yet implemented";
    @:keep
    @:tdfield
    static public function unsafeAddr( _v:go._internal.reflect.Reflect_value.Value):go.GoUIntptr throw "Value:reflect.unsafeAddr is not yet implemented";
    @:keep
    @:tdfield
    static public function uint( _v:go._internal.reflect.Reflect_value.Value):go.GoUInt64 {
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final value:go.GoUInt64 = switch _v.kind() {
            case go._internal.internal.reflect.Reflect.KindType.uint:
                (value : go.GoUInt8);
            case go._internal.internal.reflect.Reflect.KindType.uint8:
                (value : go.GoUInt8);
            case go._internal.internal.reflect.Reflect.KindType.uint16:
                (value : go.GoUInt16);
            case go._internal.internal.reflect.Reflect.KindType.uint32:
                (value : go.GoUInt32);
            case go._internal.internal.reflect.Reflect.KindType.uint64:
                (value : go.GoUInt64);
            case go._internal.internal.reflect.Reflect.KindType.uintptr:
                new go.GoUIntptr(value);
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Uint", _v.kind());
        };
        return value;
    }
    @:keep
    @:tdfield
    static public function canUint( _v:go._internal.reflect.Reflect_value.Value):Bool {
        return switch _v.kind() {
            case go._internal.internal.reflect.Reflect.KindType.uint, go._internal.internal.reflect.Reflect.KindType.uint8, go._internal.internal.reflect.Reflect.KindType.uint16, go._internal.internal.reflect.Reflect.KindType.uint32, go._internal.internal.reflect.Reflect.KindType.uint64, go._internal.internal.reflect.Reflect.KindType.uintptr:
                true;
            default:
                false;
        };
    }
    @:keep
    @:tdfield
    static public function type( _v:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_type_.Type_ {
        if (@:privateAccess _v.value == null) {
            var t = new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.invalidType);
            return @:privateAccess new go._internal.internal.reflect.Reflect._Type_asInterface(go.Go.pointer(t), t);
        };
        return @:privateAccess new go._internal.internal.reflect.Reflect._Type_asInterface(go.Go.pointer(_v.value.type), _v.value.type);
    }
    @:keep
    @:tdfield
    static public function trySend( _v:go._internal.reflect.Reflect_value.Value, _x:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.trySend is not yet implemented";
    @:keep
    @:tdfield
    static public function tryRecv( _v:go._internal.reflect.Reflect_value.Value):{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : Bool; } throw "Value:reflect.tryRecv is not yet implemented";
    @:keep
    @:tdfield
    static public function string( _v:go._internal.reflect.Reflect_value.Value):go.GoString {
        if (@:privateAccess _v.value == null) {
            return "<invalid Value>";
        };
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final underlyingType = go._internal.internal.reflect.Reflect.getUnderlying(t);
        switch (underlyingType) {
            case go._internal.internal.reflect.GoType.basic(kind):
                switch kind {
                case string_kind:
                    return value;
                default:
                    final _ = false;
            };
            default:
                final _ = false;
        };
        return "<" + _v.type().string() + " Value>";
    }
    @:keep
    @:tdfield
    static public function slice3( _v:go._internal.reflect.Reflect_value.Value, _i:go.GoInt, _j:go.GoInt, _k:go.GoInt):go._internal.reflect.Reflect_value.Value throw "Value:reflect.slice3 is not yet implemented";
    @:keep
    @:tdfield
    static public function slice( _v:go._internal.reflect.Reflect_value.Value, _i:go.GoInt, _j:go.GoInt):go._internal.reflect.Reflect_value.Value {
        var value = @:privateAccess _v.value.value;
        var t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        switch t {
            case go._internal.internal.reflect.GoType.arrayType(elem, _):
                t = go._internal.internal.reflect.GoType.sliceType(elem);
            case go._internal.internal.reflect.GoType.named(path, methods, go._internal.internal.reflect.GoType.arrayType(elem, _), alias, params):
                t = go._internal.internal.reflect.GoType.named(path, methods, go._internal.internal.reflect.GoType.sliceType(elem), alias, params);
            default:
                final _ = false;
        };
        final k = _v.kind();
        value = switch k {
            case go._internal.internal.reflect.Reflect.KindType.slice:
                (value : go.Slice<Dynamic>).__slice__(_i, _j);
            case go._internal.internal.reflect.Reflect.KindType.array:
                (value : go.GoArray<Dynamic>).__slice__(_i, _j);
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Slice", k);
        };
        return new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(value, new go._internal.internal.reflect.Reflect._Type(t)));
    }
    @:keep
    @:tdfield
    static public function setString( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoString):Void {
        @:privateAccess _v.value.value = _x;
        go._internal.internal.reflect.Reflect._set(_v);
    }
    @:keep
    @:tdfield
    static public function setPointer( _v:go._internal.reflect.Reflect_value.Value, _x:go._internal.unsafe.Unsafe.UnsafePointer):Void throw "Value:reflect.setPointer is not yet implemented";
    @:keep
    @:tdfield
    static public function setUint( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoUInt64):Void {
        final k = _v.kind();
        @:privateAccess _v.value.value = switch k {
            case go._internal.internal.reflect.Reflect.KindType.int8:
                (_x : go.GoInt8);
            case go._internal.internal.reflect.Reflect.KindType.int16:
                (_x : go.GoInt16);
            case go._internal.internal.reflect.Reflect.KindType.int32:
                (_x : go.GoInt32);
            case go._internal.internal.reflect.Reflect.KindType.int64:
                (_x : go.GoInt64);
            case go._internal.internal.reflect.Reflect.KindType.int:
                (_x : go.GoInt);
            case go._internal.internal.reflect.Reflect.KindType.uint8:
                (_x : go.GoUInt8);
            case go._internal.internal.reflect.Reflect.KindType.uint16:
                (_x : go.GoUInt16);
            case go._internal.internal.reflect.Reflect.KindType.uint32:
                (_x : go.GoUInt32);
            case go._internal.internal.reflect.Reflect.KindType.uint64:
                (_x : go.GoUInt64);
            case go._internal.internal.reflect.Reflect.KindType.uint:
                (_x : go.GoUInt);
            case go._internal.internal.reflect.Reflect.KindType.uintptr:
                new go.GoUIntptr(_x);
            default:
                throw "unknown setUInt kind: " + k.string();
        };
        go._internal.internal.reflect.Reflect._set(_v);
    }
    @:keep
    @:tdfield
    static public function setMapIndex( _v:go._internal.reflect.Reflect_value.Value, _key:go._internal.reflect.Reflect_value.Value, _elem:go._internal.reflect.Reflect_value.Value):Void throw "Value:reflect.setMapIndex is not yet implemented";
    @:keep
    @:tdfield
    static public function setCap( _v:go._internal.reflect.Reflect_value.Value, _n:go.GoInt):Void throw "Value:reflect.setCap is not yet implemented";
    @:keep
    @:tdfield
    static public function setLen( _v:go._internal.reflect.Reflect_value.Value, _n:go.GoInt):Void throw "Value:reflect.setLen is not yet implemented";
    @:keep
    @:tdfield
    static public function setInt( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoInt64):Void {
        final k = _v.kind();
        @:privateAccess _v.value.value = switch k {
            case go._internal.internal.reflect.Reflect.KindType.int8:
                (_x : go.GoInt8);
            case go._internal.internal.reflect.Reflect.KindType.int16:
                (_x : go.GoInt16);
            case go._internal.internal.reflect.Reflect.KindType.int32:
                (_x : go.GoInt32);
            case go._internal.internal.reflect.Reflect.KindType.int64:
                (_x : go.GoInt64);
            case go._internal.internal.reflect.Reflect.KindType.int:
                (_x : go.GoInt);
            case go._internal.internal.reflect.Reflect.KindType.uint8:
                (_x : go.GoUInt8);
            case go._internal.internal.reflect.Reflect.KindType.uint16:
                (_x : go.GoUInt16);
            case go._internal.internal.reflect.Reflect.KindType.uint32:
                (_x : go.GoUInt32);
            case go._internal.internal.reflect.Reflect.KindType.uint64:
                (_x : go.GoUInt64);
            case go._internal.internal.reflect.Reflect.KindType.uint:
                (_x : go.GoUInt);
            default:
                throw "unknown setInt kind: " + k.string();
        };
        go._internal.internal.reflect.Reflect._set(_v);
    }
    @:keep
    @:tdfield
    static public function setFloat( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoFloat64):Void {
        final k = _v.kind();
        @:privateAccess _v.value.value = switch k {
            case go._internal.internal.reflect.Reflect.KindType.float32:
                (_x : go.GoFloat32);
            case go._internal.internal.reflect.Reflect.KindType.float64:
                (_x : go.GoFloat64);
            default:
                throw "unknown setFloat kind: " + k.string();
        };
        go._internal.internal.reflect.Reflect._set(_v);
    }
    @:keep
    @:tdfield
    static public function setComplex( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoComplex128):Void {
        final k = _v.kind();
        @:privateAccess _v.value.value = switch k {
            case go._internal.internal.reflect.Reflect.KindType.complex64:
                (_x : go.GoComplex64);
            case go._internal.internal.reflect.Reflect.KindType.complex128:
                (_x : go.GoComplex128);
            default:
                throw "unknown setFloat kind: " + k.string();
        };
        go._internal.internal.reflect.Reflect._set(_v);
    }
    @:keep
    @:tdfield
    static public function setBytes( _v:go._internal.reflect.Reflect_value.Value, _x:go.Slice<go.GoUInt8>):Void throw "Value:reflect.setBytes is not yet implemented";
    @:keep
    @:tdfield
    static public function setBool( _v:go._internal.reflect.Reflect_value.Value, _x:Bool):Void {
        @:privateAccess _v.value.value = _x;
        go._internal.internal.reflect.Reflect._set(_v);
    }
    @:keep
    @:tdfield
    static public function set( _v:go._internal.reflect.Reflect_value.Value, _x:go._internal.reflect.Reflect_value.Value):Void {
        var value = @:privateAccess _x.value.value;
        final gt = @:privateAccess _x.value.type._common();
        if (value != null) {
            final cl = std.Type.getClassName(std.Type.getClass(value));
            if (std.StringTools.endsWith(cl, "_asInterface")) {
                value = (value : Dynamic).__underlying__().value;
            };
        };
        final k = _v.kind();
        switch k {
            case go._internal.internal.reflect.Reflect.KindType.struct:
                switch go._internal.internal.reflect.Reflect.getUnderlying(gt) {
                case structType(fields):
                    for (field in fields) {
                    final fieldValue = std.Reflect.field(value, field.name);
                    std.Reflect.setField(value, field.name, fieldValue);
                };
                default:
                    final _ = false;
            };
            case go._internal.internal.reflect.Reflect.KindType.int8:
                _v.setInt((value : go.GoInt8));
            case go._internal.internal.reflect.Reflect.KindType.int16:
                _v.setInt((value : go.GoInt16));
            case go._internal.internal.reflect.Reflect.KindType.int32:
                _v.setInt((value : go.GoInt32));
            case go._internal.internal.reflect.Reflect.KindType.int64:
                _v.setInt((value : go.GoInt64));
            case go._internal.internal.reflect.Reflect.KindType.int:
                _v.setInt((value : go.GoInt));
            case go._internal.internal.reflect.Reflect.KindType.uint:
                _v.setInt((value : go.GoUInt8));
            case go._internal.internal.reflect.Reflect.KindType.uint16:
                _v.setInt((value : go.GoUInt16));
            case go._internal.internal.reflect.Reflect.KindType.uint32:
                _v.setInt((value : go.GoUInt32));
            case go._internal.internal.reflect.Reflect.KindType.uint64:
                _v.setInt((value : go.GoUInt64));
            case go._internal.internal.reflect.Reflect.KindType.float32:
                _v.setFloat((value : go.GoFloat32));
            case go._internal.internal.reflect.Reflect.KindType.float64:
                _v.setFloat((value : go.GoFloat64));
            case go._internal.internal.reflect.Reflect.KindType.string:
                _v.setString(value);
            case go._internal.internal.reflect.Reflect.KindType.slice:
                var value:Slice<Dynamic> = @:privateAccess _v.value.value;
final x:Slice<Dynamic> = @:privateAccess _x.value.value;
go._internal.internal.reflect.Reflect._set(_v);
            case go._internal.internal.reflect.Reflect.KindType.map:
                var value:haxe.Constraints.IMap<Dynamic, Dynamic> = @:privateAccess _v.value.value;
final x:haxe.Constraints.IMap<Dynamic, Dynamic> = @:privateAccess _x.value.value;
for (key => value in x) {
                value.set(key, value);
            };
go._internal.internal.reflect.Reflect._set(_v);
            default:
                @:privateAccess _v.value = _x.value;
go._internal.internal.reflect.Reflect._set(_v);
        };
    }
    @:keep
    @:tdfield
    static public function send( _v:go._internal.reflect.Reflect_value.Value, _x:go._internal.reflect.Reflect_value.Value):Void throw "Value:reflect.send is not yet implemented";
    @:keep
    @:tdfield
    static public function recv( _v:go._internal.reflect.Reflect_value.Value):{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : Bool; } throw "Value:reflect.recv is not yet implemented";
    @:keep
    @:tdfield
    static public function pointer( _v:go._internal.reflect.Reflect_value.Value):go.GoUIntptr {
        if (@:privateAccess _v.isNil()) return new go.GoUIntptr(0);
        var value = @:privateAccess _v.value.value;
        return new go.GoUIntptr(value != null ? 1 : 0);
    }
    @:keep
    @:tdfield
    static public function overflowUint( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoUInt64):Bool throw "Value:reflect.overflowUint is not yet implemented";
    @:keep
    @:tdfield
    static public function overflowInt( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoInt64):Bool throw "Value:reflect.overflowInt is not yet implemented";
    @:keep
    @:tdfield
    static public function overflowFloat( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoFloat64):Bool throw "Value:reflect.overflowFloat is not yet implemented";
    @:keep
    @:tdfield
    static public function overflowComplex( _v:go._internal.reflect.Reflect_value.Value, _x:go.GoComplex128):Bool throw "Value:reflect.overflowComplex is not yet implemented";
    @:keep
    @:tdfield
    static public function numField( _v:go._internal.reflect.Reflect_value.Value):go.GoInt return _v.type().numField();
    @:keep
    @:tdfield
    static public function methodByName( _v:go._internal.reflect.Reflect_value.Value, _name:go.GoString):go._internal.reflect.Reflect_value.Value throw "Value:reflect.methodByName is not yet implemented";
    @:keep
    @:tdfield
    static public function numMethod( _v:go._internal.reflect.Reflect_value.Value):go.GoInt return _v.type().numMethod();
    @:keep
    @:tdfield
    static public function method( _v:go._internal.reflect.Reflect_value.Value, _i:go.GoInt):go._internal.reflect.Reflect_value.Value throw "Value:reflect.method is not yet implemented";
    @:keep
    @:tdfield
    static public function mapRange( _v:go._internal.reflect.Reflect_value.Value):go.Ref<go._internal.reflect.Reflect_mapiter.MapIter> {
        return new go._internal.reflect.Reflect_mapiter.MapIter(@:privateAccess _v.value.value, @:privateAccess _v.value.type);
    }
    @:keep
    @:tdfield
    static public function setIterValue( _v:go._internal.reflect.Reflect_value.Value, _iter:go.Ref<go._internal.reflect.Reflect_mapiter.MapIter>):Void throw "Value:reflect.setIterValue is not yet implemented";
    @:keep
    @:tdfield
    static public function setIterKey( _v:go._internal.reflect.Reflect_value.Value, _iter:go.Ref<go._internal.reflect.Reflect_mapiter.MapIter>):Void throw "Value:reflect.setIterKey is not yet implemented";
    @:keep
    @:tdfield
    static public function mapKeys( _v:go._internal.reflect.Reflect_value.Value):go.Slice<go._internal.reflect.Reflect_value.Value> throw "Value:reflect.mapKeys is not yet implemented";
    @:keep
    @:tdfield
    static public function mapIndex( _v:go._internal.reflect.Reflect_value.Value, _key:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_value.Value throw "Value:reflect.mapIndex is not yet implemented";
    @:keep
    @:tdfield
    static public function len( _v:go._internal.reflect.Reflect_value.Value):go.GoInt {
        final _v = _v.__copy__();
        var value = @:privateAccess _v.value.value;
        if (value == null) return 0;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final k = _v.kind();
        return switch k {
            case go._internal.internal.reflect.Reflect.KindType.array:
                (value : go.GoArray<Dynamic>).length;
            case go._internal.internal.reflect.Reflect.KindType.chan:
                (value : go.Chan<Dynamic>).length;
            case go._internal.internal.reflect.Reflect.KindType.slice:
                (value : go.Slice<Dynamic>).length;
            case go._internal.internal.reflect.Reflect.KindType.map:
                Lambda.count((value : haxe.Constraints.IMap<Dynamic, Dynamic>));
            case go._internal.internal.reflect.Reflect.KindType.string:
                (value : Dynamic).length;
            default:
                trace(k.string());
throw "not supported";
        };
    }
    @:keep
    @:tdfield
    static public function kind( _v:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_kind.Kind return _v.type().kind();
    @:keep
    @:tdfield
    static public function setZero( _v:go._internal.reflect.Reflect_value.Value):Void throw "Value:reflect.setZero is not yet implemented";
    @:keep
    @:tdfield
    static public function isZero( _v:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.isZero is not yet implemented";
    @:keep
    @:tdfield
    static public function isValid( _v:go._internal.reflect.Reflect_value.Value):Bool {
        if (@:privateAccess _v.value == null) return false;
        if (@:privateAccess _v.value.type._common() != go._internal.internal.reflect.GoType.invalidType) return true;
        return switch @:privateAccess _v.value.type._common() {
            case go._internal.internal.reflect.GoType.basic(go._internal.internal.reflect.BasicKind.untyped_nil_kind):
                false;
            default:
                true;
        };
    }
    @:keep
    @:tdfield
    static public function isNil( _v:go._internal.reflect.Reflect_value.Value):Bool {
        var value = @:privateAccess _v.value.value;
        final k = _v.kind();
        final gt:go._internal.internal.reflect.GoType = (_v.type() : Dynamic)._common();
        return switch k {
            case go._internal.internal.reflect.Reflect.KindType.pointer:
                switch gt {
                case go._internal.internal.reflect.GoType.refType(_):
                    switch std.Type.typeof(value) {
                    case TClass(c):
                        final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) {
                        value = (value : Dynamic).__underlying__().value;
                    };
                    default:
                        final _ = false;
                };
value == null;
                default:
                    if (value == null) {
                    true;
                } else {
                    final b = (value : go.Pointer<Dynamic>).hasSet();
                    trace("hasSet: " + b);
                    b;
                };
            };
            case go._internal.internal.reflect.Reflect.KindType.func:
                value == null;
            case go._internal.internal.reflect.Reflect.KindType.chan:
                value == null;
            case go._internal.internal.reflect.Reflect.KindType.map:
                value == null;
            case go._internal.internal.reflect.Reflect.KindType.slice:
                value == null;
            case go._internal.internal.reflect.Reflect.KindType.interface_:
                value == null;
            case go._internal.internal.reflect.Reflect.KindType.array:
                false;
            case go._internal.internal.reflect.Reflect.KindType.struct:
                false;
            case go._internal.internal.reflect.Reflect.KindType.invalid:
                false;
            case go._internal.internal.reflect.Reflect.KindType.unsafePointer, go._internal.internal.reflect.Reflect.KindType.uintptr:
                value == null;
            case go._internal.internal.reflect.Reflect.KindType.bool, go._internal.internal.reflect.Reflect.KindType.int, go._internal.internal.reflect.Reflect.KindType.int32, go._internal.internal.reflect.Reflect.KindType.int64, go._internal.internal.reflect.Reflect.KindType.float32, go._internal.internal.reflect.Reflect.KindType.float64, go._internal.internal.reflect.Reflect.KindType.int8, go._internal.internal.reflect.Reflect.KindType.int16, go._internal.internal.reflect.Reflect.KindType.uint, go._internal.internal.reflect.Reflect.KindType.uint8, go._internal.internal.reflect.Reflect.KindType.uint16, go._internal.internal.reflect.Reflect.KindType.uint32, go._internal.internal.reflect.Reflect.KindType.uint64, go._internal.internal.reflect.Reflect.KindType.string, go._internal.internal.reflect.Reflect.KindType.complex64, go._internal.internal.reflect.Reflect.KindType.complex128:
                false;
            default:
                throw "nil check not supported kind: " + _v.kind().string();
        };
    }
    @:keep
    @:tdfield
    static public function interfaceData( _v:go._internal.reflect.Reflect_value.Value):go.GoArray<go.GoUIntptr> throw "Value:reflect.interfaceData is not yet implemented";
    @:keep
    @:tdfield
    static public function interface_( _v:go._internal.reflect.Reflect_value.Value):go.AnyInterface return @:privateAccess _v.value;
    @:keep
    @:tdfield
    static public function canInterface( _v:go._internal.reflect.Reflect_value.Value):Bool {
        return true;
    }
    @:keep
    @:tdfield
    static public function int_( _v:go._internal.reflect.Reflect_value.Value):go.GoInt64 {
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final value:go.GoInt64 = switch _v.kind() {
            case go._internal.internal.reflect.Reflect.KindType.int:
                (value : go.GoInt8);
            case go._internal.internal.reflect.Reflect.KindType.int8:
                (value : go.GoInt8);
            case go._internal.internal.reflect.Reflect.KindType.int16:
                (value : go.GoInt16);
            case go._internal.internal.reflect.Reflect.KindType.int32:
                (value : go.GoInt32);
            case go._internal.internal.reflect.Reflect.KindType.int64:
                (value : go.GoInt64);
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Int", _v.kind());
        };
        return value;
    }
    @:keep
    @:tdfield
    static public function canInt( _v:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.canInt is not yet implemented";
    @:keep
    @:tdfield
    static public function index( _v:go._internal.reflect.Reflect_value.Value, _i:go.GoInt):go._internal.reflect.Reflect_value.Value {
        final _v = _v.__copy__();
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final gt = go._internal.internal.reflect.Reflect.getUnderlying(@:privateAccess _v.value.type._common());
        return switch gt {
            case go._internal.internal.reflect.GoType.arrayType(_.get() => elem, _):
                final t = @:privateAccess new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.Reflect.unroll(gt, elem));
final valueInterface = go._internal.internal.reflect.Reflect.asInterfaceValue((value : go.GoArray<Dynamic>)[_i], t._common());
new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(valueInterface, t), value, _i);
            case go._internal.internal.reflect.GoType.sliceType(_.get() => elem):
                final t = @:privateAccess new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.Reflect.unroll(gt, elem));
final valueInterface = go._internal.internal.reflect.Reflect.asInterfaceValue((value : Slice<Dynamic>)[_i], t._common());
final value = new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(valueInterface, t), value, _i);
@:privateAccess value.canAddrBool = true;
value;
            case go._internal.internal.reflect.GoType.basic(kind):
                switch kind {
                case string_kind:
                    var value = value;
if ((value is String)) value = (value : go.GoString);
new go._internal.reflect.Reflect_value.Value(new go.AnyInterface((value : go.GoString)[_i], new go._internal.internal.reflect.Reflect._Type(basic(uint8_kind))));
                default:
                    throw "unsupported basic kind";
            };
            default:
                throw "not supported";
        };
    }
    @:keep
    @:tdfield
    static public function float_( _v:go._internal.reflect.Reflect_value.Value):go.GoFloat64 {
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final value:go.GoFloat64 = switch _v.kind() {
            case go._internal.internal.reflect.Reflect.KindType.float64:
                (value : go.GoFloat64);
            case go._internal.internal.reflect.Reflect.KindType.float32:
                (value : go.GoFloat32);
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Float", _v.kind());
        };
        return value;
    }
    @:keep
    @:tdfield
    static public function canFloat( _v:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.canFloat is not yet implemented";
    @:keep
    @:tdfield
    static public function fieldByNameFunc( _v:go._internal.reflect.Reflect_value.Value, _match:go.GoString -> Bool):go._internal.reflect.Reflect_value.Value throw "Value:reflect.fieldByNameFunc is not yet implemented";
    @:keep
    @:tdfield
    static public function fieldByName( _v:go._internal.reflect.Reflect_value.Value, _name:go.GoString):go._internal.reflect.Reflect_value.Value throw "Value:reflect.fieldByName is not yet implemented";
    @:keep
    @:tdfield
    static public function fieldByIndexErr( _v:go._internal.reflect.Reflect_value.Value, _index:go.Slice<go.GoInt>):{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : go.Error; } throw "Value:reflect.fieldByIndexErr is not yet implemented";
    @:keep
    @:tdfield
    static public function fieldByIndex( _v:go._internal.reflect.Reflect_value.Value, _index:go.Slice<go.GoInt>):go._internal.reflect.Reflect_value.Value throw "Value:reflect.fieldByIndex is not yet implemented";
    @:keep
    @:tdfield
    static public function field( _v:go._internal.reflect.Reflect_value.Value, _i:go.GoInt):go._internal.reflect.Reflect_value.Value {
        final initgt = @:privateAccess _v.value.type._common();
        final gt = @:privateAccess go._internal.internal.reflect.Reflect.getUnderlying(initgt);
        return switch gt {
            case structType(fields):
                final field = fields[_i.toBasic()];
var t = @:privateAccess (cast _v.value.type.field(_i).type : go._internal.internal.reflect.Reflect._Type_asInterface).__type__;
t = new go._internal.internal.reflect.Reflect._Type(@:privateAccess go._internal.internal.reflect.Reflect.unroll(initgt, t._common()));
var value = @:privateAccess _v.value.value;
switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
var fieldValue = std.Reflect.field(value, field.name);
fieldValue = go._internal.internal.reflect.Reflect.asInterfaceValue(fieldValue, t._common());
final valueType = new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(fieldValue, t));
if (field.name.charAt(0) == "_") @:privateAccess valueType.notSetBool = false;
valueType;
            default:
                throw "unsupported: " + gt;
        };
    }
    @:keep
    @:tdfield
    static public function elem( _v:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_value.Value {
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t) && !go._internal.internal.reflect.Reflect.isRef(t) && !go._internal.internal.reflect.Reflect.isPointer(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) {
                    @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.unroll(t, go._internal.internal.reflect.Reflect.getElem(t));
                    value = (value : Dynamic).__underlying__().value;
                };
                default:
                    final _ = false;
            };
        };
        var k = _v.kind();
        switch k {
            case go._internal.internal.reflect.Reflect.KindType.pointer:
                final t = @:privateAccess go._internal.internal.reflect.Reflect.unroll(t, go._internal.internal.reflect.Reflect.getUnderlying(t));
switch t {
                case go._internal.internal.reflect.GoType.refType(_.get() => elem):
                    final value = new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(value, new go._internal.internal.reflect.Reflect._Type(elem)), null);
@:privateAccess value.canAddrBool = true;
return value;
                case go._internal.internal.reflect.GoType.pointerType(_.get() => elem):
                    if (value == null) {
                    final value = new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(elem)), value);
                    @:privateAccess value.canAddrBool = true;
                    return value;
                };
final ptrValue = (value : go.Pointer<Dynamic>).value;
final value = new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(ptrValue, new go._internal.internal.reflect.Reflect._Type(elem)), value);
@:privateAccess value.canAddrBool = true;
return value;
                default:
                    final _ = false;
            };
            case go._internal.internal.reflect.Reflect.KindType.interface_:
                if (value == null) return new go._internal.reflect.Reflect_value.Value();
if (_v.numMethod() != 0) {
                return new go._internal.reflect.Reflect_value.Value(value, @:privateAccess _v.value.type);
            } else {
                final any = @:privateAccess (_v.value.value : AnyInterface);
                final type = any.type;
                return @:privateAccess new go._internal.reflect.Reflect_value.Value(any, type);
            };
        };
        throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Elem", k);
    }
    @:keep
    @:tdfield
    static public function complex( _v:go._internal.reflect.Reflect_value.Value):go.GoComplex128 {
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final value:go.GoComplex128 = switch _v.kind() {
            case go._internal.internal.reflect.Reflect.KindType.complex128, go._internal.internal.reflect.Reflect.KindType.complex64:
                value;
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("Value.Complex", _v.kind());
        };
        return value;
    }
    @:keep
    @:tdfield
    static public function canComplex( _v:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.canComplex is not yet implemented";
    @:keep
    @:tdfield
    static public function close( _v:go._internal.reflect.Reflect_value.Value):Void throw "Value:reflect.close is not yet implemented";
    @:keep
    @:tdfield
    static public function cap( _v:go._internal.reflect.Reflect_value.Value):go.GoInt throw "Value:reflect.cap is not yet implemented";
    @:keep
    @:tdfield
    static public function callSlice( _v:go._internal.reflect.Reflect_value.Value, _in:go.Slice<go._internal.reflect.Reflect_value.Value>):go.Slice<go._internal.reflect.Reflect_value.Value> throw "Value:reflect.callSlice is not yet implemented";
    @:keep
    @:tdfield
    static public function call( _v:go._internal.reflect.Reflect_value.Value, _in:go.Slice<go._internal.reflect.Reflect_value.Value>):go.Slice<go._internal.reflect.Reflect_value.Value> {
        final gt = @:privateAccess go._internal.internal.reflect.Reflect.getUnderlying(_v.value.type._common());
        switch gt {
            case signature(_, _.get() => params, _.get() => out, _):
                final values = new go.Slice<go._internal.reflect.Reflect_value.Value>(0, 0);
std.Reflect.callMethod(null, _v.interface_().value, _in.__toArray__().map( value -> return value.interface_().value));
return values;
            default:
                throw "unsupported: " + gt;
        };
    }
    @:keep
    @:tdfield
    static public function canSet( _v:go._internal.reflect.Reflect_value.Value):Bool throw "Value:reflect.canSet is not yet implemented";
    @:keep
    @:tdfield
    static public function canAddr( _v:go._internal.reflect.Reflect_value.Value):Bool {
        return @:privateAccess _v.canAddrBool;
    }
    @:keep
    @:tdfield
    static public function bytes( _v:go._internal.reflect.Reflect_value.Value):go.Slice<go.GoUInt8> {
        final _v = _v.__copy__();
        var value = @:privateAccess _v.value.value;
        var t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            t = go._internal.internal.reflect.Reflect.getUnderlying(t);
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
            t = @:privateAccess _v.value.type._common();
        };
        switch t {
            case go._internal.internal.reflect.GoType.arrayType(_.get() => elem, _):
                switch elem {
                case go._internal.internal.reflect.GoType.basic(go._internal.internal.reflect.BasicKind.uint8_kind):
                    return (value : go.GoArray<go.GoByte>).__slice__(0);
                default:
                    throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Bytes", @:privateAccess _v.kind());
            };
            case go._internal.internal.reflect.GoType.sliceType(_.get() => elem):
                elem = go._internal.internal.reflect.Reflect.getUnderlying(elem);
switch elem {
                case go._internal.internal.reflect.GoType.basic(go._internal.internal.reflect.BasicKind.uint8_kind):
                    return value;
                default:
                    throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Bytes", @:privateAccess _v.kind());
            };
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Bytes", @:privateAccess _v.kind());
        };
    }
    @:keep
    @:tdfield
    static public function bool_( _v:go._internal.reflect.Reflect_value.Value):Bool {
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final value:Bool = switch _v.kind() {
            case go._internal.internal.reflect.Reflect.KindType.bool:
                value;
            default:
                throw new go._internal.reflect.Reflect_valueerror.ValueError("reflect.Value.Bool", _v.kind());
        };
        return value;
    }
    @:keep
    @:tdfield
    static public function addr( _v:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_value.Value {
        final gt = @:privateAccess go._internal.internal.reflect.GoType.pointerType({ get : () -> return _v.value.type._common() });
        final t = new go._internal.internal.reflect.Reflect._Type(gt);
        return new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(go.Go.pointer(@:privateAccess _v.value.value), t));
    }
}
