// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request;

class AbeHttpRequestInfo extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $abeHttpRequestInfoData = null;
    public dynamic $commonSeps = null;
    public dynamic $httpUserAgent = null;
    public dynamic $remoteAddress = null;
    public dynamic $remoteHost = null;
    public dynamic $remoteHostByAddr = null;
    public dynamic $remotePort = null;
    public dynamic $requestedFilePath = null;
    public static bool $jci_AbeHttpRequestInfo = false;

    public static function jclinit(): void {
        if (self::$jci_AbeHttpRequestInfo) {
            return;
        }
        self::$jci_AbeHttpRequestInfo = true;
    }

    public function initFields_AbeHttpRequestInfo(): this {
        $this->NAME = 'AbeHttpRequestInfo';
        $this->abeHttpRequestInfoData = \org\allbinary\logic\communication\http\request\AbeHttpRequestInfoData::getInstance_0();
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        return $this;
    }
    public function jinit_AbeHttpRequestInfo_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_AbeHttpRequestInfo();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->httpUserAgent = $stringUtil->getNonNull_1($hashMap->get_1($this->abeHttpRequestInfoData->HTTP_USER_AGENT));
        $this->remoteAddress = $stringUtil->getNonNull_1($hashMap->get_1($this->abeHttpRequestInfoData->REMOTE_ADDRESS));
        $this->remoteHost = $stringUtil->getNonNull_1($hashMap->get_1($this->abeHttpRequestInfoData->REMOTE_HOST));
        $this->remoteHostByAddr = $stringUtil->getNonNull_1($hashMap->get_1($this->abeHttpRequestInfoData->REMOTE_HOST_BY_ADDRESS));
        $this->remotePort = $stringUtil->getNonNull_1($hashMap->get_1($this->abeHttpRequestInfoData->REMOTE_PORT));
        $this->requestedFilePath = $stringUtil->getNonNull_1($hashMap->get_1($this->abeHttpRequestInfoData->REQUEST_FILE_PATH));
        return $this;
    }
    public function jinit_AbeHttpRequestInfo_1_HttpServletRequest(dynamic $httpServletRequest): this {
        $this->jinit_Object_0();
        $this->initFields_AbeHttpRequestInfo();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->httpUserAgent = $stringUtil->EMPTY_STRING;
        $enumuration = $httpServletRequest->getHeaderNames_0();
        while ($enumuration->hasMoreElements_0()) {
            $key = $enumuration->nextElement_0();
            $value = $httpServletRequest->getHeader_1($key);
            if ((\JS::indexOf_1($key, 'user') >= 0)) {
                $this->httpUserAgent = ((('key: ' . \JR::s($key)) . ' value: ') . \JR::s($value));
            }
        }
        $this->remoteHostByAddr = $stringUtil->EMPTY_STRING;
        $this->remoteAddress = $httpServletRequest->getRemoteAddr_0();
        $this->remoteHost = $httpServletRequest->getRemoteHost_0();
        $this->requestedFilePath = $httpServletRequest->getServletPath_0();
        $this->remotePort = \java\lang\Integer::toString_1($httpServletRequest->getRemotePort_0());
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2($this->abeHttpRequestInfoData->HTTP_USER_AGENT, $this->httpUserAgent);
        $hashMap->put_2($this->abeHttpRequestInfoData->REMOTE_ADDRESS, $this->remoteAddress);
        $hashMap->put_2($this->abeHttpRequestInfoData->REMOTE_HOST, $this->remoteHost);
        $hashMap->put_2($this->abeHttpRequestInfoData->REMOTE_HOST_BY_ADDRESS, $this->remoteHostByAddr);
        $hashMap->put_2($this->abeHttpRequestInfoData->REMOTE_PORT, $this->remotePort);
        $hashMap->put_2($this->abeHttpRequestInfoData->REQUEST_FILE_PATH, $this->requestedFilePath);
        return $hashMap;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $vector->add_1($this->httpUserAgent);
        $vector->add_1($this->remoteAddress);
        $vector->add_1($this->remoteHost);
        $vector->add_1($this->remoteHostByAddr);
        $vector->add_1($this->remotePort);
        $vector->add_1($this->requestedFilePath);
        return $vector;
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->NAME)->append_1($this->commonSeps->COLON_SEP)->append_1($this->abeHttpRequestInfoData->HTTP_USER_AGENT)->append_1($this->commonSeps->COLON_SEP)->append_1($this->httpUserAgent)->append_1($this->commonSeps->SPACE)->append_1($this->abeHttpRequestInfoData->REMOTE_ADDRESS)->append_1($this->commonSeps->COLON_SEP)->append_1($this->remoteAddress)->append_1($this->commonSeps->SPACE)->append_1($this->abeHttpRequestInfoData->REMOTE_HOST)->append_1($this->commonSeps->COLON_SEP)->append_1($this->remoteHost)->append_1($this->commonSeps->SPACE)->append_1($this->abeHttpRequestInfoData->REMOTE_HOST_BY_ADDRESS)->append_1($this->commonSeps->COLON_SEP)->append_1($this->remoteHostByAddr)->append_1($this->commonSeps->SPACE)->append_1($this->abeHttpRequestInfoData->REMOTE_PORT)->append_1($this->commonSeps->COLON_SEP)->append_1($this->remotePort)->append_1($this->commonSeps->SPACE)->append_1($this->abeHttpRequestInfoData->REQUEST_FILE_PATH)->append_1($this->commonSeps->COLON_SEP)->append_1($this->requestedFilePath)->toString_0();
    }
    public function jinit_AbeHttpRequestInfo_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_AbeHttpRequestInfo_1_HashMap($a1);
        }
        if ((\JR::isA($a1, 'HttpServletRequest') || $a1 === null)) {
            return $this->jinit_AbeHttpRequestInfo_1_HttpServletRequest($a1);
        }
        return $this->jinit_AbeHttpRequestInfo_1_HashMap($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeHttpRequestInfo(): void {
    \org\allbinary\logic\communication\http\request\AbeHttpRequestInfo::jclinit();
}

