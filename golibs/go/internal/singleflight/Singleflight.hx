package go.internal.singleflight;
/**
    * Group represents a class of work and forms a namespace in
    * which units of work can be executed with duplicate suppression.
    
    
    * @see https://pkg.go.dev/internal/singleflight/#Group
**/
@:eager typedef Group = go._internal.internal.singleflight.Singleflight_group.Group;
/**
    * Result holds the results of Do, so they can be passed
    * on a channel.
    
    
    * @see https://pkg.go.dev/internal/singleflight/#Result
**/
@:eager typedef Result = go._internal.internal.singleflight.Singleflight_result.Result;
@:eager typedef Group_asInterface = go._internal.internal.singleflight.Singleflight_group_asinterface.Group_asInterface;
@:eager typedef GroupPointer = go._internal.internal.singleflight.Singleflight_grouppointer.GroupPointer;
@:eager typedef Result_asInterface = go._internal.internal.singleflight.Singleflight_result_asinterface.Result_asInterface;
@:eager typedef ResultPointer = go._internal.internal.singleflight.Singleflight_resultpointer.ResultPointer;
@:eager typedef GroupPointer_asInterface = go._internal.internal.singleflight.Singleflight_grouppointer_asinterface.GroupPointer_asInterface;
@:eager typedef GroupPointerPointer = go._internal.internal.singleflight.Singleflight_grouppointerpointer.GroupPointerPointer;
@:eager typedef ResultPointer_asInterface = go._internal.internal.singleflight.Singleflight_resultpointer_asinterface.ResultPointer_asInterface;
@:eager typedef ResultPointerPointer = go._internal.internal.singleflight.Singleflight_resultpointerpointer.ResultPointerPointer;
/**
    * Package singleflight provides a duplicate function call suppression
    * mechanism.
**/
class Singleflight {

}
