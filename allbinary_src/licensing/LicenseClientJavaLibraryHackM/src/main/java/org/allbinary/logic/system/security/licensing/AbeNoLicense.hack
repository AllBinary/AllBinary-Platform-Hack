// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class AbeNoLicense extends \java\lang\Object_ implements \org\allbinary\logic\system\security\licensing\AbeLicenseInterface {
    public dynamic $serverVector = null;
    public static bool $jci_AbeNoLicense = false;
    public static dynamic $abeNoLicense = null;

    public static function jclinit(): void {
        if (self::$jci_AbeNoLicense) {
            return;
        }
        self::$jci_AbeNoLicense = true;
        self::$abeNoLicense = (new \org\allbinary\logic\system\security\licensing\AbeNoLicense())->jinit_AbeNoLicense_0();
    }

    public function initFields_AbeNoLicense(): this {
        $this->serverVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_AbeNoLicense_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbeNoLicense();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$abeNoLicense;
    }
    public function hasKey_0(): bool {
        return false;
    }
    public function getKey_1(dynamic $keyName): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getLicenseId_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getSpecial_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getServers_0(): dynamic {
        return $this->serverVector;
    }
    public function isValid_0(): bool {
        return false;
    }
    public function getLicenseType_0(): dynamic {
        return \org\allbinary\logic\system\security\licensing\LicenseTypeFactory::getInstance_0()->UNKNOWN;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeNoLicense(): void {
    \org\allbinary\logic\system\security\licensing\AbeNoLicense::jclinit();
}

