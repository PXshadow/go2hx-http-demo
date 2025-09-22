package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:keep @:allow(go._internal.encoding.binary.Binary.T_encoder_asInterface) class T_encoder_static_extension {
    @:keep
    @:tdfield
    static public function _skip( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _v:go._internal.reflect.Reflect_value.Value):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        var _n = (go._internal.encoding.binary.Binary__datasize._dataSize(_v?.__copy__()) : go.GoInt);
        var _zero = ((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__((@:checkr _e ?? throw "null pointer dereference")._offset, ((@:checkr _e ?? throw "null pointer dereference")._offset + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L765"
        if (_zero != null) for (_i => _ in _zero) {
            _zero[(_i : go.GoInt)] = (0 : go.GoUInt8);
        };
        (@:checkr _e ?? throw "null pointer dereference")._offset = ((@:checkr _e ?? throw "null pointer dereference")._offset + (_n) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _value( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _v:go._internal.reflect.Reflect_value.Value):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L684"
        {
            final __value__ = _v.kind();
            if (__value__ == ((17u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var _l = (_v.len() : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L687"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _l : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L688"
                        _e._value(_v.index(_i).__copy__());
                        _i++;
                    };
                };
            } else if (__value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var _t = (_v.type() : go._internal.reflect.Reflect_type_.Type_);
                var _l = (_v.numField() : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L694"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _l : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L696"
                        {
                            var _v = (_v.field(_i).__copy__() : go._internal.reflect.Reflect_value.Value);
                            if ((_v.canSet() || (_t.field(_i).name != ("_" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L697"
                                _e._value(_v.__copy__());
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L699"
                                _e._skip(_v.__copy__());
                            };
                        };
                        _i++;
                    };
                };
            } else if (__value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var _l = (_v.len() : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L705"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _l : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L706"
                        _e._value(_v.index(_i).__copy__());
                        _i++;
                    };
                };
            } else if (__value__ == ((1u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L710"
                _e._bool(_v.bool_());
            } else if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L713"
                {
                    final __value__ = _v.type().kind();
                    if (__value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L715"
                        _e._int8((_v.int_() : go.GoInt8));
                    } else if (__value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L717"
                        _e._int16((_v.int_() : go.GoInt16));
                    } else if (__value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L719"
                        _e._int32((_v.int_() : go.GoInt32));
                    } else if (__value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L721"
                        _e._int64(_v.int_());
                    };
                };
            } else if (__value__ == ((7u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((12u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L725"
                {
                    final __value__ = _v.type().kind();
                    if (__value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L727"
                        _e._uint8((_v.uint() : go.GoUInt8));
                    } else if (__value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L729"
                        _e._uint16((_v.uint() : go.GoUInt16));
                    } else if (__value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L731"
                        _e._uint32((_v.uint() : go.GoUInt32));
                    } else if (__value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L733"
                        _e._uint64(_v.uint());
                    };
                };
            } else if (__value__ == ((13u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((14u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L737"
                {
                    final __value__ = _v.type().kind();
                    if (__value__ == ((13u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L739"
                        _e._uint32(go._internal.math.Math_float32bits.float32bits((_v.float_() : go.GoFloat32)));
                    } else if (__value__ == ((14u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L741"
                        _e._uint64(go._internal.math.Math_float64bits.float64bits(_v.float_()));
                    };
                };
            } else if (__value__ == ((15u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((16u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L745"
                {
                    final __value__ = _v.type().kind();
                    if (__value__ == ((15u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        var _x = (_v.complex() : go.GoComplex128);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L748"
                        _e._uint32(go._internal.math.Math_float32bits.float32bits(((_x : go.GoComplex128).real : go.GoFloat32)));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L749"
                        _e._uint32(go._internal.math.Math_float32bits.float32bits(((_x : go.GoComplex128).imag : go.GoFloat32)));
                    } else if (__value__ == ((16u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        var _x = (_v.complex() : go.GoComplex128);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L752"
                        _e._uint64(go._internal.math.Math_float64bits.float64bits((_x : go.GoComplex128).real));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L753"
                        _e._uint64(go._internal.math.Math_float64bits.float64bits((_x : go.GoComplex128).imag));
                    };
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _int64( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoInt64):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L612"
        _e._uint64((_x : go.GoUInt64));
    }
    @:keep
    @:tdfield
    static public function _int32( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoInt32):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L608"
        _e._uint32((_x : go.GoUInt32));
    }
    @:keep
    @:tdfield
    static public function _int16( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoInt16):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L604"
        _e._uint16((_x : go.GoUInt16));
    }
    @:keep
    @:tdfield
    static public function _int8( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoInt8):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L600"
        _e._uint8((_x : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function _uint64( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoUInt64):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L594"
        (@:checkr _e ?? throw "null pointer dereference")._order.putUint64(((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__((@:checkr _e ?? throw "null pointer dereference")._offset, ((@:checkr _e ?? throw "null pointer dereference")._offset + (8 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), _x);
        (@:checkr _e ?? throw "null pointer dereference")._offset = ((@:checkr _e ?? throw "null pointer dereference")._offset + ((8 : go.GoInt)) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _uint32( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoUInt32):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L583"
        (@:checkr _e ?? throw "null pointer dereference")._order.putUint32(((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__((@:checkr _e ?? throw "null pointer dereference")._offset, ((@:checkr _e ?? throw "null pointer dereference")._offset + (4 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), _x);
        (@:checkr _e ?? throw "null pointer dereference")._offset = ((@:checkr _e ?? throw "null pointer dereference")._offset + ((4 : go.GoInt)) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _uint16( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoUInt16):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L572"
        (@:checkr _e ?? throw "null pointer dereference")._order.putUint16(((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__((@:checkr _e ?? throw "null pointer dereference")._offset, ((@:checkr _e ?? throw "null pointer dereference")._offset + (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), _x);
        (@:checkr _e ?? throw "null pointer dereference")._offset = ((@:checkr _e ?? throw "null pointer dereference")._offset + ((2 : go.GoInt)) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _uint8( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:go.GoUInt8):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        (@:checkr _e ?? throw "null pointer dereference")._buf[((@:checkr _e ?? throw "null pointer dereference")._offset : go.GoInt)] = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L562"
        (@:checkr _e ?? throw "null pointer dereference")._offset++;
    }
    @:keep
    @:tdfield
    static public function _bool( _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>, _x:Bool):Void {
        @:recv var _e:go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L546"
        if (_x) {
            (@:checkr _e ?? throw "null pointer dereference")._buf[((@:checkr _e ?? throw "null pointer dereference")._offset : go.GoInt)] = (1 : go.GoUInt8);
        } else {
            (@:checkr _e ?? throw "null pointer dereference")._buf[((@:checkr _e ?? throw "null pointer dereference")._offset : go.GoInt)] = (0 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L551"
        (@:checkr _e ?? throw "null pointer dereference")._offset++;
    }
}
