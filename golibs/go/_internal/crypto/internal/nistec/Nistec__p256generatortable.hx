package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
var _p256GeneratorTable : go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table>> = new go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table>(64, 64, ...[for (i in 0 ... (64 > 64 ? 64 : 64 : go.GoInt).toBasic()) new go._internal.crypto.internal.nistec.Nistec_t_p256table.T_p256Table(15, 15, ...[for (i in 0 ... 15) (null : go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point>)])]).__setNil__();
