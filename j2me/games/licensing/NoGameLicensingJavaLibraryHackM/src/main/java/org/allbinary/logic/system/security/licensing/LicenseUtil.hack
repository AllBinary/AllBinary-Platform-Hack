// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseUtil extends \java\lang\Object_ {
    public static bool $jci_LicenseUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseUtil) {
            return;
        }
        self::$jci_LicenseUtil = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\LicenseUtil())->jinit_LicenseUtil_0();
    }

    public function initFields_LicenseUtil(): this {
        return $this;
    }

    public function jinit_LicenseUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
    }
    public function isRunning_0(): bool {
        return false;
    }
    public function setRunning_1(bool $running): void {
    }
    public function shouldWait_1(dynamic $commandListener): bool {
        return $this->isRunning_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseUtil(): void {
    \org\allbinary\logic\system\security\licensing\LicenseUtil::jclinit();
}

