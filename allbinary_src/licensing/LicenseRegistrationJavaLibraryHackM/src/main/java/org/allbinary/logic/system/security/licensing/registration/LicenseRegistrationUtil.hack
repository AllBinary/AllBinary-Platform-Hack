// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing\registration;

class LicenseRegistrationUtil extends \java\lang\Object_ {
    public static bool $jci_LicenseRegistrationUtil = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseRegistrationUtil) {
            return;
        }
        self::$jci_LicenseRegistrationUtil = true;
    }

    public function initFields_LicenseRegistrationUtil(): this {
        return $this;
    }
    public function jinit_LicenseRegistrationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseRegistrationUtil();
        return $this;
    }
    public static function process_2(dynamic $abeClientInformation, dynamic $registrationId): void {
        try {
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL) . 'License Registration'), 'LicenseRegistrationUtil', $commonStrings->PROCESS);
            $registrationConfiguration = \org\allbinary\logic\system\security\licensing\registration\RegistrationConfiguration::getInstance_0();
            $registrationConfiguration->setRegistrationCode_1($registrationId);
            $registrationConfiguration->write_0();
            $hashtable = $abeClientInformation->toHashtable_0();
            $hashtable->put_2(\org\allbinary\logic\system\security\licensing\registration\RegistrationConfiguration::getInstance_0()->NAME, $registrationId);
            $hashtable->put_2('message', \org\allbinary\canvas\SpecialMessageUtil::getInstance_0()->get_0());
            (new \org\allbinary\logic\system\security\licensing\registration\XmlRpcRemoteLicenseRegistrationClient())->jinit_XmlRpcRemoteLicenseRegistrationClient_1($abeClientInformation)->get_1($hashtable);
        } catch (\Throwable $jxN68334) {
            $jcN68334 = \JR::caught($jxN68334);
            if (($jcN68334 is \java\lang\Exception)) {
                $e = $jcN68334;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('License Registration Exception', 'LicenseRegistrationUtil', 'License Registration', $e);
            } else {
                throw $jxN68334;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseRegistrationUtil(): void {
    \org\allbinary\logic\system\security\licensing\registration\LicenseRegistrationUtil::jclinit();
}

