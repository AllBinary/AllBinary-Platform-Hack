// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class AbeLicenseInterfaceFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public int $time = 0;
    public bool $check = false;
    public int $checkPeriod = 0;
    public dynamic $abeLicenseInterface = null;
    public static bool $jci_AbeLicenseInterfaceFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_AbeLicenseInterfaceFactory) {
            return;
        }
        self::$jci_AbeLicenseInterfaceFactory = true;
        self::$SINGLETON = (new \org\allbinary\logic\system\security\licensing\AbeLicenseInterfaceFactory())->jinit_AbeLicenseInterfaceFactory_0();
    }

    public function initFields_AbeLicenseInterfaceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->time = 0;
        $this->check = false;
        $this->checkPeriod = 36000000;
        $this->abeLicenseInterface = null;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_AbeLicenseInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbeLicenseInterfaceFactory();
        return $this;
    }
    public function getLicenseInstance_1(dynamic $abeClientInformation): dynamic {
        if ($this->isTimeToGetKey_0()) {
            return $this->get_1($abeClientInformation);
        } else {
            return $this->abeLicenseInterface;
        }
    }
    public function get_1(dynamic $abeClientInformation): dynamic {
        try {
            $this->logUtil->putF_3('Getting Keys', $this, $this->commonStrings->GET);
            $this->abeLicenseInterface = \org\allbinary\logic\system\security\licensing\AbeNoLicense::getInstance_0();
            $licenseClient = (new \org\allbinary\logic\system\security\licensing\client\AbeLicenseClient())->jinit_AbeLicenseClient_0();
            $this->abeLicenseInterface = $licenseClient->get_1($abeClientInformation);
            if (($this->abeLicenseInterface !== null)) {
                $this->logUtil->putF_3(('Default Key: ' . \JR::s($this->abeLicenseInterface->getKey_1(\org\allbinary\logic\system\security\licensing\AbeClientInformationData::getInstance_0()->KEY))), $this, $this->commonStrings->GET);
            }
            return $this->abeLicenseInterface;
        } catch (\Throwable $jxN69324) {
            $jcN69324 = \JR::caught($jxN69324);
            if (($jcN69324 is \java\io\IOException)) {
                $e = $jcN69324;
            $this->logUtil->put_4('Licensing IO Error', $this, $this->commonStrings->GET, $e);
            throw \JR::t((new \org\allbinary\logic\system\security\licensing\LicensingException())->jinit_LicensingException_1('License Server Connection Error'));
            } else if (($jcN69324 is \java\lang\Exception)) {
                $e = $jcN69324;
            $this->logUtil->put_4('Licensing Failure', $this, $this->commonStrings->GET, $e);
            throw \JR::t((new \org\allbinary\logic\system\security\licensing\LicensingException())->jinit_LicensingException_1(('Unknown License Failure: ' . \JR::s(\JR::getClass($this)->getName_0()))));
            } else {
                throw $jxN69324;
            }
        }
    }
    public function isTimeToGetKey_0(): bool {
        $calendar = \java\util\Calendar::getInstance_0();
        $currentTime = $calendar->getTimeInMillis_0();
        if (((((($this->abeLicenseInterface === null) || (\JR::same($this->abeLicenseInterface, \org\allbinary\logic\system\security\licensing\AbeNoLicense::getInstance_0()))) || (!$this->abeLicenseInterface->hasKey_0())) || $this->isCheck_0()) || (\JR::lsub($currentTime, $this->checkPeriod) > $this->time))) {
            $this->abeLicenseInterface = null;
            $this->time = $currentTime;
            return true;
        } else {
            return false;
        }
    }
    public function setCheck_1(bool $check): void {
        $this->check = $check;
    }
    public function isCheck_0(): bool {
        return $this->check;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeLicenseInterfaceFactory(): void {
    \org\allbinary\logic\system\security\licensing\AbeLicenseInterfaceFactory::jclinit();
}

