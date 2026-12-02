// Generated Code Do Not Modify
namespace org\allbinary;

class TsUtil extends \java\lang\Object_ {
    public static bool $jci_TsUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TsUtil) {
            return;
        }
        self::$jci_TsUtil = true;
        self::$instance = (new \org\allbinary\TsUtil())->jinit_TsUtil_0();
    }

    public function initFields_TsUtil(): this {
        return $this;
    }

    public function jinit_TsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TsUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function longBitsToDouble_1(int $bits): num {
        return \java\lang\Double::longBitsToDouble_1($bits);
    }
    public function intBitsToFloat_1(int $bits): num {
        return \java\lang\Float_::intBitsToFloat_1($bits);
    }
    public function hashCode_1(dynamic $anyType): int {
        return \JV::hashCode_0($anyType);
    }
    public function waitFor_2(dynamic $any, int $timeoutMillis): void {
        $anyType = $any;
        $anyType->wait_1($timeoutMillis);
    }
    public function compareTo_2(dynamic $a, dynamic $b): int {
        return \JS::compareTo_1($a, $b);
    }
}

<<__DynamicallyCallable>>
function jclinit_TsUtil(): void {
    \org\allbinary\TsUtil::jclinit();
}

