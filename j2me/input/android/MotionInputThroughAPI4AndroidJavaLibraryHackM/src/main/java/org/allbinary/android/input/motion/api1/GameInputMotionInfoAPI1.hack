// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion\api1;

class GameInputMotionInfoAPI1 extends \org\allbinary\android\input\motion\GameInputMotionInfo {
    public static bool $jci_GameInputMotionInfoAPI1 = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameInputMotionInfoAPI1) {
            return;
        }
        self::$jci_GameInputMotionInfoAPI1 = true;
        self::$instance = (new \org\allbinary\android\input\motion\api1\GameInputMotionInfoAPI1())->jinit_GameInputMotionInfoAPI1_0();
    }

    public function initFields_GameInputMotionInfoAPI1(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GameInputMotionInfoAPI1_0(): this {
        $this->jinit_GameInputMotionInfo_2(4, 1);
        $this->initFields_GameInputMotionInfoAPI1();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMotionInfoAPI1(): void {
    \org\allbinary\android\input\motion\api1\GameInputMotionInfoAPI1::jclinit();
}

