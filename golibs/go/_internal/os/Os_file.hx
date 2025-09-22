package go._internal.os;
@:structInit @:using(go._internal.os.Os_file_static_extension.File_static_extension) @:using(go._internal.os.Os_file_static_extension.File_static_extension) class File {
    @:embedded
    public var _file : go.Ref<go._internal.os.Os_t_file.T_file> = (null : go.Ref<go._internal.os.Os_t_file.T_file>);
    @:local
    var _input : haxe.io.Input = null;
    @:local
    var _output : haxe.io.Output = null;
    @:local
    var mutex = #if target.threaded new sys.thread.Mutex() #else { acquire : () -> {}, release : () -> {} } #end;
    public function new(?_file:go.Ref<go._internal.os.Os_t_file.T_file>, ?_input:haxe.io.Input, ?_output:haxe.io.Output, ?mutex) {
        if (_file != null) this._file = _file;
        if (_input != null) this._input = _input;
        if (_output != null) this._output = _output;
        if (mutex != null) this.mutex = mutex;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_file", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_t_filedott_file.__type__godot_internaldotosdotOs_t_filedotT_file }) }, optional : false }])));
    public var _close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__close():() -> go.Error return @:check32 this._file._close;
    public function __copy__() {
        return new File(_file, _input, _output, mutex);
    }
}
