// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigTypeFactory extends \java\lang\Object_ {
    public dynamic $NO_DESCRIPTION = null;
    public dynamic $INIT_SERVER = null;
    public dynamic $LOBBY_SERVER = null;
    public dynamic $GAME_SERVER = null;
    public dynamic $GAME_SIMULATOR = null;
    public dynamic $CUSTOM_TYPES = null;
    public static bool $jci_LogConfigTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigTypeFactory) {
            return;
        }
        self::$jci_LogConfigTypeFactory = true;
        self::$instance = (new \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory())->jinit_LogConfigTypeFactory_0();
    }

    public function initFields_LogConfigTypeFactory(): this {
        $this->NO_DESCRIPTION = 'No Description';
        $this->INIT_SERVER = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Init Server', $this->NO_DESCRIPTION);
        $this->LOBBY_SERVER = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Lobby Server', $this->NO_DESCRIPTION);
        $this->GAME_SERVER = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Game Server', $this->NO_DESCRIPTION);
        $this->GAME_SIMULATOR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Game Simulator', $this->NO_DESCRIPTION);
        $this->CUSTOM_TYPES = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Custom Types', $this->NO_DESCRIPTION);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogConfigTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigTypeFactory();
        \org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING->add_1($this->INIT_SERVER);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigTypeFactory(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::jclinit();
}

