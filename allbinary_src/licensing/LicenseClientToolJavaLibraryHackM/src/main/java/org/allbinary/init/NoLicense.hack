// Generated Code Do Not Modify
namespace org\allbinary\init;

class NoLicense extends \java\lang\Object_ {
    public static bool $jci_NoLicense = false;

    public static function jclinit(): void {
        if (self::$jci_NoLicense) {
            return;
        }
        self::$jci_NoLicense = true;
    }

    public function initFields_NoLicense(): this {
        return $this;
    }
    public function jinit_NoLicense_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoLicense();
        return $this;
    }
    public static function init_2(dynamic $classLoader, dynamic $pathString): void {
        \org\allbinary\globals\Globals::init_2($classLoader, $pathString);
    }
}

<<__DynamicallyCallable>>
function jclinit_NoLicense(): void {
    \org\allbinary\init\NoLicense::jclinit();
}

