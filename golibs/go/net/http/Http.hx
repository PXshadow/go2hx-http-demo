package go.net.http;
/**
    
    
    
**/
var sameSiteDefaultMode : SameSite = 1i64;
/**
    
    
    
**/
var sameSiteLaxMode : SameSite = 2i64;
/**
    
    
    
**/
var sameSiteStrictMode : SameSite = 3i64;
/**
    
    
    
**/
var sameSiteNoneMode : SameSite = 4i64;
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodGet : go.GoString = ("GET" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodHead : go.GoString = ("HEAD" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodPost : go.GoString = ("POST" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodPut : go.GoString = ("PUT" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    * RFC 5789
**/
var methodPatch : go.GoString = ("PATCH" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodDelete : go.GoString = ("DELETE" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodConnect : go.GoString = ("CONNECT" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodOptions : go.GoString = ("OPTIONS" : go.GoString);
/**
    * Common HTTP methods.
    * 
    * Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    
    
**/
var methodTrace : go.GoString = ("TRACE" : go.GoString);
/**
    * TrailerPrefix is a magic prefix for ResponseWriter.Header map keys
    * that, if present, signals that the map entry is actually for
    * the response trailers, and not the response headers. The prefix
    * is stripped after the ServeHTTP call finishes and the values are
    * sent in the trailers.
    * 
    * This mechanism is intended only for trailers that are not known
    * prior to the headers being written. If the set of trailers is fixed
    * or known before the header is written, the normal Go trailers mechanism
    * is preferred:
    * 
    * 	https://pkg.go.dev/net/http#ResponseWriter
    * 	https://pkg.go.dev/net/http#example-ResponseWriter-Trailers
    
    
**/
var trailerPrefix : go.GoString = ("Trailer:" : go.GoString);
/**
    * DefaultMaxHeaderBytes is the maximum permitted size of the headers
    * in an HTTP request.
    * This can be overridden by setting Server.MaxHeaderBytes.
    
    * 1 MB
**/
var defaultMaxHeaderBytes : go.GoUInt64 = 1048576i64;
/**
    * TimeFormat is the time format to use when generating times in HTTP
    * headers. It is like time.RFC1123 but hard-codes GMT as the time
    * zone. The time being formatted must be in UTC for Format to
    * generate the correct format.
    * 
    * For parsing this time format, see ParseTime.
    
    
**/
var timeFormat : go.GoString = ("Mon, 02 Jan 2006 15:04:05 GMT" : go.GoString);
/**
    * StateNew represents a new connection that is expected to
    * send a request immediately. Connections begin at this
    * state and then transition to either StateActive or
    * StateClosed.
    
    
**/
var stateNew : ConnState = 0i64;
/**
    * StateActive represents a connection that has read 1 or more
    * bytes of a request. The Server.ConnState hook for
    * StateActive fires before the request has entered a handler
    * and doesn't fire again until the request has been
    * handled. After the request is handled, the state
    * transitions to StateClosed, StateHijacked, or StateIdle.
    * For HTTP/2, StateActive fires on the transition from zero
    * to one active request, and only transitions away once all
    * active requests are complete. That means that ConnState
    * cannot be used to do per-request work; ConnState only notes
    * the overall state of the connection.
    
    
**/
var stateActive : ConnState = 1i64;
/**
    * StateIdle represents a connection that has finished
    * handling a request and is in the keep-alive state, waiting
    * for a new request. Connections transition from StateIdle
    * to either StateActive or StateClosed.
    
    
**/
var stateIdle : ConnState = 2i64;
/**
    * StateHijacked represents a hijacked connection.
    * This is a terminal state. It does not transition to StateClosed.
    
    
**/
var stateHijacked : ConnState = 3i64;
/**
    * StateClosed represents a closed connection.
    * This is a terminal state. Hijacked connections do not
    * transition to StateClosed.
    
    
**/
var stateClosed : ConnState = 4i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.2.1
**/
var statusContinue : go.GoUInt64 = 100i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.2.2
**/
var statusSwitchingProtocols : go.GoUInt64 = 101i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 2518, 10.1
**/
var statusProcessing : go.GoUInt64 = 102i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 8297
**/
var statusEarlyHints : go.GoUInt64 = 103i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.1
**/
var statusOK : go.GoUInt64 = 200i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.2
**/
var statusCreated : go.GoUInt64 = 201i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.3
**/
var statusAccepted : go.GoUInt64 = 202i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.4
**/
var statusNonAuthoritativeInfo : go.GoUInt64 = 203i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.5
**/
var statusNoContent : go.GoUInt64 = 204i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.6
**/
var statusResetContent : go.GoUInt64 = 205i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.3.7
**/
var statusPartialContent : go.GoUInt64 = 206i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 4918, 11.1
**/
var statusMultiStatus : go.GoUInt64 = 207i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 5842, 7.1
**/
var statusAlreadyReported : go.GoUInt64 = 208i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 3229, 10.4.1
**/
var statusIMUsed : go.GoUInt64 = 226i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.1
**/
var statusMultipleChoices : go.GoUInt64 = 300i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.2
**/
var statusMovedPermanently : go.GoUInt64 = 301i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.3
**/
var statusFound : go.GoUInt64 = 302i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.4
**/
var statusSeeOther : go.GoUInt64 = 303i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.5
**/
var statusNotModified : go.GoUInt64 = 304i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.6
**/
var statusUseProxy : go.GoUInt64 = 305i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.8
**/
var statusTemporaryRedirect : go.GoUInt64 = 307i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.4.9
**/
var statusPermanentRedirect : go.GoUInt64 = 308i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.1
**/
var statusBadRequest : go.GoUInt64 = 400i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.2
**/
var statusUnauthorized : go.GoUInt64 = 401i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.3
**/
var statusPaymentRequired : go.GoUInt64 = 402i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.4
**/
var statusForbidden : go.GoUInt64 = 403i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.5
**/
var statusNotFound : go.GoUInt64 = 404i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.6
**/
var statusMethodNotAllowed : go.GoUInt64 = 405i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.7
**/
var statusNotAcceptable : go.GoUInt64 = 406i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.8
**/
var statusProxyAuthRequired : go.GoUInt64 = 407i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.9
**/
var statusRequestTimeout : go.GoUInt64 = 408i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.10
**/
var statusConflict : go.GoUInt64 = 409i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.11
**/
var statusGone : go.GoUInt64 = 410i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.12
**/
var statusLengthRequired : go.GoUInt64 = 411i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.13
**/
var statusPreconditionFailed : go.GoUInt64 = 412i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.14
**/
var statusRequestEntityTooLarge : go.GoUInt64 = 413i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.15
**/
var statusRequestURITooLong : go.GoUInt64 = 414i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.16
**/
var statusUnsupportedMediaType : go.GoUInt64 = 415i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.17
**/
var statusRequestedRangeNotSatisfiable : go.GoUInt64 = 416i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.18
**/
var statusExpectationFailed : go.GoUInt64 = 417i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.19 (Unused)
**/
var statusTeapot : go.GoUInt64 = 418i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.20
**/
var statusMisdirectedRequest : go.GoUInt64 = 421i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.21
**/
var statusUnprocessableEntity : go.GoUInt64 = 422i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 4918, 11.3
**/
var statusLocked : go.GoUInt64 = 423i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 4918, 11.4
**/
var statusFailedDependency : go.GoUInt64 = 424i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 8470, 5.2.
**/
var statusTooEarly : go.GoUInt64 = 425i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.5.22
**/
var statusUpgradeRequired : go.GoUInt64 = 426i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 6585, 3
**/
var statusPreconditionRequired : go.GoUInt64 = 428i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 6585, 4
**/
var statusTooManyRequests : go.GoUInt64 = 429i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 6585, 5
**/
var statusRequestHeaderFieldsTooLarge : go.GoUInt64 = 431i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 7725, 3
**/
var statusUnavailableForLegalReasons : go.GoUInt64 = 451i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.6.1
**/
var statusInternalServerError : go.GoUInt64 = 500i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.6.2
**/
var statusNotImplemented : go.GoUInt64 = 501i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.6.3
**/
var statusBadGateway : go.GoUInt64 = 502i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.6.4
**/
var statusServiceUnavailable : go.GoUInt64 = 503i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.6.5
**/
var statusGatewayTimeout : go.GoUInt64 = 504i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 9110, 15.6.6
**/
var statusHTTPVersionNotSupported : go.GoUInt64 = 505i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 2295, 8.1
**/
var statusVariantAlsoNegotiates : go.GoUInt64 = 506i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 4918, 11.5
**/
var statusInsufficientStorage : go.GoUInt64 = 507i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 5842, 7.2
**/
var statusLoopDetected : go.GoUInt64 = 508i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 2774, 7
**/
var statusNotExtended : go.GoUInt64 = 510i64;
/**
    * HTTP status codes as registered with IANA.
    * See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    
    * RFC 6585, 6
**/
var statusNetworkAuthenticationRequired : go.GoUInt64 = 511i64;
/**
    * DefaultMaxIdleConnsPerHost is the default value of Transport's
    * MaxIdleConnsPerHost.
    
    
**/
var defaultMaxIdleConnsPerHost : go.GoUInt64 = 2i64;
/**
    * DefaultClient is the default Client and is used by Get, Head, and Post.
    
    
**/
var defaultClient(get, set) : go.Ref<go._internal.net.http.Http_client.Client>;
private function get_defaultClient():go.Ref<go._internal.net.http.Http_client.Client> return go._internal.net.http.Http_defaultclient.defaultClient;
private function set_defaultClient(v:go.Ref<go._internal.net.http.Http_client.Client>):go.Ref<go._internal.net.http.Http_client.Client> {
    go._internal.net.http.Http_defaultclient.defaultClient = v;
    return v;
}
/**
    * ErrSchemeMismatch is returned when a server returns an HTTP response to an HTTPS client.
    
    
**/
var errSchemeMismatch(get, set) : go.Error;
private function get_errSchemeMismatch():go.Error return go._internal.net.http.Http_errschememismatch.errSchemeMismatch;
private function set_errSchemeMismatch(v:go.Error):go.Error {
    go._internal.net.http.Http_errschememismatch.errSchemeMismatch = v;
    return v;
}
/**
    * ErrUseLastResponse can be returned by Client.CheckRedirect hooks to
    * control how redirects are processed. If returned, the next request
    * is not sent and the most recent response is returned with its body
    * unclosed.
    
    
**/
var errUseLastResponse(get, set) : go.Error;
private function get_errUseLastResponse():go.Error return go._internal.net.http.Http_erruselastresponse.errUseLastResponse;
private function set_errUseLastResponse(v:go.Error):go.Error {
    go._internal.net.http.Http_erruselastresponse.errUseLastResponse = v;
    return v;
}
/**
    * NoBody is an io.ReadCloser with no bytes. Read always returns EOF
    * and Close always returns nil. It can be used in an outgoing client
    * request to explicitly signal that a request has zero bytes.
    * An alternative, however, is to simply set Request.Body to nil.
    
    
**/
var noBody(get, set) : go._internal.net.http.Http_t_nobody.T_noBody;
private function get_noBody():go._internal.net.http.Http_t_nobody.T_noBody return go._internal.net.http.Http_nobody.noBody;
private function set_noBody(v:go._internal.net.http.Http_t_nobody.T_noBody):go._internal.net.http.Http_t_nobody.T_noBody {
    go._internal.net.http.Http_nobody.noBody = v;
    return v;
}
/**
    * ErrMissingFile is returned by FormFile when the provided file field name
    * is either not present in the request or not a file field.
    
    
**/
var errMissingFile(get, set) : go.Error;
private function get_errMissingFile():go.Error return go._internal.net.http.Http_errmissingfile.errMissingFile;
private function set_errMissingFile(v:go.Error):go.Error {
    go._internal.net.http.Http_errmissingfile.errMissingFile = v;
    return v;
}
/**
    * ErrNotSupported indicates that a feature is not supported.
    * 
    * It is returned by ResponseController methods to indicate that
    * the handler does not support the method, and by the Push method
    * of Pusher implementations to indicate that HTTP/2 Push support
    * is not available.
    
    
**/
var errNotSupported(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errNotSupported():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errnotsupported.errNotSupported;
private function set_errNotSupported(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errnotsupported.errNotSupported = v;
    return v;
}
/**
    * Deprecated: ErrUnexpectedTrailer is no longer returned by
    * anything in the net/http package. Callers should not
    * compare errors against this variable.
    
    
**/
var errUnexpectedTrailer(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errUnexpectedTrailer():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errunexpectedtrailer.errUnexpectedTrailer;
private function set_errUnexpectedTrailer(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errunexpectedtrailer.errUnexpectedTrailer = v;
    return v;
}
/**
    * ErrMissingBoundary is returned by Request.MultipartReader when the
    * request's Content-Type does not include a "boundary" parameter.
    
    
**/
var errMissingBoundary(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errMissingBoundary():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errmissingboundary.errMissingBoundary;
private function set_errMissingBoundary(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errmissingboundary.errMissingBoundary = v;
    return v;
}
/**
    * ErrNotMultipart is returned by Request.MultipartReader when the
    * request's Content-Type is not multipart/form-data.
    
    
**/
var errNotMultipart(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errNotMultipart():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errnotmultipart.errNotMultipart;
private function set_errNotMultipart(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errnotmultipart.errNotMultipart = v;
    return v;
}
/**
    * Deprecated: ErrHeaderTooLong is no longer returned by
    * anything in the net/http package. Callers should not
    * compare errors against this variable.
    
    
**/
var errHeaderTooLong(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errHeaderTooLong():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errheadertoolong.errHeaderTooLong;
private function set_errHeaderTooLong(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errheadertoolong.errHeaderTooLong = v;
    return v;
}
/**
    * Deprecated: ErrShortBody is no longer returned by
    * anything in the net/http package. Callers should not
    * compare errors against this variable.
    
    
**/
var errShortBody(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errShortBody():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errshortbody.errShortBody;
private function set_errShortBody(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errshortbody.errShortBody = v;
    return v;
}
/**
    * Deprecated: ErrMissingContentLength is no longer returned by
    * anything in the net/http package. Callers should not
    * compare errors against this variable.
    
    
**/
var errMissingContentLength(get, set) : go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>;
private function get_errMissingContentLength():go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> return go._internal.net.http.Http_errmissingcontentlength.errMissingContentLength;
private function set_errMissingContentLength(v:go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError>):go.Ref<go._internal.net.http.Http_protocolerror.ProtocolError> {
    go._internal.net.http.Http_errmissingcontentlength.errMissingContentLength = v;
    return v;
}
/**
    * ErrNoCookie is returned by Request's Cookie method when a cookie is not found.
    
    
**/
var errNoCookie(get, set) : go.Error;
private function get_errNoCookie():go.Error return go._internal.net.http.Http_errnocookie.errNoCookie;
private function set_errNoCookie(v:go.Error):go.Error {
    go._internal.net.http.Http_errnocookie.errNoCookie = v;
    return v;
}
/**
    * ErrNoLocation is returned by Response's Location method
    * when no Location header is present.
    
    
**/
var errNoLocation(get, set) : go.Error;
private function get_errNoLocation():go.Error return go._internal.net.http.Http_errnolocation.errNoLocation;
private function set_errNoLocation(v:go.Error):go.Error {
    go._internal.net.http.Http_errnolocation.errNoLocation = v;
    return v;
}
/**
    * ErrBodyNotAllowed is returned by ResponseWriter.Write calls
    * when the HTTP method or response code does not permit a
    * body.
    
    
**/
var errBodyNotAllowed(get, set) : go.Error;
private function get_errBodyNotAllowed():go.Error return go._internal.net.http.Http_errbodynotallowed.errBodyNotAllowed;
private function set_errBodyNotAllowed(v:go.Error):go.Error {
    go._internal.net.http.Http_errbodynotallowed.errBodyNotAllowed = v;
    return v;
}
/**
    * ErrHijacked is returned by ResponseWriter.Write calls when
    * the underlying connection has been hijacked using the
    * Hijacker interface. A zero-byte write on a hijacked
    * connection will return ErrHijacked without any other side
    * effects.
    
    
**/
var errHijacked(get, set) : go.Error;
private function get_errHijacked():go.Error return go._internal.net.http.Http_errhijacked.errHijacked;
private function set_errHijacked(v:go.Error):go.Error {
    go._internal.net.http.Http_errhijacked.errHijacked = v;
    return v;
}
/**
    * ErrContentLength is returned by ResponseWriter.Write calls
    * when a Handler set a Content-Length response header with a
    * declared size and then attempted to write more bytes than
    * declared.
    
    
**/
var errContentLength(get, set) : go.Error;
private function get_errContentLength():go.Error return go._internal.net.http.Http_errcontentlength.errContentLength;
private function set_errContentLength(v:go.Error):go.Error {
    go._internal.net.http.Http_errcontentlength.errContentLength = v;
    return v;
}
/**
    * Deprecated: ErrWriteAfterFlush is no longer returned by
    * anything in the net/http package. Callers should not
    * compare errors against this variable.
    
    
**/
var errWriteAfterFlush(get, set) : go.Error;
private function get_errWriteAfterFlush():go.Error return go._internal.net.http.Http_errwriteafterflush.errWriteAfterFlush;
private function set_errWriteAfterFlush(v:go.Error):go.Error {
    go._internal.net.http.Http_errwriteafterflush.errWriteAfterFlush = v;
    return v;
}
/**
    * ServerContextKey is a context key. It can be used in HTTP
    * handlers with Context.Value to access the server that
    * started the handler. The associated value will be of
    * type *Server.
    
    
**/
var serverContextKey(get, set) : go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey>;
private function get_serverContextKey():go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey> return go._internal.net.http.Http_servercontextkey.serverContextKey;
private function set_serverContextKey(v:go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey>):go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey> {
    go._internal.net.http.Http_servercontextkey.serverContextKey = v;
    return v;
}
/**
    * LocalAddrContextKey is a context key. It can be used in
    * HTTP handlers with Context.Value to access the local
    * address the connection arrived on.
    * The associated value will be of type net.Addr.
    
    
**/
var localAddrContextKey(get, set) : go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey>;
private function get_localAddrContextKey():go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey> return go._internal.net.http.Http_localaddrcontextkey.localAddrContextKey;
private function set_localAddrContextKey(v:go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey>):go.Ref<go._internal.net.http.Http_t_contextkey.T_contextKey> {
    go._internal.net.http.Http_localaddrcontextkey.localAddrContextKey = v;
    return v;
}
/**
    * ErrAbortHandler is a sentinel panic value to abort a handler.
    * While any panic from ServeHTTP aborts the response to the client,
    * panicking with ErrAbortHandler also suppresses logging of a stack
    * trace to the server's error log.
    
    
**/
var errAbortHandler(get, set) : go.Error;
private function get_errAbortHandler():go.Error return go._internal.net.http.Http_erraborthandler.errAbortHandler;
private function set_errAbortHandler(v:go.Error):go.Error {
    go._internal.net.http.Http_erraborthandler.errAbortHandler = v;
    return v;
}
/**
    * DefaultServeMux is the default ServeMux used by Serve.
    
    
**/
var defaultServeMux(get, set) : go.Ref<go._internal.net.http.Http_servemux.ServeMux>;
private function get_defaultServeMux():go.Ref<go._internal.net.http.Http_servemux.ServeMux> return go._internal.net.http.Http_defaultservemux.defaultServeMux;
private function set_defaultServeMux(v:go.Ref<go._internal.net.http.Http_servemux.ServeMux>):go.Ref<go._internal.net.http.Http_servemux.ServeMux> {
    go._internal.net.http.Http_defaultservemux.defaultServeMux = v;
    return v;
}
/**
    * ErrServerClosed is returned by the Server's Serve, ServeTLS, ListenAndServe,
    * and ListenAndServeTLS methods after a call to Shutdown or Close.
    
    
**/
var errServerClosed(get, set) : go.Error;
private function get_errServerClosed():go.Error return go._internal.net.http.Http_errserverclosed.errServerClosed;
private function set_errServerClosed(v:go.Error):go.Error {
    go._internal.net.http.Http_errserverclosed.errServerClosed = v;
    return v;
}
/**
    * ErrHandlerTimeout is returned on ResponseWriter Write calls
    * in handlers which have timed out.
    
    
**/
var errHandlerTimeout(get, set) : go.Error;
private function get_errHandlerTimeout():go.Error return go._internal.net.http.Http_errhandlertimeout.errHandlerTimeout;
private function set_errHandlerTimeout(v:go.Error):go.Error {
    go._internal.net.http.Http_errhandlertimeout.errHandlerTimeout = v;
    return v;
}
/**
    * ErrLineTooLong is returned when reading request or response bodies
    * with malformed chunked encoding.
    
    
**/
var errLineTooLong(get, set) : go.Error;
private function get_errLineTooLong():go.Error return go._internal.net.http.Http_errlinetoolong.errLineTooLong;
private function set_errLineTooLong(v:go.Error):go.Error {
    go._internal.net.http.Http_errlinetoolong.errLineTooLong = v;
    return v;
}
/**
    * ErrBodyReadAfterClose is returned when reading a Request or Response
    * Body after the body has been closed. This typically happens when the body is
    * read after an HTTP Handler calls WriteHeader or Write on its
    * ResponseWriter.
    
    
**/
var errBodyReadAfterClose(get, set) : go.Error;
private function get_errBodyReadAfterClose():go.Error return go._internal.net.http.Http_errbodyreadafterclose.errBodyReadAfterClose;
private function set_errBodyReadAfterClose(v:go.Error):go.Error {
    go._internal.net.http.Http_errbodyreadafterclose.errBodyReadAfterClose = v;
    return v;
}
/**
    * ErrSkipAltProtocol is a sentinel error value defined by Transport.RegisterProtocol.
    
    
**/
var errSkipAltProtocol(get, set) : go.Error;
private function get_errSkipAltProtocol():go.Error return go._internal.net.http.Http_errskipaltprotocol.errSkipAltProtocol;
private function set_errSkipAltProtocol(v:go.Error):go.Error {
    go._internal.net.http.Http_errskipaltprotocol.errSkipAltProtocol = v;
    return v;
}
/**
    * DefaultTransport is the default implementation of Transport and is
    * used by DefaultClient. It establishes network connections as needed
    * and caches them for reuse by subsequent calls. It uses HTTP proxies
    * as directed by the environment variables HTTP_PROXY, HTTPS_PROXY
    * and NO_PROXY (or the lowercase versions thereof).
    
    
**/
var defaultTransport(get, set) : RoundTripper;
private function get_defaultTransport():RoundTripper return go._internal.net.http.Http_defaulttransport.defaultTransport;
private function set_defaultTransport(v:RoundTripper):go._internal.net.http.Http_roundtripper.RoundTripper {
    go._internal.net.http.Http_defaulttransport.defaultTransport = v;
    return v;
}
/**
    * RoundTripper is an interface representing the ability to execute a
    * single HTTP transaction, obtaining the Response for a given Request.
    * 
    * A RoundTripper must be safe for concurrent use by multiple
    * goroutines.
    
    
    * @see https://pkg.go.dev/net/http/#RoundTripper
**/
@:eager typedef RoundTripper = go._internal.net.http.Http_roundtripper.RoundTripper;
/**
    * A FileSystem implements access to a collection of named files.
    * The elements in a file path are separated by slash ('/', U+002F)
    * characters, regardless of host operating system convention.
    * See the FileServer function to convert a FileSystem to a Handler.
    * 
    * This interface predates the fs.FS interface, which can be used instead:
    * the FS adapter function converts an fs.FS to a FileSystem.
    
    
    * @see https://pkg.go.dev/net/http/#FileSystem
**/
@:eager typedef FileSystem = go._internal.net.http.Http_filesystem.FileSystem;
/**
    * A File is returned by a FileSystem's Open method and can be
    * served by the FileServer implementation.
    * 
    * The methods should behave the same as those on an *os.File.
    
    
    * @see https://pkg.go.dev/net/http/#File
**/
@:eager typedef File = go._internal.net.http.Http_file.File;
/**
    * Pusher is the interface implemented by ResponseWriters that support
    * HTTP/2 server push. For more background, see
    * https://tools.ietf.org/html/rfc7540#section-8.2.
    
    
    * @see https://pkg.go.dev/net/http/#Pusher
**/
@:eager typedef Pusher = go._internal.net.http.Http_pusher.Pusher;
/**
    * A CookieJar manages storage and use of cookies in HTTP requests.
    * 
    * Implementations of CookieJar must be safe for concurrent use by multiple
    * goroutines.
    * 
    * The net/http/cookiejar package provides a CookieJar implementation.
    
    
    * @see https://pkg.go.dev/net/http/#CookieJar
**/
@:eager typedef CookieJar = go._internal.net.http.Http_cookiejar.CookieJar;
/**
    * A Handler responds to an HTTP request.
    * 
    * ServeHTTP should write reply headers and data to the ResponseWriter
    * and then return. Returning signals that the request is finished; it
    * is not valid to use the ResponseWriter or read from the
    * Request.Body after or concurrently with the completion of the
    * ServeHTTP call.
    * 
    * Depending on the HTTP client software, HTTP protocol version, and
    * any intermediaries between the client and the Go server, it may not
    * be possible to read from the Request.Body after writing to the
    * ResponseWriter. Cautious handlers should read the Request.Body
    * first, and then reply.
    * 
    * Except for reading the body, handlers should not modify the
    * provided Request.
    * 
    * If ServeHTTP panics, the server (the caller of ServeHTTP) assumes
    * that the effect of the panic was isolated to the active request.
    * It recovers the panic, logs a stack trace to the server error log,
    * and either closes the network connection or sends an HTTP/2
    * RST_STREAM, depending on the HTTP protocol. To abort a handler so
    * the client sees an interrupted response but the server doesn't log
    * an error, panic with the value ErrAbortHandler.
    
    
    * @see https://pkg.go.dev/net/http/#Handler
**/
@:eager typedef Handler = go._internal.net.http.Http_handler.Handler;
/**
    * A ResponseWriter interface is used by an HTTP handler to
    * construct an HTTP response.
    * 
    * A ResponseWriter may not be used after the Handler.ServeHTTP method
    * has returned.
    
    
    * @see https://pkg.go.dev/net/http/#ResponseWriter
**/
@:eager typedef ResponseWriter = go._internal.net.http.Http_responsewriter.ResponseWriter;
/**
    * The Flusher interface is implemented by ResponseWriters that allow
    * an HTTP handler to flush buffered data to the client.
    * 
    * The default HTTP/1.x and HTTP/2 ResponseWriter implementations
    * support Flusher, but ResponseWriter wrappers may not. Handlers
    * should always test for this ability at runtime.
    * 
    * Note that even for ResponseWriters that support Flush,
    * if the client is connected through an HTTP proxy,
    * the buffered data may not reach the client until the response
    * completes.
    
    
    * @see https://pkg.go.dev/net/http/#Flusher
**/
@:eager typedef Flusher = go._internal.net.http.Http_flusher.Flusher;
/**
    * The Hijacker interface is implemented by ResponseWriters that allow
    * an HTTP handler to take over the connection.
    * 
    * The default ResponseWriter for HTTP/1.x connections supports
    * Hijacker, but HTTP/2 connections intentionally do not.
    * ResponseWriter wrappers may also not support Hijacker. Handlers
    * should always test for this ability at runtime.
    
    
    * @see https://pkg.go.dev/net/http/#Hijacker
**/
@:eager typedef Hijacker = go._internal.net.http.Http_hijacker.Hijacker;
/**
    * The CloseNotifier interface is implemented by ResponseWriters which
    * allow detecting when the underlying connection has gone away.
    * 
    * This mechanism can be used to cancel long operations on the server
    * if the client has disconnected before the response is ready.
    * 
    * Deprecated: the CloseNotifier interface predates Go's context package.
    * New code should use Request.Context instead.
    
    
    * @see https://pkg.go.dev/net/http/#CloseNotifier
**/
@:eager typedef CloseNotifier = go._internal.net.http.Http_closenotifier.CloseNotifier;
/**
    * A Client is an HTTP client. Its zero value (DefaultClient) is a
    * usable client that uses DefaultTransport.
    * 
    * The Client's Transport typically has internal state (cached TCP
    * connections), so Clients should be reused instead of created as
    * needed. Clients are safe for concurrent use by multiple goroutines.
    * 
    * A Client is higher-level than a RoundTripper (such as Transport)
    * and additionally handles HTTP details such as cookies and
    * redirects.
    * 
    * When following redirects, the Client will forward all headers set on the
    * initial Request except:
    * 
    * • when forwarding sensitive headers like "Authorization",
    * "WWW-Authenticate", and "Cookie" to untrusted targets.
    * These headers will be ignored when following a redirect to a domain
    * that is not a subdomain match or exact match of the initial domain.
    * For example, a redirect from "foo.com" to either "foo.com" or "sub.foo.com"
    * will forward the sensitive headers, but a redirect to "bar.com" will not.
    * 
    * • when forwarding the "Cookie" header with a non-nil cookie Jar.
    * Since each redirect may mutate the state of the cookie jar,
    * a redirect may possibly alter a cookie set in the initial request.
    * When forwarding the "Cookie" header, any mutated cookies will be omitted,
    * with the expectation that the Jar will insert those mutated cookies
    * with the updated values (assuming the origin matches).
    * If Jar is nil, the initial cookies are forwarded without change.
    
    
    * @see https://pkg.go.dev/net/http/#Client
**/
@:eager typedef Client = go._internal.net.http.Http_client.Client;
/**
    * A Cookie represents an HTTP cookie as sent in the Set-Cookie header of an
    * HTTP response or the Cookie header of an HTTP request.
    * 
    * See https://tools.ietf.org/html/rfc6265 for details.
    
    
    * @see https://pkg.go.dev/net/http/#Cookie
**/
@:eager typedef Cookie = go._internal.net.http.Http_cookie.Cookie;
/**
    * PushOptions describes options for Pusher.Push.
    
    
    * @see https://pkg.go.dev/net/http/#PushOptions
**/
@:eager typedef PushOptions = go._internal.net.http.Http_pushoptions.PushOptions;
/**
    * ProtocolError represents an HTTP protocol error.
    * 
    * Deprecated: Not all errors in the http package related to protocol errors
    * are of type ProtocolError.
    
    
    * @see https://pkg.go.dev/net/http/#ProtocolError
**/
@:eager typedef ProtocolError = go._internal.net.http.Http_protocolerror.ProtocolError;
/**
    * A Request represents an HTTP request received by a server
    * or to be sent by a client.
    * 
    * The field semantics differ slightly between client and server
    * usage. In addition to the notes on the fields below, see the
    * documentation for Request.Write and RoundTripper.
    
    
    * @see https://pkg.go.dev/net/http/#Request
**/
@:eager typedef Request = go._internal.net.http.Http_request.Request;
/**
    * MaxBytesError is returned by MaxBytesReader when its read limit is exceeded.
    
    
    * @see https://pkg.go.dev/net/http/#MaxBytesError
**/
@:eager typedef MaxBytesError = go._internal.net.http.Http_maxbyteserror.MaxBytesError;
/**
    * Response represents the response from an HTTP request.
    * 
    * The Client and Transport return Responses from servers once
    * the response headers have been received. The response body
    * is streamed on demand as the Body field is read.
    
    
    * @see https://pkg.go.dev/net/http/#Response
**/
@:eager typedef Response = go._internal.net.http.Http_response.Response;
/**
    * A ResponseController is used by an HTTP handler to control the response.
    * 
    * A ResponseController may not be used after the Handler.ServeHTTP method has returned.
    
    
    * @see https://pkg.go.dev/net/http/#ResponseController
**/
@:eager typedef ResponseController = go._internal.net.http.Http_responsecontroller.ResponseController;
/**
    * ServeMux is an HTTP request multiplexer.
    * It matches the URL of each incoming request against a list of registered
    * patterns and calls the handler for the pattern that
    * most closely matches the URL.
    * 
    * Patterns name fixed, rooted paths, like "/favicon.ico",
    * or rooted subtrees, like "/images/" (note the trailing slash).
    * Longer patterns take precedence over shorter ones, so that
    * if there are handlers registered for both "/images/"
    * and "/images/thumbnails/", the latter handler will be
    * called for paths beginning with "/images/thumbnails/" and the
    * former will receive requests for any other paths in the
    * "/images/" subtree.
    * 
    * Note that since a pattern ending in a slash names a rooted subtree,
    * the pattern "/" matches all paths not matched by other registered
    * patterns, not just the URL with Path == "/".
    * 
    * If a subtree has been registered and a request is received naming the
    * subtree root without its trailing slash, ServeMux redirects that
    * request to the subtree root (adding the trailing slash). This behavior can
    * be overridden with a separate registration for the path without
    * the trailing slash. For example, registering "/images/" causes ServeMux
    * to redirect a request for "/images" to "/images/", unless "/images" has
    * been registered separately.
    * 
    * Patterns may optionally begin with a host name, restricting matches to
    * URLs on that host only. Host-specific patterns take precedence over
    * general patterns, so that a handler might register for the two patterns
    * "/codesearch" and "codesearch.google.com/" without also taking over
    * requests for "http://www.google.com/".
    * 
    * ServeMux also takes care of sanitizing the URL request path and the Host
    * header, stripping the port number and redirecting any request containing . or
    * .. elements or repeated slashes to an equivalent, cleaner URL.
    
    
    * @see https://pkg.go.dev/net/http/#ServeMux
**/
@:eager typedef ServeMux = go._internal.net.http.Http_servemux.ServeMux;
/**
    * A Server defines parameters for running an HTTP server.
    * The zero value for Server is a valid configuration.
    
    
    * @see https://pkg.go.dev/net/http/#Server
**/
@:eager typedef Server = go._internal.net.http.Http_server.Server;
/**
    * Transport is an implementation of RoundTripper that supports HTTP,
    * HTTPS, and HTTP proxies (for either HTTP or HTTPS with CONNECT).
    * 
    * By default, Transport caches connections for future re-use.
    * This may leave many open connections when accessing many hosts.
    * This behavior can be managed using Transport's CloseIdleConnections method
    * and the MaxIdleConnsPerHost and DisableKeepAlives fields.
    * 
    * Transports should be reused instead of created as needed.
    * Transports are safe for concurrent use by multiple goroutines.
    * 
    * A Transport is a low-level primitive for making HTTP and HTTPS requests.
    * For high-level functionality, such as cookies and redirects, see Client.
    * 
    * Transport uses HTTP/1.1 for HTTP URLs and either HTTP/1.1 or HTTP/2
    * for HTTPS URLs, depending on whether the server supports HTTP/2,
    * and how the Transport is configured. The DefaultTransport supports HTTP/2.
    * To explicitly enable HTTP/2 on a transport, use golang.org/x/net/http2
    * and call ConfigureTransport. See the package docs for more about HTTP/2.
    * 
    * Responses with status codes in the 1xx range are either handled
    * automatically (100 expect-continue) or ignored. The one
    * exception is HTTP status code 101 (Switching Protocols), which is
    * considered a terminal status and returned by RoundTrip. To see the
    * ignored 1xx responses, use the httptrace trace package's
    * ClientTrace.Got1xxResponse.
    * 
    * Transport only retries a request upon encountering a network error
    * if the connection has been already been used successfully and if the
    * request is idempotent and either has no body or has its Request.GetBody
    * defined. HTTP requests are considered idempotent if they have HTTP methods
    * GET, HEAD, OPTIONS, or TRACE; or if their Header map contains an
    * "Idempotency-Key" or "X-Idempotency-Key" entry. If the idempotency key
    * value is a zero-length slice, the request is treated as idempotent but the
    * header is not sent on the wire.
    
    
    * @see https://pkg.go.dev/net/http/#Transport
**/
@:eager typedef Transport = go._internal.net.http.Http_transport.Transport;
/**
    * SameSite allows a server to define a cookie attribute making it impossible for
    * the browser to send this cookie along with cross-site requests. The main
    * goal is to mitigate the risk of cross-origin information leakage, and provide
    * some protection against cross-site request forgery attacks.
    * 
    * See https://tools.ietf.org/html/draft-ietf-httpbis-cookie-same-site-00 for details.
    * @see https://pkg.go.dev/net/http/#SameSite
**/
@:eager typedef SameSite = go._internal.net.http.Http_samesite.SameSite;
/**
    * A Dir implements FileSystem using the native file system restricted to a
    * specific directory tree.
    * 
    * While the FileSystem.Open method takes '/'-separated paths, a Dir's string
    * value is a filename on the native file system, not a URL, so it is separated
    * by filepath.Separator, which isn't necessarily '/'.
    * 
    * Note that Dir could expose sensitive files and directories. Dir will follow
    * symlinks pointing out of the directory tree, which can be especially dangerous
    * if serving from a directory in which users are able to create arbitrary symlinks.
    * Dir will also allow access to files and directories starting with a period,
    * which could expose sensitive directories like .git or sensitive files like
    * .htpasswd. To exclude files with a leading period, remove the files/directories
    * from the server or create a custom FileSystem implementation.
    * 
    * An empty Dir is treated as ".".
    * @see https://pkg.go.dev/net/http/#Dir
**/
@:eager typedef Dir = go._internal.net.http.Http_dir.Dir;
/**
    * A Header represents the key-value pairs in an HTTP header.
    * 
    * The keys should be in canonical form, as returned by
    * CanonicalHeaderKey.
    * @see https://pkg.go.dev/net/http/#Header
**/
@:eager typedef Header = go._internal.net.http.Http_header.Header;
/**
    * The HandlerFunc type is an adapter to allow the use of
    * ordinary functions as HTTP handlers. If f is a function
    * with the appropriate signature, HandlerFunc(f) is a
    * Handler that calls f.
    * @see https://pkg.go.dev/net/http/#HandlerFunc
**/
@:eager typedef HandlerFunc = go._internal.net.http.Http_handlerfunc.HandlerFunc;
/**
    * A ConnState represents the state of a client connection to a server.
    * It's used by the optional Server.ConnState hook.
    * @see https://pkg.go.dev/net/http/#ConnState
**/
@:eager typedef ConnState = go._internal.net.http.Http_connstate.ConnState;
@:eager typedef Client_asInterface = go._internal.net.http.Http_client_asinterface.Client_asInterface;
@:eager typedef ClientPointer = go._internal.net.http.Http_clientpointer.ClientPointer;
@:eager typedef Cookie_asInterface = go._internal.net.http.Http_cookie_asinterface.Cookie_asInterface;
@:eager typedef CookiePointer = go._internal.net.http.Http_cookiepointer.CookiePointer;
@:eager typedef PushOptions_asInterface = go._internal.net.http.Http_pushoptions_asinterface.PushOptions_asInterface;
@:eager typedef PushOptionsPointer = go._internal.net.http.Http_pushoptionspointer.PushOptionsPointer;
@:eager typedef ProtocolError_asInterface = go._internal.net.http.Http_protocolerror_asinterface.ProtocolError_asInterface;
@:eager typedef ProtocolErrorPointer = go._internal.net.http.Http_protocolerrorpointer.ProtocolErrorPointer;
@:eager typedef Request_asInterface = go._internal.net.http.Http_request_asinterface.Request_asInterface;
@:eager typedef RequestPointer = go._internal.net.http.Http_requestpointer.RequestPointer;
@:eager typedef MaxBytesError_asInterface = go._internal.net.http.Http_maxbyteserror_asinterface.MaxBytesError_asInterface;
@:eager typedef MaxBytesErrorPointer = go._internal.net.http.Http_maxbyteserrorpointer.MaxBytesErrorPointer;
@:eager typedef Response_asInterface = go._internal.net.http.Http_response_asinterface.Response_asInterface;
@:eager typedef ResponsePointer = go._internal.net.http.Http_responsepointer.ResponsePointer;
@:eager typedef ResponseController_asInterface = go._internal.net.http.Http_responsecontroller_asinterface.ResponseController_asInterface;
@:eager typedef ResponseControllerPointer = go._internal.net.http.Http_responsecontrollerpointer.ResponseControllerPointer;
@:eager typedef ServeMux_asInterface = go._internal.net.http.Http_servemux_asinterface.ServeMux_asInterface;
@:eager typedef ServeMuxPointer = go._internal.net.http.Http_servemuxpointer.ServeMuxPointer;
@:eager typedef Server_asInterface = go._internal.net.http.Http_server_asinterface.Server_asInterface;
@:eager typedef ServerPointer = go._internal.net.http.Http_serverpointer.ServerPointer;
@:eager typedef Transport_asInterface = go._internal.net.http.Http_transport_asinterface.Transport_asInterface;
@:eager typedef TransportPointer = go._internal.net.http.Http_transportpointer.TransportPointer;
@:eager typedef SameSite_asInterface = go._internal.net.http.Http_samesite_asinterface.SameSite_asInterface;
@:eager typedef SameSitePointer = go._internal.net.http.Http_samesitepointer.SameSitePointer;
@:eager typedef Dir_asInterface = go._internal.net.http.Http_dir_asinterface.Dir_asInterface;
@:eager typedef DirPointer = go._internal.net.http.Http_dirpointer.DirPointer;
@:eager typedef Header_asInterface = go._internal.net.http.Http_header_asinterface.Header_asInterface;
@:eager typedef HeaderPointer = go._internal.net.http.Http_headerpointer.HeaderPointer;
@:eager typedef HandlerFunc_asInterface = go._internal.net.http.Http_handlerfunc_asinterface.HandlerFunc_asInterface;
@:eager typedef HandlerFuncPointer = go._internal.net.http.Http_handlerfuncpointer.HandlerFuncPointer;
@:eager typedef ConnState_asInterface = go._internal.net.http.Http_connstate_asinterface.ConnState_asInterface;
@:eager typedef ConnStatePointer = go._internal.net.http.Http_connstatepointer.ConnStatePointer;
@:eager typedef ClientPointer_asInterface = go._internal.net.http.Http_clientpointer_asinterface.ClientPointer_asInterface;
@:eager typedef ClientPointerPointer = go._internal.net.http.Http_clientpointerpointer.ClientPointerPointer;
@:eager typedef CookiePointer_asInterface = go._internal.net.http.Http_cookiepointer_asinterface.CookiePointer_asInterface;
@:eager typedef CookiePointerPointer = go._internal.net.http.Http_cookiepointerpointer.CookiePointerPointer;
@:eager typedef PushOptionsPointer_asInterface = go._internal.net.http.Http_pushoptionspointer_asinterface.PushOptionsPointer_asInterface;
@:eager typedef PushOptionsPointerPointer = go._internal.net.http.Http_pushoptionspointerpointer.PushOptionsPointerPointer;
@:eager typedef ProtocolErrorPointer_asInterface = go._internal.net.http.Http_protocolerrorpointer_asinterface.ProtocolErrorPointer_asInterface;
@:eager typedef ProtocolErrorPointerPointer = go._internal.net.http.Http_protocolerrorpointerpointer.ProtocolErrorPointerPointer;
@:eager typedef RequestPointer_asInterface = go._internal.net.http.Http_requestpointer_asinterface.RequestPointer_asInterface;
@:eager typedef RequestPointerPointer = go._internal.net.http.Http_requestpointerpointer.RequestPointerPointer;
@:eager typedef MaxBytesErrorPointer_asInterface = go._internal.net.http.Http_maxbyteserrorpointer_asinterface.MaxBytesErrorPointer_asInterface;
@:eager typedef MaxBytesErrorPointerPointer = go._internal.net.http.Http_maxbyteserrorpointerpointer.MaxBytesErrorPointerPointer;
@:eager typedef ResponsePointer_asInterface = go._internal.net.http.Http_responsepointer_asinterface.ResponsePointer_asInterface;
@:eager typedef ResponsePointerPointer = go._internal.net.http.Http_responsepointerpointer.ResponsePointerPointer;
@:eager typedef ResponseControllerPointer_asInterface = go._internal.net.http.Http_responsecontrollerpointer_asinterface.ResponseControllerPointer_asInterface;
@:eager typedef ResponseControllerPointerPointer = go._internal.net.http.Http_responsecontrollerpointerpointer.ResponseControllerPointerPointer;
@:eager typedef ServeMuxPointer_asInterface = go._internal.net.http.Http_servemuxpointer_asinterface.ServeMuxPointer_asInterface;
@:eager typedef ServeMuxPointerPointer = go._internal.net.http.Http_servemuxpointerpointer.ServeMuxPointerPointer;
@:eager typedef ServerPointer_asInterface = go._internal.net.http.Http_serverpointer_asinterface.ServerPointer_asInterface;
@:eager typedef ServerPointerPointer = go._internal.net.http.Http_serverpointerpointer.ServerPointerPointer;
@:eager typedef TransportPointer_asInterface = go._internal.net.http.Http_transportpointer_asinterface.TransportPointer_asInterface;
@:eager typedef TransportPointerPointer = go._internal.net.http.Http_transportpointerpointer.TransportPointerPointer;
@:eager typedef SameSitePointer_asInterface = go._internal.net.http.Http_samesitepointer_asinterface.SameSitePointer_asInterface;
@:eager typedef SameSitePointerPointer = go._internal.net.http.Http_samesitepointerpointer.SameSitePointerPointer;
@:eager typedef DirPointer_asInterface = go._internal.net.http.Http_dirpointer_asinterface.DirPointer_asInterface;
@:eager typedef DirPointerPointer = go._internal.net.http.Http_dirpointerpointer.DirPointerPointer;
@:eager typedef HeaderPointer_asInterface = go._internal.net.http.Http_headerpointer_asinterface.HeaderPointer_asInterface;
@:eager typedef HeaderPointerPointer = go._internal.net.http.Http_headerpointerpointer.HeaderPointerPointer;
@:eager typedef HandlerFuncPointer_asInterface = go._internal.net.http.Http_handlerfuncpointer_asinterface.HandlerFuncPointer_asInterface;
@:eager typedef HandlerFuncPointerPointer = go._internal.net.http.Http_handlerfuncpointerpointer.HandlerFuncPointerPointer;
@:eager typedef ConnStatePointer_asInterface = go._internal.net.http.Http_connstatepointer_asinterface.ConnStatePointer_asInterface;
@:eager typedef ConnStatePointerPointer = go._internal.net.http.Http_connstatepointerpointer.ConnStatePointerPointer;
/**
    * 
    * Package http provides HTTP client and server implementations.
    * 
    * Get, Head, Post, and PostForm make HTTP (or HTTPS) requests:
    * 
    * 	resp, err := http.Get("http://example.com/")
    * 	...
    * 	resp, err := http.Post("http://example.com/upload", "image/jpeg", &buf)
    * 	...
    * 	resp, err := http.PostForm("http://example.com/form",
    * 		url.Values{"key": {"Value"}, "id": {"123"}})
    * 
    * The caller must close the response body when finished with it:
    * 
    * 	resp, err := http.Get("http://example.com/")
    * 	if err != nil {
    * 		// handle error
    * 	}
    * 	defer resp.Body.Close()
    * 	body, err := io.ReadAll(resp.Body)
    * 	// ...
    * 
    * # Clients and Transports
    * 
    * For control over HTTP client headers, redirect policy, and other
    * settings, create a Client:
    * 
    * 	client := &http.Client{
    * 		CheckRedirect: redirectPolicyFunc,
    * 	}
    * 
    * 	resp, err := client.Get("http://example.com")
    * 	// ...
    * 
    * 	req, err := http.NewRequest("GET", "http://example.com", nil)
    * 	// ...
    * 	req.Header.Add("If-None-Match", `W/"wyzzy"`)
    * 	resp, err := client.Do(req)
    * 	// ...
    * 
    * For control over proxies, TLS configuration, keep-alives,
    * compression, and other settings, create a Transport:
    * 
    * 	tr := &http.Transport{
    * 		MaxIdleConns:       10,
    * 		IdleConnTimeout:    30 * time.Second,
    * 		DisableCompression: true,
    * 	}
    * 	client := &http.Client{Transport: tr}
    * 	resp, err := client.Get("https://example.com")
    * 
    * Clients and Transports are safe for concurrent use by multiple
    * goroutines and for efficiency should only be created once and re-used.
    * 
    * # Servers
    * 
    * ListenAndServe starts an HTTP server with a given address and handler.
    * The handler is usually nil, which means to use DefaultServeMux.
    * Handle and HandleFunc add handlers to DefaultServeMux:
    * 
    * 	http.Handle("/foo", fooHandler)
    * 
    * 	http.HandleFunc("/bar", func(w http.ResponseWriter, r *http.Request) {
    * 		fmt.Fprintf(w, "Hello, %q", html.EscapeString(r.URL.Path))
    * 	})
    * 
    * 	log.Fatal(http.ListenAndServe(":8080", nil))
    * 
    * More control over the server's behavior is available by creating a
    * custom Server:
    * 
    * 	s := &http.Server{
    * 		Addr:           ":8080",
    * 		Handler:        myHandler,
    * 		ReadTimeout:    10 * time.Second,
    * 		WriteTimeout:   10 * time.Second,
    * 		MaxHeaderBytes: 1 << 20,
    * 	}
    * 	log.Fatal(s.ListenAndServe())
    * 
    * # HTTP/2
    * 
    * Starting with Go 1.6, the http package has transparent support for the
    * HTTP/2 protocol when using HTTPS. Programs that must disable HTTP/2
    * can do so by setting Transport.TLSNextProto (for clients) or
    * Server.TLSNextProto (for servers) to a non-nil, empty
    * map. Alternatively, the following GODEBUG settings are
    * currently supported:
    * 
    * 	GODEBUG=http2client=0  # disable HTTP/2 client support
    * 	GODEBUG=http2server=0  # disable HTTP/2 server support
    * 	GODEBUG=http2debug=1   # enable verbose HTTP/2 debug logs
    * 	GODEBUG=http2debug=2   # ... even more verbose, with frame dumps
    * 
    * Please report any issues before disabling HTTP/2 support: https://golang.org/s/http2bug
    * 
    * The http package's Transport and Server both automatically enable
    * HTTP/2 support for simple configurations. To enable HTTP/2 for more
    * complex configurations, to use lower-level HTTP/2 features, or to use
    * a newer version of Go's http2 package, import "golang.org/x/net/http2"
    * directly and use its ConfigureTransport and/or ConfigureServer
    * functions. Manually configuring HTTP/2 via the golang.org/x/net/http2
    * package takes precedence over the net/http package's built-in HTTP/2
    * support.
    * 
**/
class Http {
    /**
        * Get issues a GET to the specified URL. If the response is one of
        * the following redirect codes, Get follows the redirect, up to a
        * maximum of 10 redirects:
        * 
        * 	301 (Moved Permanently)
        * 	302 (Found)
        * 	303 (See Other)
        * 	307 (Temporary Redirect)
        * 	308 (Permanent Redirect)
        * 
        * An error is returned if there were too many redirects or if there
        * was an HTTP protocol error. A non-2xx response doesn't cause an
        * error. Any returned error will be of type *url.Error. The url.Error
        * value's Timeout method will report true if the request timed out.
        * 
        * When err is nil, resp always contains a non-nil resp.Body.
        * Caller should close resp.Body when done reading from it.
        * 
        * Get is a wrapper around DefaultClient.Get.
        * 
        * To make a request with custom headers, use NewRequest and
        * DefaultClient.Do.
        * 
        * To make a request with a specified context.Context, use NewRequestWithContext
        * and DefaultClient.Do.
        * @see https://pkg.go.dev/net/http/#Get
    **/
    static public inline function get(_url:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return go._internal.net.http.Http_get.get(_url);
    /**
        * Post issues a POST to the specified URL.
        * 
        * Caller should close resp.Body when done reading from it.
        * 
        * If the provided body is an io.Closer, it is closed after the
        * request.
        * 
        * Post is a wrapper around DefaultClient.Post.
        * 
        * To set custom headers, use NewRequest and DefaultClient.Do.
        * 
        * See the Client.Do method documentation for details on how redirects
        * are handled.
        * 
        * To make a request with a specified context.Context, use NewRequestWithContext
        * and DefaultClient.Do.
        * @see https://pkg.go.dev/net/http/#Post
    **/
    static public inline function post(_url:go.GoString, _contentType:go.GoString, _body:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return go._internal.net.http.Http_post.post(_url, _contentType, _body);
    /**
        * PostForm issues a POST to the specified URL, with data's keys and
        * values URL-encoded as the request body.
        * 
        * The Content-Type header is set to application/x-www-form-urlencoded.
        * To set other headers, use NewRequest and DefaultClient.Do.
        * 
        * When err is nil, resp always contains a non-nil resp.Body.
        * Caller should close resp.Body when done reading from it.
        * 
        * PostForm is a wrapper around DefaultClient.PostForm.
        * 
        * See the Client.Do method documentation for details on how redirects
        * are handled.
        * 
        * To make a request with a specified context.Context, use NewRequestWithContext
        * and DefaultClient.Do.
        * @see https://pkg.go.dev/net/http/#PostForm
    **/
    static public inline function postForm(_url:go.GoString, _data:go._internal.net.url.Url_values.Values):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return go._internal.net.http.Http_postform.postForm(_url, _data);
    /**
        * Head issues a HEAD to the specified URL. If the response is one of
        * the following redirect codes, Head follows the redirect, up to a
        * maximum of 10 redirects:
        * 
        * 	301 (Moved Permanently)
        * 	302 (Found)
        * 	303 (See Other)
        * 	307 (Temporary Redirect)
        * 	308 (Permanent Redirect)
        * 
        * Head is a wrapper around DefaultClient.Head.
        * 
        * To make a request with a specified context.Context, use NewRequestWithContext
        * and DefaultClient.Do.
        * @see https://pkg.go.dev/net/http/#Head
    **/
    static public inline function head(_url:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return go._internal.net.http.Http_head.head(_url);
    /**
        * SetCookie adds a Set-Cookie header to the provided ResponseWriter's headers.
        * The provided cookie must have a valid Name. Invalid cookies may be
        * silently dropped.
        * @see https://pkg.go.dev/net/http/#SetCookie
    **/
    static public inline function setCookie(_w:ResponseWriter, _cookie:go.Ref<go._internal.net.http.Http_cookie.Cookie>):Void go._internal.net.http.Http_setcookie.setCookie(_w, _cookie);
    /**
        * NewFileTransport returns a new RoundTripper, serving the provided
        * FileSystem. The returned RoundTripper ignores the URL host in its
        * incoming requests, as well as most other properties of the
        * request.
        * 
        * The typical use case for NewFileTransport is to register the "file"
        * protocol with a Transport, as in:
        * 
        * 	t := &http.Transport{}
        * 	t.RegisterProtocol("file", http.NewFileTransport(http.Dir("/")))
        * 	c := &http.Client{Transport: t}
        * 	res, err := c.Get("file:///etc/passwd")
        * 	...
        * @see https://pkg.go.dev/net/http/#NewFileTransport
    **/
    static public inline function newFileTransport(_fs:FileSystem):go._internal.net.http.Http_roundtripper.RoundTripper return go._internal.net.http.Http_newfiletransport.newFileTransport(_fs);
    /**
        * ServeContent replies to the request using the content in the
        * provided ReadSeeker. The main benefit of ServeContent over io.Copy
        * is that it handles Range requests properly, sets the MIME type, and
        * handles If-Match, If-Unmodified-Since, If-None-Match, If-Modified-Since,
        * and If-Range requests.
        * 
        * If the response's Content-Type header is not set, ServeContent
        * first tries to deduce the type from name's file extension and,
        * if that fails, falls back to reading the first block of the content
        * and passing it to DetectContentType.
        * The name is otherwise unused; in particular it can be empty and is
        * never sent in the response.
        * 
        * If modtime is not the zero time or Unix epoch, ServeContent
        * includes it in a Last-Modified header in the response. If the
        * request includes an If-Modified-Since header, ServeContent uses
        * modtime to decide whether the content needs to be sent at all.
        * 
        * The content's Seek method must work: ServeContent uses
        * a seek to the end of the content to determine its size.
        * 
        * If the caller has set w's ETag header formatted per RFC 7232, section 2.3,
        * ServeContent uses it to handle requests using If-Match, If-None-Match, or If-Range.
        * 
        * Note that *os.File implements the io.ReadSeeker interface.
        * @see https://pkg.go.dev/net/http/#ServeContent
    **/
    static public inline function serveContent(_w:ResponseWriter, _req:go.Ref<go._internal.net.http.Http_request.Request>, _name:go.GoString, _modtime:go._internal.time.Time_time.Time, _content:go._internal.io.Io_readseeker.ReadSeeker):Void go._internal.net.http.Http_servecontent.serveContent(_w, _req, _name, _modtime, _content);
    /**
        * ServeFile replies to the request with the contents of the named
        * file or directory.
        * 
        * If the provided file or directory name is a relative path, it is
        * interpreted relative to the current directory and may ascend to
        * parent directories. If the provided name is constructed from user
        * input, it should be sanitized before calling ServeFile.
        * 
        * As a precaution, ServeFile will reject requests where r.URL.Path
        * contains a ".." path element; this protects against callers who
        * might unsafely use filepath.Join on r.URL.Path without sanitizing
        * it and then use that filepath.Join result as the name argument.
        * 
        * As another special case, ServeFile redirects any request where r.URL.Path
        * ends in "/index.html" to the same path, without the final
        * "index.html". To avoid such redirects either modify the path or
        * use ServeContent.
        * 
        * Outside of those two special cases, ServeFile does not use
        * r.URL.Path for selecting the file or directory to serve; only the
        * file or directory provided in the name argument is used.
        * @see https://pkg.go.dev/net/http/#ServeFile
    **/
    static public inline function serveFile(_w:ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _name:go.GoString):Void go._internal.net.http.Http_servefile.serveFile(_w, _r, _name);
    /**
        * FS converts fsys to a FileSystem implementation,
        * for use with FileServer and NewFileTransport.
        * The files provided by fsys must implement io.Seeker.
        * @see https://pkg.go.dev/net/http/#FS
    **/
    static public inline function fS(_fsys:go._internal.io.fs.Fs_fs.FS):go._internal.net.http.Http_filesystem.FileSystem return go._internal.net.http.Http_fs.fS(_fsys);
    /**
        * FileServer returns a handler that serves HTTP requests
        * with the contents of the file system rooted at root.
        * 
        * As a special case, the returned file server redirects any request
        * ending in "/index.html" to the same path, without the final
        * "index.html".
        * 
        * To use the operating system's file system implementation,
        * use http.Dir:
        * 
        * 	http.Handle("/", http.FileServer(http.Dir("/tmp")))
        * 
        * To use an fs.FS implementation, use http.FS to convert it:
        * 
        * 	http.Handle("/", http.FileServer(http.FS(fsys)))
        * @see https://pkg.go.dev/net/http/#FileServer
    **/
    static public inline function fileServer(_root:FileSystem):go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_fileserver.fileServer(_root);
    /**
        * ParseTime parses a time header (such as the Date: header),
        * trying each of the three formats allowed by HTTP/1.1:
        * TimeFormat, time.RFC850, and time.ANSIC.
        * @see https://pkg.go.dev/net/http/#ParseTime
    **/
    static public inline function parseTime(_text:go.GoString):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } return go._internal.net.http.Http_parsetime.parseTime(_text);
    /**
        * CanonicalHeaderKey returns the canonical format of the
        * header key s. The canonicalization converts the first
        * letter and any letter following a hyphen to upper case;
        * the rest are converted to lowercase. For example, the
        * canonical key for "accept-encoding" is "Accept-Encoding".
        * If s contains a space or invalid header field bytes, it is
        * returned without modifications.
        * @see https://pkg.go.dev/net/http/#CanonicalHeaderKey
    **/
    static public inline function canonicalHeaderKey(_s:go.GoString):go.GoString return go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_s);
    /**
        * ParseHTTPVersion parses an HTTP version string according to RFC 7230, section 2.6.
        * "HTTP/1.0" returns (1, 0, true). Note that strings without
        * a minor version, such as "HTTP/2", are not valid.
        * @see https://pkg.go.dev/net/http/#ParseHTTPVersion
    **/
    static public inline function parseHTTPVersion(_vers:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } return go._internal.net.http.Http_parsehttpversion.parseHTTPVersion(_vers);
    /**
        * NewRequest wraps NewRequestWithContext using context.Background.
        * @see https://pkg.go.dev/net/http/#NewRequest
    **/
    static public inline function newRequest(_method:go.GoString, _url:go.GoString, _body:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } return go._internal.net.http.Http_newrequest.newRequest(_method, _url, _body);
    /**
        * NewRequestWithContext returns a new Request given a method, URL, and
        * optional body.
        * 
        * If the provided body is also an io.Closer, the returned
        * Request.Body is set to body and will be closed by the Client
        * methods Do, Post, and PostForm, and Transport.RoundTrip.
        * 
        * NewRequestWithContext returns a Request suitable for use with
        * Client.Do or Transport.RoundTrip. To create a request for use with
        * testing a Server Handler, either use the NewRequest function in the
        * net/http/httptest package, use ReadRequest, or manually update the
        * Request fields. For an outgoing client request, the context
        * controls the entire lifetime of a request and its response:
        * obtaining a connection, sending the request, and reading the
        * response headers and body. See the Request type's documentation for
        * the difference between inbound and outbound request fields.
        * 
        * If body is of type *bytes.Buffer, *bytes.Reader, or
        * *strings.Reader, the returned request's ContentLength is set to its
        * exact value (instead of -1), GetBody is populated (so 307 and 308
        * redirects can replay the body), and Body is set to NoBody if the
        * ContentLength is 0.
        * @see https://pkg.go.dev/net/http/#NewRequestWithContext
    **/
    static public inline function newRequestWithContext(_ctx:go._internal.context.Context_context.Context, _method:go.GoString, _url:go.GoString, _body:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } return go._internal.net.http.Http_newrequestwithcontext.newRequestWithContext(_ctx, _method, _url, _body);
    /**
        * ReadRequest reads and parses an incoming request from b.
        * 
        * ReadRequest is a low-level function and should only be used for
        * specialized applications; most code should use the Server to read
        * requests and handle them via the Handler interface. ReadRequest
        * only supports HTTP/1.x requests. For HTTP/2, use golang.org/x/net/http2.
        * @see https://pkg.go.dev/net/http/#ReadRequest
    **/
    static public inline function readRequest(_b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } return go._internal.net.http.Http_readrequest.readRequest(_b);
    /**
        * MaxBytesReader is similar to io.LimitReader but is intended for
        * limiting the size of incoming request bodies. In contrast to
        * io.LimitReader, MaxBytesReader's result is a ReadCloser, returns a
        * non-nil error of type *MaxBytesError for a Read beyond the limit,
        * and closes the underlying reader when its Close method is called.
        * 
        * MaxBytesReader prevents clients from accidentally or maliciously
        * sending a large request and wasting server resources. If possible,
        * it tells the ResponseWriter to close the connection after the limit
        * has been reached.
        * @see https://pkg.go.dev/net/http/#MaxBytesReader
    **/
    static public inline function maxBytesReader(_w:ResponseWriter, _r:go._internal.io.Io_readcloser.ReadCloser, _n:go.GoInt64):go._internal.io.Io_readcloser.ReadCloser return go._internal.net.http.Http_maxbytesreader.maxBytesReader(_w, _r, _n);
    /**
        * ReadResponse reads and returns an HTTP response from r.
        * The req parameter optionally specifies the Request that corresponds
        * to this Response. If nil, a GET request is assumed.
        * Clients must call resp.Body.Close when finished reading resp.Body.
        * After that call, clients can inspect resp.Trailer to find key/value
        * pairs included in the response trailer.
        * @see https://pkg.go.dev/net/http/#ReadResponse
    **/
    static public inline function readResponse(_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return go._internal.net.http.Http_readresponse.readResponse(_r, _req);
    /**
        * NewResponseController creates a ResponseController for a request.
        * 
        * The ResponseWriter should be the original value passed to the Handler.ServeHTTP method,
        * or have an Unwrap method returning the original ResponseWriter.
        * 
        * If the ResponseWriter implements any of the following methods, the ResponseController
        * will call them as appropriate:
        * 
        * 	Flush()
        * 	FlushError() error // alternative Flush returning an error
        * 	Hijack() (net.Conn, *bufio.ReadWriter, error)
        * 	SetReadDeadline(deadline time.Time) error
        * 	SetWriteDeadline(deadline time.Time) error
        * 	EnableFullDuplex() error
        * 
        * If the ResponseWriter does not support a method, ResponseController returns
        * an error matching ErrNotSupported.
        * @see https://pkg.go.dev/net/http/#NewResponseController
    **/
    static public inline function newResponseController(_rw:ResponseWriter):go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController> return go._internal.net.http.Http_newresponsecontroller.newResponseController(_rw);
    /**
        * Error replies to the request with the specified error message and HTTP code.
        * It does not otherwise end the request; the caller should ensure no further
        * writes are done to w.
        * The error message should be plain text.
        * @see https://pkg.go.dev/net/http/#Error
    **/
    static public inline function error(_w:ResponseWriter, _error:go.GoString, _code:go.GoInt):Void go._internal.net.http.Http_error.error(_w, _error, _code);
    /**
        * NotFound replies to the request with an HTTP 404 not found error.
        * @see https://pkg.go.dev/net/http/#NotFound
    **/
    static public inline function notFound(_w:ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>):Void go._internal.net.http.Http_notfound.notFound(_w, _r);
    /**
        * NotFoundHandler returns a simple request handler
        * that replies to each request with a “404 page not found” reply.
        * @see https://pkg.go.dev/net/http/#NotFoundHandler
    **/
    static public inline function notFoundHandler():go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_notfoundhandler.notFoundHandler();
    /**
        * StripPrefix returns a handler that serves HTTP requests by removing the
        * given prefix from the request URL's Path (and RawPath if set) and invoking
        * the handler h. StripPrefix handles a request for a path that doesn't begin
        * with prefix by replying with an HTTP 404 not found error. The prefix must
        * match exactly: if the prefix in the request contains escaped characters
        * the reply is also an HTTP 404 not found error.
        * @see https://pkg.go.dev/net/http/#StripPrefix
    **/
    static public inline function stripPrefix(_prefix:go.GoString, _h:Handler):go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_stripprefix.stripPrefix(_prefix, _h);
    /**
        * Redirect replies to the request with a redirect to url,
        * which may be a path relative to the request path.
        * 
        * The provided code should be in the 3xx range and is usually
        * StatusMovedPermanently, StatusFound or StatusSeeOther.
        * 
        * If the Content-Type header has not been set, Redirect sets it
        * to "text/html; charset=utf-8" and writes a small HTML body.
        * Setting the Content-Type header to any value, including nil,
        * disables that behavior.
        * @see https://pkg.go.dev/net/http/#Redirect
    **/
    static public inline function redirect(_w:ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _url:go.GoString, _code:go.GoInt):Void go._internal.net.http.Http_redirect.redirect(_w, _r, _url, _code);
    /**
        * RedirectHandler returns a request handler that redirects
        * each request it receives to the given url using the given
        * status code.
        * 
        * The provided code should be in the 3xx range and is usually
        * StatusMovedPermanently, StatusFound or StatusSeeOther.
        * @see https://pkg.go.dev/net/http/#RedirectHandler
    **/
    static public inline function redirectHandler(_url:go.GoString, _code:go.GoInt):go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_redirecthandler.redirectHandler(_url, _code);
    /**
        * NewServeMux allocates and returns a new ServeMux.
        * @see https://pkg.go.dev/net/http/#NewServeMux
    **/
    static public inline function newServeMux():go.Ref<go._internal.net.http.Http_servemux.ServeMux> return go._internal.net.http.Http_newservemux.newServeMux();
    /**
        * Handle registers the handler for the given pattern
        * in the DefaultServeMux.
        * The documentation for ServeMux explains how patterns are matched.
        * @see https://pkg.go.dev/net/http/#Handle
    **/
    static public inline function handle(_pattern:go.GoString, _handler:Handler):Void go._internal.net.http.Http_handle.handle(_pattern, _handler);
    /**
        * HandleFunc registers the handler function for the given pattern
        * in the DefaultServeMux.
        * The documentation for ServeMux explains how patterns are matched.
        * @see https://pkg.go.dev/net/http/#HandleFunc
    **/
    static public inline function handleFunc(_pattern:go.GoString, _handler:(ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void):Void go._internal.net.http.Http_handlefunc.handleFunc(_pattern, _handler);
    /**
        * Serve accepts incoming HTTP connections on the listener l,
        * creating a new service goroutine for each. The service goroutines
        * read requests and then call handler to reply to them.
        * 
        * The handler is typically nil, in which case the DefaultServeMux is used.
        * 
        * HTTP/2 support is only enabled if the Listener returns *tls.Conn
        * connections and they were configured with "h2" in the TLS
        * Config.NextProtos.
        * 
        * Serve always returns a non-nil error.
        * @see https://pkg.go.dev/net/http/#Serve
    **/
    static public inline function serve(_l:go._internal.net.Net_listener.Listener, _handler:Handler):go.Error return go._internal.net.http.Http_serve.serve(_l, _handler);
    /**
        * ServeTLS accepts incoming HTTPS connections on the listener l,
        * creating a new service goroutine for each. The service goroutines
        * read requests and then call handler to reply to them.
        * 
        * The handler is typically nil, in which case the DefaultServeMux is used.
        * 
        * Additionally, files containing a certificate and matching private key
        * for the server must be provided. If the certificate is signed by a
        * certificate authority, the certFile should be the concatenation
        * of the server's certificate, any intermediates, and the CA's certificate.
        * 
        * ServeTLS always returns a non-nil error.
        * @see https://pkg.go.dev/net/http/#ServeTLS
    **/
    static public inline function serveTLS(_l:go._internal.net.Net_listener.Listener, _handler:Handler, _certFile:go.GoString, _keyFile:go.GoString):go.Error return go._internal.net.http.Http_servetls.serveTLS(_l, _handler, _certFile, _keyFile);
    /**
        * AllowQuerySemicolons returns a handler that serves requests by converting any
        * unescaped semicolons in the URL query to ampersands, and invoking the handler h.
        * 
        * This restores the pre-Go 1.17 behavior of splitting query parameters on both
        * semicolons and ampersands. (See golang.org/issue/25192). Note that this
        * behavior doesn't match that of many proxies, and the mismatch can lead to
        * security issues.
        * 
        * AllowQuerySemicolons should be invoked before Request.ParseForm is called.
        * @see https://pkg.go.dev/net/http/#AllowQuerySemicolons
    **/
    static public inline function allowQuerySemicolons(_h:Handler):go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_allowquerysemicolons.allowQuerySemicolons(_h);
    /**
        * ListenAndServe listens on the TCP network address addr and then calls
        * Serve with handler to handle requests on incoming connections.
        * Accepted connections are configured to enable TCP keep-alives.
        * 
        * The handler is typically nil, in which case the DefaultServeMux is used.
        * 
        * ListenAndServe always returns a non-nil error.
        * @see https://pkg.go.dev/net/http/#ListenAndServe
    **/
    static public inline function listenAndServe(_addr:go.GoString, _handler:Handler):go.Error return go._internal.net.http.Http_listenandserve.listenAndServe(_addr, _handler);
    /**
        * ListenAndServeTLS acts identically to ListenAndServe, except that it
        * expects HTTPS connections. Additionally, files containing a certificate and
        * matching private key for the server must be provided. If the certificate
        * is signed by a certificate authority, the certFile should be the concatenation
        * of the server's certificate, any intermediates, and the CA's certificate.
        * @see https://pkg.go.dev/net/http/#ListenAndServeTLS
    **/
    static public inline function listenAndServeTLS(_addr:go.GoString, _certFile:go.GoString, _keyFile:go.GoString, _handler:Handler):go.Error return go._internal.net.http.Http_listenandservetls.listenAndServeTLS(_addr, _certFile, _keyFile, _handler);
    /**
        * TimeoutHandler returns a Handler that runs h with the given time limit.
        * 
        * The new Handler calls h.ServeHTTP to handle each request, but if a
        * call runs for longer than its time limit, the handler responds with
        * a 503 Service Unavailable error and the given message in its body.
        * (If msg is empty, a suitable default message will be sent.)
        * After such a timeout, writes by h to its ResponseWriter will return
        * ErrHandlerTimeout.
        * 
        * TimeoutHandler supports the Pusher interface but does not support
        * the Hijacker or Flusher interfaces.
        * @see https://pkg.go.dev/net/http/#TimeoutHandler
    **/
    static public inline function timeoutHandler(_h:Handler, _dt:go._internal.time.Time_duration.Duration, _msg:go.GoString):go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_timeouthandler.timeoutHandler(_h, _dt, _msg);
    /**
        * MaxBytesHandler returns a Handler that runs h with its ResponseWriter and Request.Body wrapped by a MaxBytesReader.
        * @see https://pkg.go.dev/net/http/#MaxBytesHandler
    **/
    static public inline function maxBytesHandler(_h:Handler, _n:go.GoInt64):go._internal.net.http.Http_handler.Handler return go._internal.net.http.Http_maxbyteshandler.maxBytesHandler(_h, _n);
    /**
        * DetectContentType implements the algorithm described
        * at https://mimesniff.spec.whatwg.org/ to determine the
        * Content-Type of the given data. It considers at most the
        * first 512 bytes of data. DetectContentType always returns
        * a valid MIME type: if it cannot determine a more specific one, it
        * returns "application/octet-stream".
        * @see https://pkg.go.dev/net/http/#DetectContentType
    **/
    static public inline function detectContentType(_data:go.Slice<go.GoUInt8>):go.GoString return go._internal.net.http.Http_detectcontenttype.detectContentType(_data);
    /**
        * StatusText returns a text for the HTTP status code. It returns the empty
        * string if the code is unknown.
        * @see https://pkg.go.dev/net/http/#StatusText
    **/
    static public inline function statusText(_code:go.GoInt):go.GoString return go._internal.net.http.Http_statustext.statusText(_code);
    /**
        * ProxyFromEnvironment returns the URL of the proxy to use for a
        * given request, as indicated by the environment variables
        * HTTP_PROXY, HTTPS_PROXY and NO_PROXY (or the lowercase versions
        * thereof). Requests use the proxy from the environment variable
        * matching their scheme, unless excluded by NO_PROXY.
        * 
        * The environment values may be either a complete URL or a
        * "host[:port]", in which case the "http" scheme is assumed.
        * The schemes "http", "https", and "socks5" are supported.
        * An error is returned if the value is a different form.
        * 
        * A nil URL and nil error are returned if no proxy is defined in the
        * environment, or a proxy should not be used for the given request,
        * as defined by NO_PROXY.
        * 
        * As a special case, if req.URL.Host is "localhost" (with or without
        * a port number), then a nil URL and nil error will be returned.
        * @see https://pkg.go.dev/net/http/#ProxyFromEnvironment
    **/
    static public inline function proxyFromEnvironment(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } return go._internal.net.http.Http_proxyfromenvironment.proxyFromEnvironment(_req);
    /**
        * ProxyURL returns a proxy function (for use in a Transport)
        * that always returns the same URL.
        * @see https://pkg.go.dev/net/http/#ProxyURL
    **/
    static public inline function proxyURL(_fixedURL:go.Ref<go._internal.net.url.Url_url.URL>):go.Ref<go._internal.net.http.Http_request.Request> -> { var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } return go._internal.net.http.Http_proxyurl.proxyURL(_fixedURL);
}
