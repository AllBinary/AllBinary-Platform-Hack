// Generated Code Do Not Modify
namespace org\allbinary\game\state;

class GameState extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_GameState = false;

    public static function jclinit(): void {
        if (self::$jci_GameState) {
            return;
        }
        self::$jci_GameState = true;
    }

    public function initFields_GameState(): this {
        return $this;
    }
    public function jinit_GameState_2(dynamic $name, int $state): this {
        $this->jinit_Object_0();
        $this->initFields_GameState();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameState(): void {
    \org\allbinary\game\state\GameState::jclinit();
}

