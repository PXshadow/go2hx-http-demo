package go._internal.hash.crc32;
import go._internal.errors.Errors;
function new_(_tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):go._internal.hash.Hash_hash32.Hash32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L148"
        if (_tab == (go._internal.hash.crc32.Crc32_ieeetable.iEEETable)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L149"
            go._internal.hash.crc32.Crc32__ieeeonce._ieeeOnce.do_(go._internal.hash.crc32.Crc32__ieeeinit._ieeeInit);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L151"
        return go.Go.asInterface((go.Go.setRef((new go._internal.hash.crc32.Crc32_t_digest.T_digest((0u32 : go.GoUInt32), _tab) : go._internal.hash.crc32.Crc32_t_digest.T_digest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_t_digestdott_digest.__type__godot_internaldothashdotcrc32dotCrc32_t_digestdotT_digest })) : go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_t_digestdott_digest.__type__godot_internaldothashdotcrc32dotCrc32_t_digestdotT_digest }));
    }
