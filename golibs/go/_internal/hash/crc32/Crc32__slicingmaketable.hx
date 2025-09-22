package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _slicingMakeTable(_poly:go.GoUInt32):go.Ref<go._internal.hash.crc32.Crc32_t_slicing8table.T_slicing8Table> {
        var _t = (go.Go.setRef(new go._internal.hash.crc32.Crc32_t_slicing8table.T_slicing8Table(8, 8, ...[for (i in 0 ... 8) new go._internal.hash.crc32.Crc32_table.Table(256, 256, ...[for (i in 0 ... 256) (0 : go.GoUInt32)])]), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_t_slicing8tabledott_slicing8table.__type__godot_internaldothashdotcrc32dotCrc32_t_slicing8tabledotT_slicing8Table })) : go.Ref<go._internal.hash.crc32.Crc32_t_slicing8table.T_slicing8Table>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L60"
        go._internal.hash.crc32.Crc32__simplepopulatetable._simplePopulateTable(_poly, (go.Go.setRef(_t[(0 : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_tabledottable.__type__godot_internaldothashdotcrc32dotCrc32_tabledotTable })) : go.Ref<go._internal.hash.crc32.Crc32_table.Table>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L61"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (256 : go.GoInt) : Bool)) {
                var _crc = (_t[(0 : go.GoInt)][(_i : go.GoInt)] : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L63"
                {
                    var _j = (1 : go.GoInt);
                    while ((_j < (8 : go.GoInt) : Bool)) {
                        _crc = (_t[(0 : go.GoInt)][((_crc & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] ^ ((_crc >> (8i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
_t[(_j : go.GoInt)][(_i : go.GoInt)] = _crc;
                        _j++;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L68"
        return _t;
    }
