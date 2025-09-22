package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function _intDataSize(_data:go.AnyInterface):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L774"
        {
            final __type__ = _data;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(bool_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int8_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint8_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                var _data:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L776"
                return (1 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }))) {
                var _data:go.Slice<Bool> = __type__ == null ? (null : go.Slice<Bool>) : __type__.__underlying__() == null ? (null : go.Slice<Bool>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<Bool>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L778"
                return (_data.length);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }))) {
                var _data:go.Slice<go.GoInt8> = __type__ == null ? (null : go.Slice<go.GoInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt8>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L780"
                return (_data.length);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                var _data:go.Slice<go.GoUInt8> = __type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L782"
                return (_data.length);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int16_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint16_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                var _data:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L784"
                return (2 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) }))) {
                var _data:go.Slice<go.GoInt16> = __type__ == null ? (null : go.Slice<go.GoInt16>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt16>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L786"
                return ((2 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                var _data:go.Slice<go.GoUInt16> = __type__ == null ? (null : go.Slice<go.GoUInt16>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt16>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L788"
                return ((2 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int32_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint32_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                var _data:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L790"
                return (4 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }))) {
                var _data:go.Slice<go.GoInt32> = __type__ == null ? (null : go.Slice<go.GoInt32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt32>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L792"
                return ((4 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                var _data:go.Slice<go.GoUInt32> = __type__ == null ? (null : go.Slice<go.GoUInt32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt32>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L794"
                return ((4 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int64_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint64_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                var _data:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L796"
                return (8 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }))) {
                var _data:go.Slice<go.GoInt64> = __type__ == null ? (null : go.Slice<go.GoInt64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoInt64>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L798"
                return ((8 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                var _data:go.Slice<go.GoUInt64> = __type__ == null ? (null : go.Slice<go.GoUInt64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt64>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L800"
                return ((8 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(float32_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                var _data:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L802"
                return (4 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(float64_kind)) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                var _data:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L804"
                return (8 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                var _data:go.Slice<go.GoFloat32> = __type__ == null ? (null : go.Slice<go.GoFloat32>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoFloat32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoFloat32>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L806"
                return ((4 : go.GoInt) * (_data.length) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                var _data:go.Slice<go.GoFloat64> = __type__ == null ? (null : go.Slice<go.GoFloat64>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoFloat64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoFloat64>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L808"
                return ((8 : go.GoInt) * (_data.length) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L810"
        return (0 : go.GoInt);
    }
