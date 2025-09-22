package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function read(_r:go._internal.io.Io_reader.Reader, _order:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _data:go.AnyInterface):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L235"
        {
            var _n = (go._internal.encoding.binary.Binary__intdatasize._intDataSize(_data) : go.GoInt);
            if (_n != ((0 : go.GoInt))) {
                var _bs = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L237"
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_r, _bs), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L238"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L240"
                {
                    final __type__ = _data;
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }))) {
                        var _data:go.Pointer<Bool> = __type__ == null ? (null : go.Pointer<Bool>) : __type__.__underlying__() == null ? (null : go.Pointer<Bool>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<Bool>) : __type__.__underlying__().value);
                        _data.value = _bs[(0 : go.GoInt)] != ((0 : go.GoUInt8));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }))) {
                        var _data:go.Pointer<go.GoInt8> = __type__ == null ? (null : go.Pointer<go.GoInt8>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt8>) : __type__.__underlying__().value);
                        _data.value = (_bs[(0 : go.GoInt)] : go.GoInt8);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                        var _data:go.Pointer<go.GoUInt8> = __type__ == null ? (null : go.Pointer<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt8>) : __type__.__underlying__().value);
                        _data.value = _bs[(0 : go.GoInt)];
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) }))) {
                        var _data:go.Pointer<go.GoInt16> = __type__ == null ? (null : go.Pointer<go.GoInt16>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt16>) : __type__.__underlying__().value);
                        _data.value = (_order.uint16(_bs) : go.GoInt16);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                        var _data:go.Pointer<go.GoUInt16> = __type__ == null ? (null : go.Pointer<go.GoUInt16>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt16>) : __type__.__underlying__().value);
                        _data.value = _order.uint16(_bs);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }))) {
                        var _data:go.Pointer<go.GoInt32> = __type__ == null ? (null : go.Pointer<go.GoInt32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt32>) : __type__.__underlying__().value);
                        _data.value = (_order.uint32(_bs) : go.GoInt32);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                        var _data:go.Pointer<go.GoUInt32> = __type__ == null ? (null : go.Pointer<go.GoUInt32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt32>) : __type__.__underlying__().value);
                        _data.value = _order.uint32(_bs);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }))) {
                        var _data:go.Pointer<go.GoInt64> = __type__ == null ? (null : go.Pointer<go.GoInt64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt64>) : __type__.__underlying__().value);
                        _data.value = (_order.uint64(_bs) : go.GoInt64);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                        var _data:go.Pointer<go.GoUInt64> = __type__ == null ? (null : go.Pointer<go.GoUInt64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt64>) : __type__.__underlying__().value);
                        _data.value = _order.uint64(_bs);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                        var _data:go.Pointer<go.GoFloat32> = __type__ == null ? (null : go.Pointer<go.GoFloat32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoFloat32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoFloat32>) : __type__.__underlying__().value);
                        _data.value = go._internal.math.Math_float32frombits.float32frombits(_order.uint32(_bs));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                        var _data:go.Pointer<go.GoFloat64> = __type__ == null ? (null : go.Pointer<go.GoFloat64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoFloat64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoFloat64>) : __type__.__underlying__().value);
                        _data.value = go._internal.math.Math_float64frombits.float64frombits(_order.uint64(_bs));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }))) {
                        var _data:go.Slice<Bool> = __type__ == null ? (null : go.Slice<Bool>) : __type__.__underlying__() == null ? (null : go.Slice<Bool>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<Bool>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L264"
                        if (_bs != null) for (_i => _x in _bs) {
                            _data[(_i : go.GoInt)] = _x != ((0 : go.GoUInt8));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }))) {
                        var _data:go.Slice<go.GoInt8> = __type__ == null ? (null : go.Slice<go.GoInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt8>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L268"
                        if (_bs != null) for (_i => _x in _bs) {
                            _data[(_i : go.GoInt)] = (_x : go.GoInt8);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                        var _data:go.Slice<go.GoUInt8> = __type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L272"
                        _data.__copyTo__(_bs);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) }))) {
                        var _data:go.Slice<go.GoInt16> = __type__ == null ? (null : go.Slice<go.GoInt16>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt16>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L274"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = (_order.uint16((_bs.__slice__(((2 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt16);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                        var _data:go.Slice<go.GoUInt16> = __type__ == null ? (null : go.Slice<go.GoUInt16>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt16>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L278"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = _order.uint16((_bs.__slice__(((2 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }))) {
                        var _data:go.Slice<go.GoInt32> = __type__ == null ? (null : go.Slice<go.GoInt32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L282"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = (_order.uint32((_bs.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt32);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                        var _data:go.Slice<go.GoUInt32> = __type__ == null ? (null : go.Slice<go.GoUInt32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L286"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = _order.uint32((_bs.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }))) {
                        var _data:go.Slice<go.GoInt64> = __type__ == null ? (null : go.Slice<go.GoInt64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L290"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = (_order.uint64((_bs.__slice__(((8 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt64);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                        var _data:go.Slice<go.GoUInt64> = __type__ == null ? (null : go.Slice<go.GoUInt64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L294"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = _order.uint64((_bs.__slice__(((8 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                        var _data:go.Slice<go.GoFloat32> = __type__ == null ? (null : go.Slice<go.GoFloat32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoFloat32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoFloat32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L298"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = go._internal.math.Math_float32frombits.float32frombits(_order.uint32((_bs.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>)));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                        var _data:go.Slice<go.GoFloat64> = __type__ == null ? (null : go.Slice<go.GoFloat64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoFloat64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoFloat64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L302"
                        if (_data != null) for (_i => _ in _data) {
                            _data[(_i : go.GoInt)] = go._internal.math.Math_float64frombits.float64frombits(_order.uint64((_bs.__slice__(((8 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>)));
                        };
                    } else {
                        var _data:go.AnyInterface = __type__?.__underlying__();
                        _n = (0 : go.GoInt);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L308"
                if (_n != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L309"
                    return (null : go.Error);
                };
            };
        };
        var _v = (go._internal.reflect.Reflect_valueof.valueOf(_data)?.__copy__() : go._internal.reflect.Reflect_value.Value);
        var _size = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L316"
        {
            final __value__ = _v.kind();
            if (__value__ == ((22u32 : go._internal.reflect.Reflect_kind.Kind))) {
                _v = _v.elem()?.__copy__();
                _size = go._internal.encoding.binary.Binary__datasize._dataSize(_v?.__copy__());
            } else if (__value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                _size = go._internal.encoding.binary.Binary__datasize._dataSize(_v?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L323"
        if ((_size < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L324"
            return go._internal.errors.Errors_new_.new_((("binary.Read: invalid type " : go.GoString) + (go._internal.reflect.Reflect_typeof.typeOf(_data).string() : go.GoString)?.__copy__() : go.GoString)?.__copy__());
        };
        var _d = (go.Go.setRef(({ _order : _order, _buf : (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) } : go._internal.encoding.binary.Binary_t_decoder.T_decoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbinarydotbinary_t_decoderdott_decoder.__type__godot_internaldotencodingdotbinarydotBinary_t_decoderdotT_decoder })) : go.Ref<go._internal.encoding.binary.Binary_t_decoder.T_decoder>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L327"
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_r, (@:checkr _d ?? throw "null pointer dereference")._buf), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L328"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L330"
        _d._value(_v?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L331"
        return (null : go.Error);
    }
