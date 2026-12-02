// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseInterfaceSingleton extends \java\lang\Object_ {
    public static bool $jci_LicenseInterfaceSingleton = false;
    public static dynamic $licenseInterface = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseInterfaceSingleton) {
            return;
        }
        self::$jci_LicenseInterfaceSingleton = true;
        self::$licenseInterface = \org\allbinary\logic\system\security\licensing\AbeNoLicense::getInstance_0();
    }

    public function initFields_LicenseInterfaceSingleton(): this {
        return $this;
    }

    public function jinit_LicenseInterfaceSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseInterfaceSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$licenseInterface;
    }
    public static function init_1(dynamic $licenseInterface): void {
        if (($licenseInterface !== null)) {
            self::$licenseInterface = $licenseInterface;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseInterfaceSingleton(): void {
    \org\allbinary\logic\system\security\licensing\LicenseInterfaceSingleton::jclinit();
}

