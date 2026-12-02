// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class LicenseLoadingType extends \java\lang\Object_ {
    public static bool $jci_LicenseLoadingType = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseLoadingType) {
            return;
        }
        self::$jci_LicenseLoadingType = true;
    }

    public function initFields_LicenseLoadingType(): this {
        return $this;
    }
    public function jinit_LicenseLoadingType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseLoadingType();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseLoadingType(): void {
    \org\allbinary\game\midlet\LicenseLoadingType::jclinit();
}

