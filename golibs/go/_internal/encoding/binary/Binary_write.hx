package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function write(_w:go._internal.io.Io_writer.Writer, _order:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _data:go.AnyInterface):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L344"
        {
            var _n = (go._internal.encoding.binary.Binary__intdatasize._intDataSize(_data) : go.GoInt);
            if (_n != ((0 : go.GoInt))) {
                var _bs = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L346"
                {
                    final __type__ = _data;
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }))) {
                        var _v:go.Pointer<Bool> = __type__ == null ? (null : go.Pointer<Bool>) : __type__.__underlying__() == null ? (null : go.Pointer<Bool>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<Bool>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L348"
                        if (_v.value) {
                            _bs[(0 : go.GoInt)] = (1 : go.GoUInt8);
                        } else {
                            _bs[(0 : go.GoInt)] = (0 : go.GoUInt8);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(bool_kind))) {
                        var _v:Bool = __type__ == null ? false : __type__.__underlying__() == null ? false : go.Go.fromAsInterfaceToValue(__type__ == null ? false : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L354"
                        if (_v) {
                            _bs[(0 : go.GoInt)] = (1 : go.GoUInt8);
                        } else {
                            _bs[(0 : go.GoInt)] = (0 : go.GoUInt8);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }))) {
                        var _v:go.Slice<Bool> = __type__ == null ? (null : go.Slice<Bool>) : __type__.__underlying__() == null ? (null : go.Slice<Bool>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<Bool>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L360"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L361"
                            if (_x) {
                                _bs[(_i : go.GoInt)] = (1 : go.GoUInt8);
                            } else {
                                _bs[(_i : go.GoInt)] = (0 : go.GoUInt8);
                            };
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }))) {
                        var _v:go.Pointer<go.GoInt8> = __type__ == null ? (null : go.Pointer<go.GoInt8>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt8>) : __type__.__underlying__().value);
                        _bs[(0 : go.GoInt)] = (_v.value : go.GoUInt8);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int8_kind))) {
                        var _v:go.GoInt8 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        _bs[(0 : go.GoInt)] = (_v : go.GoUInt8);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }))) {
                        var _v:go.Slice<go.GoInt8> = __type__ == null ? (null : go.Slice<go.GoInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt8>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L372"
                        if (_v != null) for (_i => _x in _v) {
                            _bs[(_i : go.GoInt)] = (_x : go.GoUInt8);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                        var _v:go.Pointer<go.GoUInt8> = __type__ == null ? (null : go.Pointer<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt8>) : __type__.__underlying__().value);
                        _bs[(0 : go.GoInt)] = _v.value;
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint8_kind))) {
                        var _v:go.GoUInt8 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        _bs[(0 : go.GoInt)] = _v;
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                        var _v:go.Slice<go.GoUInt8> = __type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__().value);
                        _bs = _v;
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) }))) {
                        var _v:go.Pointer<go.GoInt16> = __type__ == null ? (null : go.Pointer<go.GoInt16>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt16>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L382"
                        _order.putUint16(_bs, (_v.value : go.GoUInt16));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int16_kind))) {
                        var _v:go.GoInt16 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L384"
                        _order.putUint16(_bs, (_v : go.GoUInt16));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) }))) {
                        var _v:go.Slice<go.GoInt16> = __type__ == null ? (null : go.Slice<go.GoInt16>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt16>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L386"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L387"
                            _order.putUint16((_bs.__slice__(((2 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), (_x : go.GoUInt16));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                        var _v:go.Pointer<go.GoUInt16> = __type__ == null ? (null : go.Pointer<go.GoUInt16>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt16>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L390"
                        _order.putUint16(_bs, _v.value);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint16_kind))) {
                        var _v:go.GoUInt16 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L392"
                        _order.putUint16(_bs, _v);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                        var _v:go.Slice<go.GoUInt16> = __type__ == null ? (null : go.Slice<go.GoUInt16>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt16>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L394"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L395"
                            _order.putUint16((_bs.__slice__(((2 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), _x);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }))) {
                        var _v:go.Pointer<go.GoInt32> = __type__ == null ? (null : go.Pointer<go.GoInt32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L398"
                        _order.putUint32(_bs, (_v.value : go.GoUInt32));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int32_kind))) {
                        var _v:go.GoInt32 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L400"
                        _order.putUint32(_bs, (_v : go.GoUInt32));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }))) {
                        var _v:go.Slice<go.GoInt32> = __type__ == null ? (null : go.Slice<go.GoInt32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L402"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L403"
                            _order.putUint32((_bs.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), (_x : go.GoUInt32));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                        var _v:go.Pointer<go.GoUInt32> = __type__ == null ? (null : go.Pointer<go.GoUInt32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L406"
                        _order.putUint32(_bs, _v.value);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint32_kind))) {
                        var _v:go.GoUInt32 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L408"
                        _order.putUint32(_bs, _v);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                        var _v:go.Slice<go.GoUInt32> = __type__ == null ? (null : go.Slice<go.GoUInt32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L410"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L411"
                            _order.putUint32((_bs.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), _x);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }))) {
                        var _v:go.Pointer<go.GoInt64> = __type__ == null ? (null : go.Pointer<go.GoInt64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L414"
                        _order.putUint64(_bs, (_v.value : go.GoUInt64));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int64_kind))) {
                        var _v:go.GoInt64 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L416"
                        _order.putUint64(_bs, (_v : go.GoUInt64));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }))) {
                        var _v:go.Slice<go.GoInt64> = __type__ == null ? (null : go.Slice<go.GoInt64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L418"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L419"
                            _order.putUint64((_bs.__slice__(((8 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), (_x : go.GoUInt64));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                        var _v:go.Pointer<go.GoUInt64> = __type__ == null ? (null : go.Pointer<go.GoUInt64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L422"
                        _order.putUint64(_bs, _v.value);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint64_kind))) {
                        var _v:go.GoUInt64 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L424"
                        _order.putUint64(_bs, _v);
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                        var _v:go.Slice<go.GoUInt64> = __type__ == null ? (null : go.Slice<go.GoUInt64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L426"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L427"
                            _order.putUint64((_bs.__slice__(((8 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), _x);
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                        var _v:go.Pointer<go.GoFloat32> = __type__ == null ? (null : go.Pointer<go.GoFloat32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoFloat32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoFloat32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L430"
                        _order.putUint32(_bs, go._internal.math.Math_float32bits.float32bits(_v.value));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(float32_kind))) {
                        var _v:go.GoFloat32 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L432"
                        _order.putUint32(_bs, go._internal.math.Math_float32bits.float32bits(_v));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                        var _v:go.Slice<go.GoFloat32> = __type__ == null ? (null : go.Slice<go.GoFloat32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoFloat32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoFloat32>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L434"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L435"
                            _order.putUint32((_bs.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), go._internal.math.Math_float32bits.float32bits(_x));
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                        var _v:go.Pointer<go.GoFloat64> = __type__ == null ? (null : go.Pointer<go.GoFloat64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoFloat64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoFloat64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L438"
                        _order.putUint64(_bs, go._internal.math.Math_float64bits.float64bits(_v.value));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(float64_kind))) {
                        var _v:go.GoFloat64 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L440"
                        _order.putUint64(_bs, go._internal.math.Math_float64bits.float64bits(_v));
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                        var _v:go.Slice<go.GoFloat64> = __type__ == null ? (null : go.Slice<go.GoFloat64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoFloat64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoFloat64>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L442"
                        if (_v != null) for (_i => _x in _v) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L443"
                            _order.putUint64((_bs.__slice__(((8 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>), go._internal.math.Math_float64bits.float64bits(_x));
                        };
                    };
                };
                var __tmp__ = _w.write(_bs), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L447"
                return _err;
            };
        };
        var _v = (go._internal.reflect.Reflect_indirect.indirect(go._internal.reflect.Reflect_valueof.valueOf(_data)?.__copy__())?.__copy__() : go._internal.reflect.Reflect_value.Value);
        var _size = (go._internal.encoding.binary.Binary__datasize._dataSize(_v?.__copy__()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L453"
        if ((_size < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L454"
            return go._internal.errors.Errors_new_.new_((("binary.Write: some values are not fixed-sized in type " : go.GoString) + (go._internal.reflect.Reflect_typeof.typeOf(_data).string() : go.GoString)?.__copy__() : go.GoString)?.__copy__());
        };
        var _buf = (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _e = (go.Go.setRef(({ _order : _order, _buf : _buf } : go._internal.encoding.binary.Binary_t_encoder.T_encoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbinarydotbinary_t_encoderdott_encoder.__type__godot_internaldotencodingdotbinarydotBinary_t_encoderdotT_encoder })) : go.Ref<go._internal.encoding.binary.Binary_t_encoder.T_encoder>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L458"
        _e._value(_v?.__copy__());
        var __tmp__ = _w.write(_buf), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L460"
        return _err;
    }
