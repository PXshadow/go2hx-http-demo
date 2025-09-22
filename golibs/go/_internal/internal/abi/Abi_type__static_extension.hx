package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.Type__asInterface) class Type__static_extension {
    @:keep
    @:tdfield
    static public function key( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_type_.Type_> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L472"
        if (_t.kind() == ((21u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L473"
            return ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_maptype.MapType>).key;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L475"
        return null;
    }
    @:keep
    @:tdfield
    static public function numMethod( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L430"
        if (_t.kind() == ((20u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            var _tt = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L432"
            return _tt.numMethod();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L434"
        return (_t.exportedMethods().length);
    }
    @:keep
    @:tdfield
    static public function exportedMethods( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Slice<go._internal.internal.abi.Abi_method.Method> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        var _ut = _t.uncommon();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L423"
        if (({
            final value = _ut;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L424"
            return (null : go.Slice<go._internal.internal.abi.Abi_method.Method>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L426"
        return _ut.exportedMethods();
    }
    @:keep
    @:tdfield
    static public function fieldAlign( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L413"
        return ((@:checkr _t ?? throw "null pointer dereference").fieldAlign_ : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function align( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L411"
        return ((@:checkr _t ?? throw "null pointer dereference").align_ : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.GoUIntptr {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L408"
        return (@:checkr _t ?? throw "null pointer dereference").size_;
    }
    @:keep
    @:tdfield
    static public function interfaceType( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L401"
        if (_t.kind() != ((20u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L402"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L404"
        return ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType>);
    }
    @:keep
    @:tdfield
    static public function funcType( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_functype.FuncType> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L393"
        if (_t.kind() != ((19u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L394"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L396"
        return ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_functype.FuncType>);
    }
    @:keep
    @:tdfield
    static public function arrayType( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L385"
        if (_t.kind() != ((17u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L386"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L388"
        return ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>);
    }
    @:keep
    @:tdfield
    static public function mapType( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_maptype.MapType> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L377"
        if (_t.kind() != ((21u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L378"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L380"
        return ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_maptype.MapType>);
    }
    @:keep
    @:tdfield
    static public function structType( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_structtype.StructType> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L369"
        if (_t.kind() != ((25u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L370"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L372"
        return ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_structtype.StructType>);
    }
    @:keep
    @:tdfield
    static public function elem( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_type_.Type_> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L347"
        {
            final __value__ = _t.kind();
            if (__value__ == ((17u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                var _tt = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L350"
                return (@:checkr _tt ?? throw "null pointer dereference").elem;
            } else if (__value__ == ((18u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                var _tt = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_chantype.ChanType>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L353"
                return (@:checkr _tt ?? throw "null pointer dereference").elem;
            } else if (__value__ == ((21u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                var _tt = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_maptype.MapType>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L356"
                return (@:checkr _tt ?? throw "null pointer dereference").elem;
            } else if (__value__ == ((22u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                var _tt = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_ptrtype.PtrType>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L359"
                return (@:checkr _tt ?? throw "null pointer dereference").elem;
            } else if (__value__ == ((23u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                var _tt = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_slicetype.SliceType>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L362"
                return (@:checkr _tt ?? throw "null pointer dereference").elem;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L364"
        return null;
    }
    @:keep
    @:tdfield
    static public function uncommon( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L288"
        if (((@:checkr _t ?? throw "null pointer dereference").tFlag & (1 : go._internal.internal.abi.Abi_tflag.TFlag) : go._internal.internal.abi.Abi_tflag.TFlag) == ((0 : go._internal.internal.abi.Abi_tflag.TFlag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L289"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L291"
        {
            final __value__ = _t.kind();
            if (__value__ == ((25u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L293"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_structtypeuncommon.T_structTypeUncommon>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((22u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L299"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8324.T_uncommon___localname___u_8324>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((19u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L305"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8423.T_uncommon___localname___u_8423>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((23u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L311"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8524.T_uncommon___localname___u_8524>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((17u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L317"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8626.T_uncommon___localname___u_8626>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((18u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L323"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8727.T_uncommon___localname___u_8727>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((21u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L329"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8826.T_uncommon___localname___u_8826>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else if (__value__ == ((20u32 : go._internal.internal.abi.Abi_kind.Kind))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L335"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_8930.T_uncommon___localname___u_8930>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            } else {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L341"
                return (go.Go.setRef(((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_t_uncommon___localname___u_9033.T_uncommon___localname___u_9033>)._u, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType })) : go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function chanDir( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go._internal.internal.abi.Abi_chandir.ChanDir {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L279"
        if (_t.kind() == ((18u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            var _ch = ((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_chantype.ChanType>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L281"
            return (@:checkr _ch ?? throw "null pointer dereference").dir;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L283"
        return (0 : go._internal.internal.abi.Abi_chandir.ChanDir);
    }
    @:keep
    @:tdfield
    static public function common( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.Ref<go._internal.internal.abi.Abi_type_.Type_> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L253"
        return _t;
    }
    @:keep
    @:tdfield
    static public function len( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L246"
        if (_t.kind() == ((17u32 : go._internal.internal.abi.Abi_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L247"
            return (((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>).len : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L249"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function gcSlice( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>, _begin:go.GoUIntptr, _end:go.GoUIntptr):go.Slice<go.GoUInt8> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L182"
        return (go._internal.internal.abi.Abi__unsafeslicefor._unsafeSliceFor((@:checkr _t ?? throw "null pointer dereference").gCData, (_end : go.GoInt)).__slice__(_begin) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function isDirectIface( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):Bool {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L178"
        return ((@:checkr _t ?? throw "null pointer dereference").kind_ & (32 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function ifaceIndir( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):Bool {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L173"
        return ((@:checkr _t ?? throw "null pointer dereference").kind_ & (32 : go.GoUInt8) : go.GoUInt8) == ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function pointers( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):Bool {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L169"
        return (@:checkr _t ?? throw "null pointer dereference").ptrBytes != ((new go.GoUIntptr(0) : go.GoUIntptr));
    }
    @:keep
    @:tdfield
    static public function hasName( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):Bool {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L166"
        return ((@:checkr _t ?? throw "null pointer dereference").tFlag & (4 : go._internal.internal.abi.Abi_tflag.TFlag) : go._internal.internal.abi.Abi_tflag.TFlag) != ((0 : go._internal.internal.abi.Abi_tflag.TFlag));
    }
    @:keep
    @:tdfield
    static public function kind( _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_>):go._internal.internal.abi.Abi_kind.Kind {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_type_.Type_> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L163"
        return (((@:checkr _t ?? throw "null pointer dereference").kind_ & (31 : go.GoUInt8) : go.GoUInt8) : go._internal.internal.abi.Abi_kind.Kind);
    }
}
