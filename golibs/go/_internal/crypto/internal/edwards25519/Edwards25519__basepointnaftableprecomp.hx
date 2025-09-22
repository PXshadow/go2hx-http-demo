package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
var _basepointNafTablePrecomp : go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_20.T__struct_20 = ({ _table : ({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable8.T_nafLookupTable8), _initOnce : ({} : go._internal.sync.Sync_once.Once) } : go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_20.T__struct_20);
