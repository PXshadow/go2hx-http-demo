package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function new_(_out:go._internal.io.Io_writer.Writer, _prefix:go.GoString, _flag:go.GoInt):go.Ref<go._internal.log.Log_logger.Logger> {
        var _l = (go.Go.setRef(({} : go._internal.log.Log_logger.Logger), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotlogdotlog_loggerdotlogger.__type__godot_internaldotlogdotLog_loggerdotLogger })) : go.Ref<go._internal.log.Log_logger.Logger>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L73"
        _l.setOutput(_out);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L74"
        _l.setPrefix(_prefix?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L75"
        _l.setFlags(_flag);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L76"
        return _l;
    }
