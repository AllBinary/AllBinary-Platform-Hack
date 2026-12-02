// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class AbeClientInformation extends \org\allbinary\logic\system\security\licensing\ClientInformation {
    public dynamic $logUtil = null;
    public static bool $jci_AbeClientInformation = false;

    public static function jclinit(): void {
        if (self::$jci_AbeClientInformation) {
            return;
        }
        self::$jci_AbeClientInformation = true;
    }

    public function initFields_AbeClientInformation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AbeClientInformation_4(dynamic $name, dynamic $version, dynamic $specialName, dynamic $shortName): this {
        $this->jinit_ClientInformation_4($name, $version, $specialName, $shortName);
        $this->initFields_AbeClientInformation();
        return $this;
    }
    public function init_0(): void {
        try {
            $this->setOperatingSystemInterface_1(\org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0());
            $licenseInitInfo = \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->read_0();
            $this->setLicenseId_1($licenseInitInfo->getLicenseId_0());
            $this->setLicenseServers_1($licenseInitInfo->getServerList_0());
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if ($stringValidationUtil->isEmpty_1($this->getLicenseId_0())) {
                $NONE = 'No License Id';
                $this->setLicenseId_1($NONE);
            }
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Special Name: ')->append_1($this->getSpecialName_0())->toString_0(), $this, $commonStrings->CONSTRUCTOR);
        } catch (\Throwable $jxN69039) {
            $jcN69039 = \JR::caught($jxN69039);
            if (($jcN69039 is \java\lang\Exception)) {
                $e = $jcN69039;
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN69039;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeClientInformation(): void {
    \org\allbinary\logic\system\security\licensing\AbeClientInformation::jclinit();
}

