package go._internal.hash.crc32;
import go._internal.errors.Errors;
function checksum(_data:go.Slice<go.GoUInt8>, _tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L246"
        return go._internal.hash.crc32.Crc32_update.update((0u32 : go.GoUInt32), _tab, _data);
    }
