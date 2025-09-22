package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:keep @:allow(go._internal.internal.poll.Poll.T_pollDesc_asInterface) class T_pollDesc_static_extension {
    @:keep
    @:tdfield
    static public function _pollable( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>):Bool {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _pollable";
    }
    @:keep
    @:tdfield
    static public function _waitCanceled( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _mode:go.GoInt):Void {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
    }
    @:keep
    @:tdfield
    static public function _waitWrite( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _isFile:Bool):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _waitWrite";
    }
    @:keep
    @:tdfield
    static public function _waitRead( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _isFile:Bool):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _waitRead";
    }
    @:keep
    @:tdfield
    static public function _wait( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _mode:go.GoInt, _isFile:Bool):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _wait";
    }
    @:keep
    @:tdfield
    static public function _prepareWrite( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _isFile:Bool):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _prepareWrite";
    }
    @:keep
    @:tdfield
    static public function _prepareRead( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _isFile:Bool):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _prepareRead";
    }
    @:keep
    @:tdfield
    static public function _prepare( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _mode:go.GoInt, _isFile:Bool):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _prepare";
    }
    @:keep
    @:tdfield
    static public function _evict( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>):Void {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
    }
    @:keep
    @:tdfield
    static public function _close( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>):Void {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
    }
    @:keep
    @:tdfield
    static public function _init( _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc>, _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _pd:go.Ref<go._internal.internal.poll.Poll_t_polldesc.T_pollDesc> = _pd;
        trace("funclit");
        throw "not implemented: _init";
    }
}
