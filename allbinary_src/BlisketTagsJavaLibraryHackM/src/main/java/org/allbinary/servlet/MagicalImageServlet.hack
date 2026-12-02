// Generated Code Do Not Modify
namespace org\allbinary\servlet;

class MagicalImageServlet extends \javax\servlet\http\HttpServlet {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_MagicalImageServlet = false;

    public static function jclinit(): void {
        if (self::$jci_MagicalImageServlet) {
            return;
        }
        self::$jci_MagicalImageServlet = true;
    }

    public function initFields_MagicalImageServlet(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_MagicalImageServlet_0(): this {
        $this->jinit_HttpServlet_0();
        $this->initFields_MagicalImageServlet();
        return $this;
    }
    public function processRequest_2(dynamic $request, dynamic $response): void {
        $inputStream = \JR::nul();
        try {
            \org\allbinary\servlet\BlisketServletUtil::getInstance_0()->init_1($request);
            $requestURI = $request->getRequestURI_0();
            $file = \org\allbinary\logic\io\file\AbFile::createAbFile_1((\JR::s(\org\allbinary\globals\URLGLOBALS::getWebappPath_0()) . \JR::s($requestURI)));
            $inputStream = \org\allbinary\logic\io\CloudStreamUtil::getInstance_0()->getFileAnyWhere_1($file);
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_1(8000);
            $byteArray = \org\allbinary\logic\io\StreamUtil::getInstance_0()->getByteArray_3($inputStream, $outputStream, \JR::newArray(16384, 0));
            $response->setContentType_1('image/jpeg;charset=utf-8');
            $response->getOutputStream_0()->write_1($byteArray);
        } catch (\Throwable $jxN71282) {
            $jcN71282 = \JR::caught($jxN71282);
            if (($jcN71282 is \java\lang\Exception)) {
                $e = $jcN71282;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'processRequest()', $e);
            }
            } else {
                throw $jxN71282;
            }
        } finally {
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($response->getOutputStream_0());
            if ((!\org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($inputStream))) {
                $response->sendError_1(\javax\servlet\http\HttpServletResponse::$SC_NOT_FOUND);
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
        return 'Serves Up Image From Local or Cloud';
    }
}

<<__DynamicallyCallable>>
function jclinit_MagicalImageServlet(): void {
    \org\allbinary\servlet\MagicalImageServlet::jclinit();
}

