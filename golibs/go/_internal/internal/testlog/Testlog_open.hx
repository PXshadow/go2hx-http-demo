package go._internal.internal.testlog;
function open(_name:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L59"
        {
            var _log = (go._internal.internal.testlog.Testlog_logger.logger() : go._internal.internal.testlog.Testlog_interface.Interface);
            if (_log != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L60"
                _log.open(_name?.__copy__());
            };
        };
    }
