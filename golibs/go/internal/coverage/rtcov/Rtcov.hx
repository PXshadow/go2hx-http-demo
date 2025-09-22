package go.internal.coverage.rtcov;
/**
    * CovMetaBlob is a container for holding the meta-data symbol (an
    * RODATA variable) for an instrumented Go package. Here "p" points to
    * the symbol itself, "len" is the length of the sym in bytes, and
    * "hash" is an md5sum for the sym computed by the compiler. When
    * the init function for a coverage-instrumented package executes, it
    * will make a call into the runtime which will create a covMetaBlob
    * object for the package and chain it onto a global list.
    
    
    * @see https://pkg.go.dev/internal/coverage/rtcov/#CovMetaBlob
**/
@:eager typedef CovMetaBlob = go._internal.internal.coverage.rtcov.Rtcov_covmetablob.CovMetaBlob;
/**
    * CovCounterBlob is a container for encapsulating a counter section
    * (BSS variable) for an instrumented Go module. Here "counters"
    * points to the counter payload and "len" is the number of uint32
    * entries in the section.
    
    
    * @see https://pkg.go.dev/internal/coverage/rtcov/#CovCounterBlob
**/
@:eager typedef CovCounterBlob = go._internal.internal.coverage.rtcov.Rtcov_covcounterblob.CovCounterBlob;
@:eager typedef CovMetaBlob_asInterface = go._internal.internal.coverage.rtcov.Rtcov_covmetablob_asinterface.CovMetaBlob_asInterface;
@:eager typedef CovMetaBlobPointer = go._internal.internal.coverage.rtcov.Rtcov_covmetablobpointer.CovMetaBlobPointer;
@:eager typedef CovCounterBlob_asInterface = go._internal.internal.coverage.rtcov.Rtcov_covcounterblob_asinterface.CovCounterBlob_asInterface;
@:eager typedef CovCounterBlobPointer = go._internal.internal.coverage.rtcov.Rtcov_covcounterblobpointer.CovCounterBlobPointer;
@:eager typedef CovMetaBlobPointer_asInterface = go._internal.internal.coverage.rtcov.Rtcov_covmetablobpointer_asinterface.CovMetaBlobPointer_asInterface;
@:eager typedef CovMetaBlobPointerPointer = go._internal.internal.coverage.rtcov.Rtcov_covmetablobpointerpointer.CovMetaBlobPointerPointer;
@:eager typedef CovCounterBlobPointer_asInterface = go._internal.internal.coverage.rtcov.Rtcov_covcounterblobpointer_asinterface.CovCounterBlobPointer_asInterface;
@:eager typedef CovCounterBlobPointerPointer = go._internal.internal.coverage.rtcov.Rtcov_covcounterblobpointerpointer.CovCounterBlobPointerPointer;
class Rtcov {

}
