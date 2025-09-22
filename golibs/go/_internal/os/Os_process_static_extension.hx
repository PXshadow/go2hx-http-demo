package go._internal.os;
@:keep @:allow(go._internal.os.Os.Process_asInterface) class Process_static_extension {
    @:keep
    @:tdfield
    static public function _blockUntilWaitable( _p:go.Ref<go._internal.os.Os_process.Process>):{ var _0 : Bool; var _1 : go.Error; } throw "Process:os._blockUntilWaitable is not yet implemented";
    @:keep
    @:tdfield
    static public function _release( _p:go.Ref<go._internal.os.Os_process.Process>):go.Error throw "Process:os._release is not yet implemented";
    @:keep
    @:tdfield
    static public function _signal( _p:go.Ref<go._internal.os.Os_process.Process>, _sig:go._internal.os.Os_signal.Signal):go.Error throw "Process:os._signal is not yet implemented";
    @:keep
    @:tdfield
    static public function _wait( _p:go.Ref<go._internal.os.Os_process.Process>):{ var _0 : go.Ref<go._internal.os.Os_processstate.ProcessState>; var _1 : go.Error; } throw "Process:os._wait is not yet implemented";
    @:keep
    @:tdfield
    static public function _kill( _p:go.Ref<go._internal.os.Os_process.Process>):go.Error throw "Process:os._kill is not yet implemented";
    @:keep
    @:tdfield
    static public function signal( _p:go.Ref<go._internal.os.Os_process.Process>, _sig:go._internal.os.Os_signal.Signal):go.Error throw "Process:os.signal is not yet implemented";
    @:keep
    @:tdfield
    static public function wait_( _p:go.Ref<go._internal.os.Os_process.Process>):{ var _0 : go.Ref<go._internal.os.Os_processstate.ProcessState>; var _1 : go.Error; } throw "Process:os.wait_ is not yet implemented";
    @:keep
    @:tdfield
    static public function kill( _p:go.Ref<go._internal.os.Os_process.Process>):go.Error throw "Process:os.kill is not yet implemented";
    @:keep
    @:tdfield
    static public function release( _p:go.Ref<go._internal.os.Os_process.Process>):go.Error throw "Process:os.release is not yet implemented";
    @:keep
    @:tdfield
    static public function _done( _p:go.Ref<go._internal.os.Os_process.Process>):Bool throw "Process:os._done is not yet implemented";
    @:keep
    @:tdfield
    static public function _setDone( _p:go.Ref<go._internal.os.Os_process.Process>):Void throw "Process:os._setDone is not yet implemented";
}
