// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class GameKeyEventUtil extends \java\lang\Object_ {
    public static bool $jci_GameKeyEventUtil = false;

    public static function jclinit(): void {
        if (self::$jci_GameKeyEventUtil) {
            return;
        }
        self::$jci_GameKeyEventUtil = true;
    }

    public function initFields_GameKeyEventUtil(): this {
        return $this;
    }
    public function jinit_GameKeyEventUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameKeyEventUtil();
        return $this;
    }
    public static function getKey_1(dynamic $anyType): int {
        $gameKeyEvent = $anyType;
        return $gameKeyEvent->getKey_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameKeyEventUtil(): void {
    \org\allbinary\game\input\event\GameKeyEventUtil::jclinit();
}

