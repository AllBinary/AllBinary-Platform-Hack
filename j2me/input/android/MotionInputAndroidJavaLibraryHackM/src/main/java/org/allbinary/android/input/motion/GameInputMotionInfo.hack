// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class GameInputMotionInfo extends \java\lang\Object_ {
    public int $MAX_API = 0;
    public int $MAX_POINTERS = 0;
    public static bool $jci_GameInputMotionInfo = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputMotionInfo) {
            return;
        }
        self::$jci_GameInputMotionInfo = true;
    }

    public function initFields_GameInputMotionInfo(): this {
        return $this;
    }
    public function jinit_GameInputMotionInfo_2(int $maxApi, int $maxPointers): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputMotionInfo();
        $this->MAX_API = $maxApi;
        $this->MAX_POINTERS = $maxPointers;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMotionInfo(): void {
    \org\allbinary\android\input\motion\GameInputMotionInfo::jclinit();
}

