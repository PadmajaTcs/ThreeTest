%dw 2.0
output application/json

var    codeBadRequest = 400
var  reasonBadRequest = "Bad Request"
var messageBadRequest = "The request couldn’t be understood, usually because the JSON body contains an error."

var    codeUnauthorized = 401
var  reasonUnauthorized = "Unauthorized"
var messageUnauthorized = "Client ID and Client Secret may be invalid or expired."

var    codeNotFound = 404
var  reasonNotFound = "Not Found"
var messageNotFound = "The requested resource couldn’t be found. Check the URI for errors."

var    codeMethodNotAllowed = 405
var  reasonMethodNotAllowed = "Method Not Allowed"
var messageMethodNotAllowed = "The method specified in the Request-Line isn’t allowed for the resource specified in the URI."

var    codeMethodNotAcceptable = 406
var  reasonMethodNotAcceptable = "Not Acceptable"
var messageMethodNotAcceptable = "One of the request or parameters is unacceptable."

var    codeTimeout = 408
var  reasonTimeout = "Timeout"
var messageTimeout = "You request to the server has been timed-out."

var    codeUnsupportedMediaType = 415
var  reasonUnsupportedMediaType = "Unsupported Media Type"
var messageUnsupportedMediaType = "The entity in the request is in a format that’s not supported by the specified method."

var    codeTooManyRequests = 429
var  reasonTooManyRequests = "Too Many Requests"
var messageTooManyRequests = "You have made too many requests to the server."

var    codeNotImplemented = 501
var  reasonNotImplemented = "Not Implemented"
var messageNotImplemented = "The method has not been implemented."

var    codeServiceUnavailable = 503
var  reasonServiceUnavailable = "Service Unavailable"
var messageServiceUnavailable = "The server is unavailable to handle the request."

---
{
	"HTTP:CLIENT_SECURITY": {
		"errorCode": codeUnauthorized,
		"reason": reasonUnauthorized,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unauthorizedError default "" else messageUnauthorized
	},
	"HTTP:FORBIDDEN": {
		"errorCode": codeUnauthorized,
		"reason": reasonUnauthorized,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unauthorizedError default "" else messageUnauthorized
	},
	"HTTP:SECURITY": {
		"errorCode": codeUnauthorized,
		"reason": reasonUnauthorized,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unauthorizedError default "" else messageUnauthorized
	},
	"MULE:SECURITY": {
		"errorCode": codeUnauthorized,
		"reason": reasonUnauthorized,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unauthorizedError default "" else messageUnauthorized
	},
	"HTTP:UNAUTHORIZED": {
		"errorCode": codeUnauthorized,
		"reason": reasonUnauthorized,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unauthorizedError default "" else messageUnauthorized
	},
	"APIKIT:BAD_REQUEST": {
		"errorCode": codeBadRequest,
		"reason": reasonBadRequest,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.badRequestError default "" else messageBadRequest
	},
	"HTTP:BAD_REQUEST": {
		"errorCode": codeBadRequest,
		"reason": reasonBadRequest,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.badRequestError default "" else messageBadRequest
	},
	"HTTP:PARSING": {
		"errorCode": codeBadRequest,
		"reason": reasonBadRequest,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.badRequestError default "" else messageBadRequest
	},
	"HTTP:NOT_FOUND": {
		"errorCode": codeNotFound,
		"reason": reasonNotFound,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.notFoundError default "" else messageNotFound
	},
	"APIKIT:NOT_FOUND": {
		"errorCode": codeNotFound,
		"reason": reasonNotFound,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.notFoundError default "" else messageNotFound
	},
	"APIKIT:METHOD_NOT_ALLOWED": {
		"errorCode": codeMethodNotAllowed,
		"reason": reasonMethodNotAllowed,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.methodNotAllowedError default "" else messageMethodNotAllowed
	},
	"HTTP:METHOD_NOT_ALLOWED": {
		"errorCode": codeMethodNotAllowed,
		"reason": reasonMethodNotAllowed,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.methodNotAllowedError default "" else messageMethodNotAllowed
	},
	"APIKIT:NOT_ACCEPTABLE": {
		"errorCode": codeMethodNotAcceptable,
		"reason": reasonMethodNotAcceptable,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.notAcceptableError default "" else messageMethodNotAcceptable
	},
	"HTTP:NOT_ACCEPTABLE": {
		"errorCode": codeMethodNotAcceptable,
		"reason": reasonMethodNotAcceptable,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.notAcceptableError default "" else messageMethodNotAcceptable
	},
	"APIKIT:UNSUPPORTED_MEDIA_TYPE": {
		"errorCode": codeUnsupportedMediaType,
		"reason": reasonUnsupportedMediaType,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unsupportedMediaTypeError default "" else messageUnsupportedMediaType
	},
	"HTTP:UNSUPPORTED_MEDIA_TYPE": {
		"errorCode": codeUnsupportedMediaType,
		"reason": reasonUnsupportedMediaType,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.unsupportedMediaTypeError default "" else messageUnsupportedMediaType
	},
	"HTTP:CONNECTIVITY": {
		"errorCode": codeServiceUnavailable,
		"reason": reasonServiceUnavailable,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.connectivityError default "" else messageServiceUnavailable
	},
	"HTTP:RETRY_EXHAUSTED": {
		"errorCode": codeServiceUnavailable,
		"reason": reasonServiceUnavailable,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.connectivityError default "" else messageServiceUnavailable
	},
	"HTTP:SERVICE_UNAVAILABLE": {
		"errorCode": codeServiceUnavailable,
		"reason": reasonServiceUnavailable,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.connectivityError default "" else messageServiceUnavailable
	},
	"APIKIT:NOT_IMPLEMENTED": {
		"errorCode": codeNotImplemented,
		"reason": reasonNotImplemented,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.notImplementedError default "" else messageNotImplemented
	},
	"HTTP:NOT_IMPLEMENTED": {
		"errorCode": codeNotImplemented,
		"reason": reasonNotImplemented,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.notImplementedError default "" else messageNotImplemented
	},
	"HTTP:TIMEOUT": {
		"errorCode": codeTimeout,
		"reason": reasonTimeout,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.timeoutError default "" else messageTimeout
	},
	"HTTP:TOO_MANY_REQUESTS": {
		"errorCode": codeTooManyRequests,
		"reason": reasonTooManyRequests,
		"defaultError": if ( vars.useUiCustomErrorDescription ) vars.tooManyRequestsError default "" else messageTooManyRequests
	}
}

