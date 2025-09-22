package go._internal.os;
function createTemp(_dir:go.GoString, _pattern:go.GoString):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        final dir = _dir;
        final pattern = _pattern;
        var name = "tmpfile_";
        final chars = "abcdefghijklmnopqrstuvwxyz0123456789";
        function randomNext() {
            return chars.charAt(std.Math.ceil(std.Math.random() * chars.length) - 1);
        };
        while (sys.FileSystem.exists((dir != "" ? haxe.io.Path.addTrailingSlash(dir) : "") + name)) {
            name += randomNext();
            if (name.length > 150) throw "to many attempts";
        };
        return go._internal.os.Os_openfile.openFile((dir != "" ? haxe.io.Path.addTrailingSlash(dir) : "") + name, go._internal.os.Os_o_create.o_CREATE, 0);
    }
