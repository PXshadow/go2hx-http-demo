package go._internal.hash.crc32;
import go._internal.errors.Errors;
function update(_crc:go.GoUInt32, _tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>, _p:go.Slice<go.GoUInt8>):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L227"
        return go._internal.hash.crc32.Crc32__update._update(_crc, _tab, _p, true);
    }
