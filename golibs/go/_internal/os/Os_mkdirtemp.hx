package go._internal.os;
function mkdirTemp(_dir:go.GoString, _pattern:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        #if (sys || hxnodejs) {
            final chars = "abcdefghijklmnopqrstuvwxyz0123456789";
            function randomNext() {
                return chars.charAt(std.Math.ceil(std.Math.random() * chars.length) - 1);
            };
            var name = "tmpdir_";
            while (sys.FileSystem.exists(name)) {
                name += randomNext();
                if (name.length > 150) throw "to many attempts";
            };
            sys.FileSystem.createDirectory(name);
            return { _0 : name, _1 : null };
        } #else null #end;
        return { _0 : "", _1 : null };
    }
