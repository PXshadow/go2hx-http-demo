package go.crypto.internal.boring.bbig;
class Bbig {
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/bbig/#Enc
    **/
    static public inline function enc(_b:go.Ref<go._internal.math.big.Big_int_.Int_>):go._internal.crypto.internal.boring.Boring_bigint.BigInt return go._internal.crypto.internal.boring.bbig.Bbig_enc.enc(_b);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/bbig/#Dec
    **/
    static public inline function dec(_b:go._internal.crypto.internal.boring.Boring_bigint.BigInt):go.Ref<go._internal.math.big.Big_int_.Int_> return go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_b);
}
