package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.log.Log_logger_static_extension.Logger_static_extension) @:using(go._internal.log.Log_logger_static_extension.Logger_static_extension) class Logger {
    public var _outMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _out : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _prefix : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go.GoString> = ({} : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go.GoString>);
    public var _flag : go._internal.sync.atomic_.Atomic__int32.Int32 = ({} : go._internal.sync.atomic_.Atomic__int32.Int32);
    public var _isDiscard : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public function new(?_outMu:go._internal.sync.Sync_mutex.Mutex, ?_out:go._internal.io.Io_writer.Writer, ?_prefix:go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go.GoString>, ?_flag:go._internal.sync.atomic_.Atomic__int32.Int32, ?_isDiscard:go._internal.sync.atomic_.Atomic__bool_.Bool_) {
        if (_outMu != null) this._outMu = _outMu;
        if (_out != null) this._out = _out;
        if (_prefix != null) this._prefix = _prefix;
        if (_flag != null) this._flag = _flag;
        if (_isDiscard != null) this._isDiscard = _isDiscard;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_outMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_out", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "_prefix", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__pointer_dotpointer_.__type__godot_internaldotsyncdotatomic_dotAtomic__pointer_dotPointer_ }, optional : false }, { name : "_flag", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__int32dotint32.__type__godot_internaldotsyncdotatomic_dotAtomic__int32dotInt32 }, optional : false }, { name : "_isDiscard", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false }])));
    public function __copy__() {
        return new Logger(_outMu, _out, _prefix, _flag, _isDiscard);
    }
}
