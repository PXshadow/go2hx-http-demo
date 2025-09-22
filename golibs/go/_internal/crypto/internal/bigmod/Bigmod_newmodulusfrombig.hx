package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function newModulusFromBig(_n:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L355"
        {
            var _b = _n.bits();
            if ((_b.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L356"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("modulus must be >= 0" : go.GoString)) };
            } else if ((_b[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) != ((1u32 : go._internal.math.big.Big_word.Word))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L358"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("modulus must be odd" : go.GoString)) };
            };
        };
        var _m = (go.Go.setRef((new go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus() : go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_modulusdotmodulus.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_modulusdotModulus })) : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
        (@:checkr _m ?? throw "null pointer dereference")._nat = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()._setBig(_n);
        (@:checkr _m ?? throw "null pointer dereference")._leading = ((32 : go.GoInt) - go._internal.crypto.internal.bigmod.Bigmod__bitlen._bitLen((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs[(((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length) - (1 : go.GoInt) : go.GoInt)]) : go.GoInt);
        (@:checkr _m ?? throw "null pointer dereference")._m0inv = go._internal.crypto.internal.bigmod.Bigmod__minusinversemodw._minusInverseModW((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs[(0 : go.GoInt)]);
        (@:checkr _m ?? throw "null pointer dereference")._rr = go._internal.crypto.internal.bigmod.Bigmod__rr._rr(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L365"
        return { _0 : _m, _1 : (null : go.Error) };
    }
