// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_GameType = false;

    public static function jclinit(): void {
        if (self::$jci_GameType) {
            return;
        }
        self::$jci_GameType = true;
    }

    public function initFields_GameType(): this {
        return $this;
    }
    public function jinit_GameType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_GameType();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameType(): void {
    \org\allbinary\game\GameType::jclinit();
}

