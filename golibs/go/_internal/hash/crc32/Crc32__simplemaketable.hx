package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _simpleMakeTable(_poly:go.GoUInt32):go.Ref<go._internal.hash.crc32.Crc32_table.Table> {
        var _t = (go.Go.setRef(new go._internal.hash.crc32.Crc32_table.Table(256, 256, ...[for (i in 0 ... 256) (0 : go.GoUInt32)]), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_tabledottable.__type__godot_internaldothashdotcrc32dotCrc32_tabledotTable })) : go.Ref<go._internal.hash.crc32.Crc32_table.Table>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L20"
        go._internal.hash.crc32.Crc32__simplepopulatetable._simplePopulateTable(_poly, _t);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L21"
        return _t;
    }
