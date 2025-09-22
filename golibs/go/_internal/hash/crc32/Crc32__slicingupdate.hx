package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _slicingUpdate(_crc:go.GoUInt32, _tab:go.Ref<go._internal.hash.crc32.Crc32_t_slicing8table.T_slicing8Table>, _p:go.Slice<go.GoUInt8>):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L74"
        if (((_p.length) >= (16 : go.GoInt) : Bool)) {
            _crc = (-1 ^ _crc);
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L76"
            while (((_p.length) > (8 : go.GoInt) : Bool)) {
                _crc = (_crc ^ (((((_p[(0 : go.GoInt)] : go.GoUInt32) | ((_p[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(2 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(3 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32)) : go.GoUInt32);
                _crc = (((((((_tab[(0 : go.GoInt)][(_p[(7 : go.GoInt)] : go.GoInt)] ^ _tab[(1 : go.GoInt)][(_p[(6 : go.GoInt)] : go.GoInt)] : go.GoUInt32) ^ _tab[(2 : go.GoInt)][(_p[(5 : go.GoInt)] : go.GoInt)] : go.GoUInt32) ^ _tab[(3 : go.GoInt)][(_p[(4 : go.GoInt)] : go.GoInt)] : go.GoUInt32) ^ _tab[(4 : go.GoInt)][((_crc >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ _tab[(5 : go.GoInt)][((((_crc >> (16i64 : go.GoUInt64) : go.GoUInt32)) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ _tab[(6 : go.GoInt)][((((_crc >> (8i64 : go.GoUInt64) : go.GoUInt32)) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32) ^ _tab[(7 : go.GoInt)][((_crc & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32);
                _p = (_p.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
            _crc = (-1 ^ _crc);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L85"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L86"
            return _crc;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L88"
        return go._internal.hash.crc32.Crc32__simpleupdate._simpleUpdate(_crc, (go.Go.setRef(_tab[(0 : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_tabledottable.__type__godot_internaldothashdotcrc32dotCrc32_tabledotTable })) : go.Ref<go._internal.hash.crc32.Crc32_table.Table>), _p);
    }
