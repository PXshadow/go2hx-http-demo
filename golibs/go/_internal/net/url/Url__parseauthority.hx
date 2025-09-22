package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _parseAuthority(_authority:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } {
        var _user = (null : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>), _host = ("" : go.GoString), _err = (null : go.Error);
        var _i = (go._internal.strings.Strings_lastindex.lastIndex(_authority?.__copy__(), ("@" : go.GoString)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L581"
        if ((_i < (0 : go.GoInt) : Bool)) {
            {
                var __tmp__ = go._internal.net.url.Url__parsehost._parseHost(_authority?.__copy__());
                _host = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
        } else {
            {
                var __tmp__ = go._internal.net.url.Url__parsehost._parseHost((_authority.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__());
                _host = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L586"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L587"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : null, _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _err };
                _user = __tmp__._0;
                _host = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L589"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L590"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : null, _1 : _host?.__copy__(), _2 : (null : go.Error) };
                _user = __tmp__._0;
                _host = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _userinfo = ((_authority.__slice__(0, _i) : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L593"
        if (!go._internal.net.url.Url__validuserinfo._validUserinfo(_userinfo?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L594"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : null, _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : go._internal.errors.Errors_new_.new_(("net/url: invalid userinfo" : go.GoString)) };
                _user = __tmp__._0;
                _host = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L596"
        if (!go._internal.strings.Strings_contains.contains(_userinfo?.__copy__(), (":" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L597"
            {
                {
                    var __tmp__ = go._internal.net.url.Url__unescape._unescape(_userinfo?.__copy__(), (5 : go._internal.net.url.Url_t_encoding.T_encoding));
                    _userinfo = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L598"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : null, _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _err };
                        _user = __tmp__._0;
                        _host = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
            _user = go._internal.net.url.Url_user.user(_userinfo?.__copy__());
        } else {
            var __tmp__ = go._internal.strings.Strings_cut.cut(_userinfo?.__copy__(), (":" : go.GoString)), _username:go.GoString = __tmp__._0, _password:go.GoString = __tmp__._1, __0:Bool = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L603"
            {
                {
                    var __tmp__ = go._internal.net.url.Url__unescape._unescape(_username?.__copy__(), (5 : go._internal.net.url.Url_t_encoding.T_encoding));
                    _username = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L604"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : null, _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _err };
                        _user = __tmp__._0;
                        _host = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L606"
            {
                {
                    var __tmp__ = go._internal.net.url.Url__unescape._unescape(_password?.__copy__(), (5 : go._internal.net.url.Url_t_encoding.T_encoding));
                    _password = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L607"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : null, _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _err };
                        _user = __tmp__._0;
                        _host = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
            _user = go._internal.net.url.Url_userpassword.userPassword(_username?.__copy__(), _password?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L611"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>; var _1 : go.GoString; var _2 : go.Error; } = { _0 : _user, _1 : _host?.__copy__(), _2 : (null : go.Error) };
            _user = __tmp__._0;
            _host = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
