package crypto.cryptobyte;
/**
    * A MarshalingValue marshals itself into a Builder.
    
    
    * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#MarshalingValue
**/
@:eager typedef MarshalingValue = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_marshalingvalue.MarshalingValue;
/**
    * A Builder builds byte strings from fixed-length and length-prefixed values.
    * Builders either allocate space as needed, or are ‘fixed’, which means that
    * they write into a given buffer and produce an error if it's exhausted.
    * 
    * The zero value is a usable Builder that allocates space as needed.
    * 
    * Simple values are marshaled and appended to a Builder using methods on the
    * Builder. Length-prefixed values are marshaled by providing a
    * BuilderContinuation, which is a function that writes the inner contents of
    * the value to a given Builder. See the documentation for BuilderContinuation
    * for details.
    
    
    * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#Builder
**/
@:eager typedef Builder = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder;
/**
    * BuildError wraps an error. If a BuilderContinuation panics with this value,
    * the panic will be recovered and the inner error will be returned from
    * Builder.Bytes.
    
    
    * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#BuildError
**/
@:eager typedef BuildError = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderror.BuildError;
/**
    * BuilderContinuation is a continuation-passing interface for building
    * length-prefixed byte sequences. Builder methods for length-prefixed
    * sequences (AddUint8LengthPrefixed etc) will invoke the BuilderContinuation
    * supplied to them. The child builder passed to the continuation can be used
    * to build the content of the length-prefixed sequence. For example:
    * 
    * 	parent := cryptobyte.NewBuilder()
    * 	parent.AddUint8LengthPrefixed(func (child *Builder) {
    * 	  child.AddUint8(42)
    * 	  child.AddUint8LengthPrefixed(func (grandchild *Builder) {
    * 	    grandchild.AddUint8(5)
    * 	  })
    * 	})
    * 
    * It is an error to write more bytes to the child than allowed by the reserved
    * length prefix. After the continuation returns, the child must be considered
    * invalid, i.e. users must not store any copies or references of the child
    * that outlive the continuation.
    * 
    * If the continuation panics with a value of type BuildError then the inner
    * error will be returned as the error from Bytes. If the child panics
    * otherwise then Bytes will repanic with the same value.
    * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#BuilderContinuation
**/
@:eager typedef BuilderContinuation = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation;
/**
    * String represents a string of bytes. It provides methods for parsing
    * fixed-length and length-prefixed values from it.
    * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#String_
**/
@:eager typedef String_ = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_;
@:eager typedef Builder_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder_asinterface.Builder_asInterface;
@:eager typedef BuilderPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderpointer.BuilderPointer;
@:eager typedef BuildError_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderror_asinterface.BuildError_asInterface;
@:eager typedef BuildErrorPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderrorpointer.BuildErrorPointer;
@:eager typedef BuilderContinuation_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation_asinterface.BuilderContinuation_asInterface;
@:eager typedef BuilderContinuationPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuationpointer.BuilderContinuationPointer;
@:eager typedef String__asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string__asinterface.String__asInterface;
@:eager typedef String_Pointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_pointer.String_Pointer;
@:eager typedef BuilderPointer_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderpointer_asinterface.BuilderPointer_asInterface;
@:eager typedef BuilderPointerPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderpointerpointer.BuilderPointerPointer;
@:eager typedef BuildErrorPointer_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderrorpointer_asinterface.BuildErrorPointer_asInterface;
@:eager typedef BuildErrorPointerPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderrorpointerpointer.BuildErrorPointerPointer;
@:eager typedef BuilderContinuationPointer_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuationpointer_asinterface.BuilderContinuationPointer_asInterface;
@:eager typedef BuilderContinuationPointerPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuationpointerpointer.BuilderContinuationPointerPointer;
@:eager typedef String_Pointer_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_pointer_asinterface.String_Pointer_asInterface;
@:eager typedef String_PointerPointer = _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_pointerpointer.String_PointerPointer;
/**
    * Package cryptobyte contains types that help with parsing and constructing
    * length-prefixed, binary messages, including ASN.1 DER. (The asn1 subpackage
    * contains useful ASN.1 constants.)
    * 
    * The String type is for parsing. It wraps a []byte slice and provides helper
    * functions for consuming structures, value by value.
    * 
    * The Builder type is for constructing messages. It providers helper functions
    * for appending values and also for appending length-prefixed submessages –
    * without having to worry about calculating the length prefix ahead of time.
    * 
    * See the documentation and examples for the Builder and String types to get
    * started.
**/
class Cryptobyte {
    /**
        * NewBuilder creates a Builder that appends its output to the given buffer.
        * Like append(), the slice will be reallocated if its capacity is exceeded.
        * Use Bytes to get the final buffer.
        * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#NewBuilder
    **/
    static public inline function newBuilder(_buffer:go.Slice<go.GoUInt8>):go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> return _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_newbuilder.newBuilder(_buffer);
    /**
        * NewFixedBuilder creates a Builder that appends its output into the given
        * buffer. This builder does not reallocate the output buffer. Writes that
        * would exceed the buffer's capacity are treated as an error.
        * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/#NewFixedBuilder
    **/
    static public inline function newFixedBuilder(_buffer:go.Slice<go.GoUInt8>):go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> return _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_newfixedbuilder.newFixedBuilder(_buffer);
}
