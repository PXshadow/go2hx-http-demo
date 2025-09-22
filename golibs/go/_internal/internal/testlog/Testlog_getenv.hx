package go._internal.internal.testlog;
function getenv(_name:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L52"
        {
            var _log = (go._internal.internal.testlog.Testlog_logger.logger() : go._internal.internal.testlog.Testlog_interface.Interface);
            if (_log != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L53"
                _log.getenv(_name?.__copy__());
            };
        };
    }
