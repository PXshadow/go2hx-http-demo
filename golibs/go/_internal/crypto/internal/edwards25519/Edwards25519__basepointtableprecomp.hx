package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
var _basepointTablePrecomp : go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_19.T__struct_19 = ({ _table : new go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable>(32, 32, ...[for (i in 0 ... (32 > 32 ? 32 : 32 : go.GoInt).toBasic()) ({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable)]), _initOnce : ({} : go._internal.sync.Sync_once.Once) } : go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_19.T__struct_19);
