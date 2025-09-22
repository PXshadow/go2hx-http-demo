package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
var _std : go.Ref<go._internal.log.Log_logger.Logger> = go._internal.log.Log_new_.new_(go.Go.asInterface(go._internal.os.Os_stderr.stderr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })), (go.Go.str() : go.GoString)?.__copy__(), (3 : go.GoInt));
