// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseTypeFactory extends \java\lang\Object_ {
    public dynamic $UNKNOWN = null;
    public dynamic $DEMO = null;
    public dynamic $NORMAL = null;
    public static bool $jci_LicenseTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseTypeFactory) {
            return;
        }
        self::$jci_LicenseTypeFactory = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\LicenseTypeFactory())->jinit_LicenseTypeFactory_0();
    }

    public function initFields_LicenseTypeFactory(): this {
        $this->UNKNOWN = (new \org\allbinary\logic\system\security\licensing\LicenseType())->jinit_LicenseType_1(\org\allbinary\string\CommonStrings::getInstance_0()->UNKNOWN);
        $this->DEMO = (new \org\allbinary\logic\system\security\licensing\LicenseType())->jinit_LicenseType_1('Demo');
        $this->NORMAL = (new \org\allbinary\logic\system\security\licensing\LicenseType())->jinit_LicenseType_1('Normal');
        return $this;
    }

    public function jinit_LicenseTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInstance_1(dynamic $name): dynamic {
        if ((\JS::compareTo_1($this->DEMO->getName_0(), $name) == 0)) {
            return $this->DEMO;
        } else if ((\JS::compareTo_1($this->NORMAL->getName_0(), $name) == 0)) {
            return $this->NORMAL;
        }
        return $this->UNKNOWN;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseTypeFactory(): void {
    \org\allbinary\logic\system\security\licensing\LicenseTypeFactory::jclinit();
}

