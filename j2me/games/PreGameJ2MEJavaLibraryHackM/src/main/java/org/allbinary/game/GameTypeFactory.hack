// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameTypeFactory extends \java\lang\Object_ {
    public dynamic $NULL_GAME_TYPE_ARRAY = null;
    public dynamic $NONE = null;
    public dynamic $SINGLE_PLAYER = null;
    public dynamic $MULTI_PLAYER = null;
    public dynamic $BOT = null;
    public static bool $jci_GameTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameTypeFactory) {
            return;
        }
        self::$jci_GameTypeFactory = true;
        self::$instance = (new \org\allbinary\game\GameTypeFactory())->jinit_GameTypeFactory_0();
    }

    public function initFields_GameTypeFactory(): this {
        $this->NULL_GAME_TYPE_ARRAY = \JR::newArray(0, null);
        $this->NONE = (new \org\allbinary\game\GameType())->jinit_GameType_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING);
        $this->SINGLE_PLAYER = (new \org\allbinary\game\GameType())->jinit_GameType_1('Single Player');
        $this->MULTI_PLAYER = (new \org\allbinary\game\GameType())->jinit_GameType_1('Multi Player');
        $this->BOT = (new \org\allbinary\game\GameType())->jinit_GameType_1('Artificial Player');
        return $this;
    }

    public function jinit_GameTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameTypeFactory(): void {
    \org\allbinary\game\GameTypeFactory::jclinit();
}

