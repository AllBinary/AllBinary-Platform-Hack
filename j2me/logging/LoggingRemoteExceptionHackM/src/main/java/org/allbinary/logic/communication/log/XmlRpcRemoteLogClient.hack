// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class XmlRpcRemoteLogClient extends \org\allbinary\logic\communication\xmlrpc\XmlRpcAbeClient {
    public dynamic $noCrypt = null;
    public static bool $jci_XmlRpcRemoteLogClient = false;

    public static function jclinit(): void {
        if (self::$jci_XmlRpcRemoteLogClient) {
            return;
        }
        self::$jci_XmlRpcRemoteLogClient = true;
    }

    public function initFields_XmlRpcRemoteLogClient(): this {
        $this->noCrypt = (new \org\allbinary\logic\system\security\crypt\jcehelper\NoCrypt())->jinit_NoCrypt_0();
        return $this;
    }
    public function jinit_XmlRpcRemoteLogClient_1(dynamic $clientInfo): this {
        $this->jinit_XmlRpcAbeClient_2($clientInfo, 'SSLLogServ.logUtil');
        $this->initFields_XmlRpcRemoteLogClient();
        return $this;
    }
    public function get_1(dynamic $anyType): dynamic {
        try {
            $param = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $serverUrl = $this->getClientInfo_0()->getLicenseServer_1($this->getServer_0());
            $index = \JS::lastIndexOf_1($serverUrl, '/');
            $serverUrl = (\JR::s(\JS::substring_2($serverUrl, 0, \JR::i32($index + 1))) . 'logservssl.php');
            $xmlRpcClient = (new \org\apache\xmlrpc\XmlRpcClient())->jinit_XmlRpcClient_1($serverUrl);
            $this->setClient_1($xmlRpcClient);
            $xmlRpcClient->setBasicAuthentication_2(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $hashtable = $anyType;
            $param->add_1($hashtable);
            $result = $xmlRpcClient->executeWithCrypt_3($this->getRemoteMethod_0(), $param, $this->noCrypt);
            \java\lang\System::$out->println_1(((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->RESULT_) . \JR::s(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE)) . \JR::s(\JV::toString_0($result))));
            return $result;
        } catch (\Throwable $jxN70153) {
            $jcN70153 = \JR::caught($jxN70153);
            if (($jcN70153 is \java\io\IOException)) {
                $e = $jcN70153;
            \java\lang\System::$out->println_1('IOException Trying Other Servers');
            if ((!\JS::startsWith_1($e->getMessage_0(), $this->HOST_NOT_RESOLVED))) {
                return $this->tryAnother_1($anyType);
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->HOST_NOT_RESOLVED_MSG));
            }
            } else if (($jcN70153 is \org\apache\xmlrpc\XmlRpcException)) {
                $e = $jcN70153;
            return $this->tryAnother_1($anyType);
            } else if (($jcN70153 is \java\lang\Exception)) {
                $e = $jcN70153;
            return $this->tryAnother_1($anyType);
            } else {
                throw $jxN70153;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlRpcRemoteLogClient(): void {
    \org\allbinary\logic\communication\log\XmlRpcRemoteLogClient::jclinit();
}

