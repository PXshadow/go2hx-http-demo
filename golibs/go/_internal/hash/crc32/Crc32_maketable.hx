package go._internal.hash.crc32;
import go._internal.errors.Errors;
function makeTable(_poly:go.GoUInt32):go.Ref<go._internal.hash.crc32.Crc32_table.Table> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L124"
        {
            final __value__ = _poly;
            if (__value__ == ((-306674912u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L126"
                go._internal.hash.crc32.Crc32__ieeeonce._ieeeOnce.do_(go._internal.hash.crc32.Crc32__ieeeinit._ieeeInit);
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L127"
                return go._internal.hash.crc32.Crc32_ieeetable.iEEETable;
            } else if (__value__ == ((-2097792136u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L129"
                go._internal.hash.crc32.Crc32__castagnolionce._castagnoliOnce.do_(go._internal.hash.crc32.Crc32__castagnoliinit._castagnoliInit);
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L130"
                return go._internal.hash.crc32.Crc32__castagnolitable._castagnoliTable;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L132"
                return go._internal.hash.crc32.Crc32__simplemaketable._simpleMakeTable(_poly);
            };
        };
    }
