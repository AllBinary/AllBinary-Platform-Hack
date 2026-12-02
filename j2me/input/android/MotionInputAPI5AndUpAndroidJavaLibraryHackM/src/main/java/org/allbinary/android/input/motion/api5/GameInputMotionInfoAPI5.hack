// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion\api5;

class GameInputMotionInfoAPI5 extends \org\allbinary\android\input\motion\GameInputMotionInfo {
    public static bool $jci_GameInputMotionInfoAPI5 = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameInputMotionInfoAPI5) {
            return;
        }
        self::$jci_GameInputMotionInfoAPI5 = true;
        self::$instance = (new \org\allbinary\android\input\motion\api5\GameInputMotionInfoAPI5())->jinit_GameInputMotionInfoAPI5_0();
    }

    public function initFields_GameInputMotionInfoAPI5(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GameInputMotionInfoAPI5_0(): this {
        $this->jinit_GameInputMotionInfo_2(\java\lang\Integer::$MAX_VALUE, 10);
        $this->initFields_GameInputMotionInfoAPI5();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMotionInfoAPI5(): void {
    \org\allbinary\android\input\motion\api5\GameInputMotionInfoAPI5::jclinit();
}

