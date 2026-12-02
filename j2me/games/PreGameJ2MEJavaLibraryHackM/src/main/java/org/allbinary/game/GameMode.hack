// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameMode extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_GameMode = false;
    public static dynamic $NONE = null;
    public static dynamic $SERVER = null;
    public static dynamic $CLIENT = null;

    public static function jclinit(): void {
        if (self::$jci_GameMode) {
            return;
        }
        self::$jci_GameMode = true;
        self::$NONE = (new \org\allbinary\game\GameMode())->jinit_GameMode_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING);
        self::$SERVER = (new \org\allbinary\game\GameMode())->jinit_GameMode_1('Server');
        self::$CLIENT = (new \org\allbinary\game\GameMode())->jinit_GameMode_1('Client');
    }

    public function initFields_GameMode(): this {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_GameMode_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_GameMode();
        $this->setName_1($name);
        return $this;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function toString_0(): dynamic {
        return $this->getName_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameMode(): void {
    \org\allbinary\game\GameMode::jclinit();
}

