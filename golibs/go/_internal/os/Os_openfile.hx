package go._internal.os;
function openFile(_name:go.GoString, _flag:go.GoInt, _perm:go._internal.io.fs.Fs_filemode.FileMode):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        return #if (sys || hxnodejs) {
            if (_flag & go._internal.os.Os_o_create.o_CREATE != 0 && !sys.FileSystem.exists(_name)) {
                sys.io.File.saveBytes(_name, haxe.io.Bytes.alloc(0));
            };
            if (sys.FileSystem.isDirectory(_name)) {
                { _0 : { _file : { _name : _name }, _input : null, _output : null }, _1 : null };
            } else {
                try {
                    { _0 : { _file : { _name : _name }, _input : sys.io.File.read(_name, false), _output : sys.io.File.update(_name) }, _1 : null };
                } catch(e) {
                    { _0 : null, _1 : go._internal.errors.Errors_new_.new_(e.details()) };
                };
            };
        } #else null #end;
    }
