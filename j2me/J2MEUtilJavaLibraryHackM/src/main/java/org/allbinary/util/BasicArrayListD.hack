// Generated Code Do Not Modify
namespace org\allbinary\util;

class BasicArrayListD extends \org\allbinary\util\BasicArrayListS {
    public static bool $jci_BasicArrayListD = false;

    public static function jclinit(): void {
        if (self::$jci_BasicArrayListD) {
            return;
        }
        self::$jci_BasicArrayListD = true;
    }

    public function initFields_BasicArrayListD(): this {
        return $this;
    }
    public function jinit_BasicArrayListD_0(): this {
        $this->jinit_BasicArrayListS_1(7);
        $this->initFields_BasicArrayListD();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicArrayListD(): void {
    \org\allbinary\util\BasicArrayListD::jclinit();
}

