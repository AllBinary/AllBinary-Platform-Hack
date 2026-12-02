// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\xmlrpc;

class XmlRpcAbeClient extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $remoteMethod = null;
    public dynamic $clientInfo = null;
    public dynamic $client = null;
    public int $server = 0;
    public int $start = 0;
    public int $maxServers = 0;
    public bool $isDone = false;
    public dynamic $START_SERVER = null;
    public dynamic $TRYING = null;
    public dynamic $SEP = null;
    public dynamic $CLIENT_INFO = null;
    public dynamic $RESULT = null;
    public dynamic $INVALID = null;
    public dynamic $EXCEPTION_IN_CLIENT = null;
    public dynamic $SERVER_REPORTED_ERROR = null;
    public dynamic $UNKNOWN_ERROR = null;
    public dynamic $TRYING_OTHER_SERVERS = null;
    public dynamic $HOST_NOT_RESOLVED_MSG = null;
    public dynamic $HOST_NOT_RESOLVED = null;
    public dynamic $myRandomFactory = null;
    public static bool $jci_XmlRpcAbeClient = false;
    public static bool $isOnline = true;

    public static function jclinit(): void {
        if (self::$jci_XmlRpcAbeClient) {
            return;
        }
        self::$jci_XmlRpcAbeClient = true;
    }

    public function initFields_XmlRpcAbeClient(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->client = \org\apache\xmlrpc\NullXmlRpcHandler::$NULL_XML_RPC_HANDLER;
        $this->START_SERVER = 'Start With Server #';
        $this->TRYING = 'Trying Server #';
        $this->SEP = \org\allbinary\string\CommonLabels::getInstance_0()->COLON_SEP;
        $this->CLIENT_INFO = "Client Info: \n";
        $this->RESULT = (\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->RESULT_) . \JR::s(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE));
        $this->INVALID = 'License data is Invalid Trying Other Servers';
        $this->EXCEPTION_IN_CLIENT = 'Exception in client';
        $this->SERVER_REPORTED_ERROR = 'Server reported error';
        $this->UNKNOWN_ERROR = 'Unknown License Retrieval Failure';
        $this->TRYING_OTHER_SERVERS = 'IOException Trying Other Servers';
        $this->HOST_NOT_RESOLVED_MSG = 'Not Trying Again Since Host Unresolved';
        $this->HOST_NOT_RESOLVED = 'Host is unresolved';
        $this->myRandomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        return $this;
    }
    public function jinit_XmlRpcAbeClient_2(dynamic $clientInfo, dynamic $remoteMethod): this {
        $this->jinit_Object_0();
        $this->initFields_XmlRpcAbeClient();
        $this->remoteMethod = $remoteMethod;
        $this->clientInfo = $clientInfo;
        if (($clientInfo->getNumberOfLicenseServers_0() > 1)) {
            $this->maxServers = \JR::i32($clientInfo->getNumberOfLicenseServers_0() - 2);
            $this->start = \JR::i32($this->myRandomFactory->getAbsoluteNextInt_1($this->maxServers) + 1);
        } else if (($clientInfo->getNumberOfLicenseServers_0() == 1)) {
            $this->maxServers = 0;
            $this->start = 0;
        }
        $this->isDone = false;
        $this->server = $this->start;
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->START_SERVER);
        $stringBuffer->appendint_1($this->getServer_0());
        $stringBuffer->append_1($this->SEP);
        $stringBuffer->append_1($clientInfo->getLicenseServer_1($this->getServer_0()));
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->CONSTRUCTOR);
        return $this;
    }
    public function get_1(dynamic $anyType): dynamic {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, $this);
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
    public function tryAnother_1(dynamic $anyType): dynamic {
        if (($this->getServer_0() < $this->getMaxServers_0())) {
            $this->setServer_1(\JR::i32($this->getServer_0() + 1));
        } else {
            $this->setServer_1(0);
        }
        if ((($this->getServer_0() != $this->getStart_0()) && (!$this->isIsDone_0()))) {
            return $this->get_1($anyType);
        } else {
            $this->setIsDone_1(true);
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Tried All Servers But Still Failed'));
    }
    public function getClientInfo_0(): dynamic {
        return $this->clientInfo;
    }
    public function getClient_0(): dynamic {
        return $this->client;
    }
    public function setClient_1(dynamic $client): void {
        $this->client = $client;
    }
    public function getServer_0(): int {
        return $this->server;
    }
    public function setServer_1(int $server): void {
        $this->server = $server;
    }
    public function getStart_0(): int {
        return $this->start;
    }
    public function setStart_1(int $start): void {
        $this->start = $start;
    }
    public function getMaxServers_0(): int {
        return $this->maxServers;
    }
    public function setMaxServers_1(int $maxServers): void {
        $this->maxServers = $maxServers;
    }
    public function isIsDone_0(): bool {
        return $this->isDone;
    }
    public function setIsDone_1(bool $isDone): void {
        $this->isDone = $isDone;
    }
    public function getRemoteMethod_0(): dynamic {
        return $this->remoteMethod;
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlRpcAbeClient(): void {
    \org\allbinary\logic\communication\xmlrpc\XmlRpcAbeClient::jclinit();
}

