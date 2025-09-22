package go.crypto.internal.bigmod;
/**
    * Nat represents an arbitrary natural number
    * 
    * Each Nat has an announced length, which is the number of limbs it has stored.
    * Operations on this number are allowed to leak this length, but will not leak
    * any information about the values contained in those limbs.
    
    
    * @see https://pkg.go.dev/crypto/internal/bigmod/#Nat
**/
@:eager typedef Nat = go._internal.crypto.internal.bigmod.Bigmod_nat.Nat;
/**
    * Modulus is used for modular arithmetic, precomputing relevant constants.
    * 
    * Moduli are assumed to be odd numbers. Moduli can also leak the exact
    * number of bits needed to store their value, and are stored without padding.
    * 
    * Their actual value is still kept secret.
    
    
    * @see https://pkg.go.dev/crypto/internal/bigmod/#Modulus
**/
@:eager typedef Modulus = go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus;
@:eager typedef Nat_asInterface = go._internal.crypto.internal.bigmod.Bigmod_nat_asinterface.Nat_asInterface;
@:eager typedef NatPointer = go._internal.crypto.internal.bigmod.Bigmod_natpointer.NatPointer;
@:eager typedef Modulus_asInterface = go._internal.crypto.internal.bigmod.Bigmod_modulus_asinterface.Modulus_asInterface;
@:eager typedef ModulusPointer = go._internal.crypto.internal.bigmod.Bigmod_moduluspointer.ModulusPointer;
@:eager typedef NatPointer_asInterface = go._internal.crypto.internal.bigmod.Bigmod_natpointer_asinterface.NatPointer_asInterface;
@:eager typedef NatPointerPointer = go._internal.crypto.internal.bigmod.Bigmod_natpointerpointer.NatPointerPointer;
@:eager typedef ModulusPointer_asInterface = go._internal.crypto.internal.bigmod.Bigmod_moduluspointer_asinterface.ModulusPointer_asInterface;
@:eager typedef ModulusPointerPointer = go._internal.crypto.internal.bigmod.Bigmod_moduluspointerpointer.ModulusPointerPointer;
class Bigmod {
    /**
        * NewNat returns a new nat with a size of zero, just like new(Nat), but with
        * the preallocated capacity to hold a number of up to preallocTarget bits.
        * NewNat inlines, so the allocation can live on the stack.
        * @see https://pkg.go.dev/crypto/internal/bigmod/#NewNat
    **/
    static public inline function newNat():go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat();
    /**
        * NewModulusFromBig creates a new Modulus from a [big.Int].
        * 
        * The Int must be odd. The number of significant bits (and nothing else) is
        * leaked through timing side-channels.
        * @see https://pkg.go.dev/crypto/internal/bigmod/#NewModulusFromBig
    **/
    static public inline function newModulusFromBig(_n:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>; var _1 : go.Error; } return go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig(_n);
}
