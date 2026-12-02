// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseStrings extends \java\lang\Object_ {
    public dynamic $LOCKED = null;
    public static bool $jci_LicenseStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseStrings) {
            return;
        }
        self::$jci_LicenseStrings = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\LicenseStrings())->jinit_LicenseStrings_0();
    }

    public function initFields_LicenseStrings(): this {
        $this->LOCKED = 'Demo Locked Feature';
        return $this;
    }

    public function jinit_LicenseStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseStrings(): void {
    \org\allbinary\logic\system\security\licensing\LicenseStrings::jclinit();
}

