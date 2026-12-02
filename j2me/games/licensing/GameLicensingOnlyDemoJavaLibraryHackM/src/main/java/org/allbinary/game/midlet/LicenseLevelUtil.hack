// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class LicenseLevelUtil extends \java\lang\Object_ {
    public static bool $jci_LicenseLevelUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseLevelUtil) {
            return;
        }
        self::$jci_LicenseLevelUtil = true;
        self::$instance = (new \org\allbinary\game\midlet\LicenseLevelUtil())->jinit_LicenseLevelUtil_0();
    }

    public function initFields_LicenseLevelUtil(): this {
        return $this;
    }

    public function jinit_LicenseLevelUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseLevelUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getMaxLevel_2(int $maxLevel, int $demoLevel): int {
        return $demoLevel;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseLevelUtil(): void {
    \org\allbinary\game\midlet\LicenseLevelUtil::jclinit();
}

