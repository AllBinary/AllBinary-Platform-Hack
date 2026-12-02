// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_LicenseType = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseType) {
            return;
        }
        self::$jci_LicenseType = true;
    }

    public function initFields_LicenseType(): this {
        return $this;
    }
    public function jinit_LicenseType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseType();
        $this->setName_1($name);
        return $this;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseType(): void {
    \org\allbinary\logic\system\security\licensing\LicenseType::jclinit();
}

