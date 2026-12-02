// Generated Code Do Not Modify
namespace servlet\request;

class RequestHandler extends \servlet\request\HttpServlet {
    public dynamic $logUtil = null;
    public static bool $jci_RequestHandler = false;

    public static function jclinit(): void {
        if (self::$jci_RequestHandler) {
            return;
        }
        self::$jci_RequestHandler = true;
    }

    public function initFields_RequestHandler(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_RequestHandler_0(): this {
        $this->jinit_HttpServlet_0();
        $this->initFields_RequestHandler();
        return $this;
    }
    public function init_1(dynamic $config): void {
        parent::init_1($config);
    }
    public function destroy_0(): void {
    }
    public function processRequest_2(dynamic $request, dynamic $response): void {
        try {
            $response->setContentType_1('text/html');
            $out = $response->getWriter_0();
            $workflowInterface = \org\allbinary\logic\control\workflow\RequestWorkFlowFactory::getInstance_4($request, $response, $this->getServletConfig_0(), $this->getServletContext_0());
            if (($workflowInterface !== null)) {
                $out->print_1($workflowInterface->process_0());
            }
            $out->flush_0();
            $out->close_0();
        } catch (\Throwable $jxN68424) {
            $jcN68424 = \JR::caught($jxN68424);
            if (($jcN68424 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN68424;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SERVLETERROR)) {
                $this->logUtil->put_4('Servlet LicensingException', $this, 'processRequest()', $e);
            }
            $response->sendRedirect_1($this->abcs->globals->URLGLOBALS->LICENSEERRORPAGE);
            } else if (($jcN68424 is \java\lang\Exception)) {
                $e = $jcN68424;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SERVLETERROR)) {
                $this->logUtil->put_4('Servlet Exception', $this, 'processRequest()', $e);
            }
            $response->sendRedirect_1($this->abcs->globals->URLGLOBALS->ERRORPAGE);
            } else {
                throw $jxN68424;
            }
        }
    }
    public function doGet_2(dynamic $request, dynamic $response): void {
        $this->processRequest_2($request, $response);
    }
    public function doPost_2(dynamic $request, dynamic $response): void {
        $this->processRequest_2($request, $response);
    }
    public function getServletInfo_0(): dynamic {
        return 'WorkFlow Request Handler';
    }
}

<<__DynamicallyCallable>>
function jclinit_RequestHandler(): void {
    \servlet\request\RequestHandler::jclinit();
}

