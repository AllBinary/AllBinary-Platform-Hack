// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class MobileClientInformation extends \org\allbinary\logic\system\security\licensing\AbeClientInformation {
    public static bool $jci_MobileClientInformation = false;
    public static dynamic $DESC = 'Mobile';
    public static dynamic $ANDROID_DESC = null;

    public static function jclinit(): void {
        if (self::$jci_MobileClientInformation) {
            return;
        }
        self::$jci_MobileClientInformation = true;
        self::$ANDROID_DESC = ('Android' . \JR::s(self::$DESC));
    }

    public function initFields_MobileClientInformation(): this {
        return $this;
    }
    public function jinit_MobileClientInformation_4(dynamic $name, dynamic $version, dynamic $specialName, dynamic $shortName): this {
        $this->jinit_AbeClientInformation_4($name, $version, (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($specialName)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1(\org\allbinary\logic\system\security\licensing\PartnerIdentifierFileUtil::getInstance_0()->get_0())->toString_0(), $shortName);
        $this->initFields_MobileClientInformation();
        $string = $this->getSpecialName_0();
        $number = \JS::substring_1($string, \JR::i32(\JS::length_0($string) - 1));
        if ((\java\lang\Integer::getInteger_1($number) === null)) {
            $this->setHardSale_1(false);
        }
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        if ($this->isHardSale_0()) {
            $this->logUtil->putF_3('Use Hard Coded Selling', $this, $commonStrings->CONSTRUCTOR);
        } else {
            $this->logUtil->putF_3('Don\'t Use Hard Coded Selling', $this, $commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function toHashtable_0(): dynamic {
        $hashtable = parent::toHashtable_0();
        $registrationConfiguration = \org\allbinary\logic\system\security\licensing\registration\RegistrationConfiguration::getInstance_0();
        $hashtable->put_2($registrationConfiguration->NAME, $registrationConfiguration->getRegistrationCode_0());
        return $hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_MobileClientInformation(): void {
    \org\allbinary\logic\system\security\licensing\MobileClientInformation::jclinit();
}

