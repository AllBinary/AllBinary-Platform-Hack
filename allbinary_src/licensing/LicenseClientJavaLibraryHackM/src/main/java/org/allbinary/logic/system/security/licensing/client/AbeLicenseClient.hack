// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing\client;

class AbeLicenseClient extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public int $MINSERVERS = 0;
    public static bool $jci_AbeLicenseClient = false;

    public static function jclinit(): void {
        if (self::$jci_AbeLicenseClient) {
            return;
        }
        self::$jci_AbeLicenseClient = true;
    }

    public function initFields_AbeLicenseClient(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->MINSERVERS = 3;
        return $this;
    }
    public function jinit_AbeLicenseClient_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbeLicenseClient();
        return $this;
    }
    public function get_1(dynamic $abeClientInformation): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->GET);
            $xmlRpcAbeLicenseClient = (new \org\allbinary\logic\system\security\licensing\client\XmlRpcAbeLicenseRetrievalClient())->jinit_XmlRpcAbeLicenseRetrievalClient_1($abeClientInformation);
            $abeLicenseInterface = $xmlRpcAbeLicenseClient->get_1(null);
            $licenseId = $abeLicenseInterface->getLicenseId_0();
            $servers = $abeLicenseInterface->getServers_0();
            $isNewLicenseId = false;
            $isBetterServerList = false;
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if (($stringValidationUtil->isEmpty_1($abeClientInformation->getLicenseId_0()) && (!$abeClientInformation->isSameId_1($licenseId)))) {
                $isNewLicenseId = true;
            }
            if ((($servers->size_0() >= $this->MINSERVERS) && $abeClientInformation->isLargerOrDifferentServerList_1($servers))) {
                $isBetterServerList = true;
            }
            if (($isBetterServerList || $isNewLicenseId)) {
                $initInfo = \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->read_0();
                $initInfo->setLicenseId_1($licenseId);
                $initInfo->setServerList_1($servers);
                \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->write_1($initInfo);
                $abeClientInformation->init_0();
            }
            $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->GET);
            return $abeLicenseInterface;
        } catch (\Throwable $jxN69355) {
            $jcN69355 = \JR::caught($jxN69355);
            if (($jcN69355 is \java\lang\Exception)) {
                $e = $jcN69355;
            throw \JR::t($e);
            } else {
                throw $jxN69355;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeLicenseClient(): void {
    \org\allbinary\logic\system\security\licensing\client\AbeLicenseClient::jclinit();
}

