// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class AbResponseHandler extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_AbResponseHandler = false;

    public static function jclinit(): void {
        if (self::$jci_AbResponseHandler) {
            return;
        }
        self::$jci_AbResponseHandler = true;
    }

    public function initFields_AbResponseHandler(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AbResponseHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbResponseHandler();
        return $this;
    }
    public static function sendJspTagRedirect_2(dynamic $pageContext, dynamic $e): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $logUtil->put_4('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', $e);
            }
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendRedirect_2($pageContext, \org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->ERRORPAGE);
        } catch (\Throwable $jxN68175) {
            $jcN68175 = \JR::caught($jxN68175);
            if (($jcN68175 is \java\lang\Exception)) {
                $e2 = $jcN68175;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                $logUtil->put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', $e);
            }
            throw \JR::t((new \javax\servlet\jsp\JspTagException())->jinit_JspTagException_0());
            } else {
                throw $jxN68175;
            }
        }
    }
    public static function sendServletRedirect_2(dynamic $pageContext, dynamic $e): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $logUtil->put_4('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', $e);
            }
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendRedirect_2($pageContext, \org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->ERRORPAGE);
        } catch (\Throwable $jxN68640) {
            $jcN68640 = \JR::caught($jxN68640);
            if (($jcN68640 is \java\lang\Exception)) {
                $e2 = $jcN68640;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                $logUtil->put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', $e);
            }
            throw \JR::t((new \javax\servlet\ServletException())->jinit_ServletException_0());
            } else {
                throw $jxN68640;
            }
        }
    }
    public static function sendJspTagLicensingRedirect_2(dynamic $pageContext, dynamic $e): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $logUtil->put_4('Licensing Exception', 'AbResponseHandler', 'sendJspTagLicensingRedirect()', $e);
            }
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendRedirect_2($pageContext, \org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->LICENSEERRORPAGE);
        } catch (\Throwable $jxN69105) {
            $jcN69105 = \JR::caught($jxN69105);
            if (($jcN69105 is \java\lang\Exception)) {
                $e2 = $jcN69105;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                $logUtil->put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspTagLicensingRedirect', $e);
            }
            throw \JR::t((new \javax\servlet\jsp\JspTagException())->jinit_JspTagException_0());
            } else {
                throw $jxN69105;
            }
        }
    }
    public static function sendServletLicensingRedirect_2(dynamic $pageContext, dynamic $e): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $logUtil->put_4('Licensing Exception', 'AbResponseHandler', 'sendServletLicensingRedirect()', $e);
            }
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendRedirect_2($pageContext, \org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->LICENSEERRORPAGE);
        } catch (\Throwable $jxN69570) {
            $jcN69570 = \JR::caught($jxN69570);
            if (($jcN69570 is \java\lang\Exception)) {
                $e2 = $jcN69570;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                $logUtil->put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendServletLicensingRedirect', $e);
            }
            throw \JR::t((new \javax\servlet\ServletException())->jinit_ServletException_0());
            } else {
                throw $jxN69570;
            }
        }
    }
    public static function sendRedirect_2(dynamic $pageContext, dynamic $page): void {
        $request = $pageContext->getRequest_0();
        $response = $pageContext->getResponse_0();
        $requestDispatcher = $request->getRequestDispatcher_1($page);
        if ($response->isCommitted_0()) {
            $response->sendRedirect_1($page);
        } else {
            try {
                $requestDispatcher->forward_2($request, $response);
            } catch (\Throwable $jxN70194) {
                $jcN70194 = \JR::caught($jxN70194);
                if (($jcN70194 is \java\lang\Exception)) {
                    $e = $jcN70194;
                $pageContext->getOut_0()->print_1(('Error: ' . \JR::s($page)));
                } else {
                    throw $jxN70194;
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbResponseHandler(): void {
    \org\allbinary\logic\communication\http\request\AbResponseHandler::jclinit();
}

