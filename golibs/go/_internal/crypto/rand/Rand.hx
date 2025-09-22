package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.crypto.rand.Rand__jscrypto._jsCrypto, __tmp__1 = go._internal.crypto.rand.Rand__uint8array._uint8Array;
            go._internal.crypto.rand.Rand_reader.reader = go.Go.asInterface((go.Go.setRef((new go._internal.crypto.rand.Rand_t_reader.T_reader() : go._internal.crypto.rand.Rand_t_reader.T_reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotranddotrand_t_readerdott_reader.__type__godot_internaldotcryptodotranddotRand_t_readerdotT_reader })) : go.Ref<go._internal.crypto.rand.Rand_t_reader.T_reader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotranddotrand_t_readerdott_reader.__type__godot_internaldotcryptodotranddotRand_t_readerdotT_reader }));
            go._internal.crypto.rand.Rand__batchedgetrandom._batchedGetRandom = go._internal.crypto.rand.Rand__batched._batched(go._internal.crypto.rand.Rand__getrandom._getRandom, (65536 : go.GoInt));
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
