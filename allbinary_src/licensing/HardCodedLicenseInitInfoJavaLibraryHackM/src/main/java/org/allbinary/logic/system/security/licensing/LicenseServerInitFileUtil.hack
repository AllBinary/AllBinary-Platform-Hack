// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseServerInitFileUtil extends \java\lang\Object_ {
    public static bool $jci_LicenseServerInitFileUtil = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseServerInitFileUtil) {
            return;
        }
        self::$jci_LicenseServerInitFileUtil = true;
    }

    public function initFields_LicenseServerInitFileUtil(): this {
        return $this;
    }

    public function jinit_LicenseServerInitFileUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseServerInitFileUtil();
        return $this;
    }
    public function init_0(): void {
    }
    public function write_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseServerInitFileUtil(): void {
    \org\allbinary\logic\system\security\licensing\LicenseServerInitFileUtil::jclinit();
}

