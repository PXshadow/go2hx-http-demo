package go._internal.os;
function open(_name:go.GoString):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        return go._internal.os.Os_openfile.openFile(_name, 0, 0);
    }
