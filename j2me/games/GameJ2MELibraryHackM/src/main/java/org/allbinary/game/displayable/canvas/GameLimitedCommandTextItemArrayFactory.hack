// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameLimitedCommandTextItemArrayFactory extends \java\lang\Object_ {
    public dynamic $commandTextItemArrayFactory = null;
    public static bool $jci_GameLimitedCommandTextItemArrayFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameLimitedCommandTextItemArrayFactory) {
            return;
        }
        self::$jci_GameLimitedCommandTextItemArrayFactory = true;
        self::$instance = (new \org\allbinary\game\displayable\canvas\GameLimitedCommandTextItemArrayFactory())->jinit_GameLimitedCommandTextItemArrayFactory_0();
    }

    public function initFields_GameLimitedCommandTextItemArrayFactory(): this {
        $this->commandTextItemArrayFactory = (new \org\allbinary\graphics\form\item\CommandTextItemArrayFactory())->jinit_CommandTextItemArrayFactory_1((new \org\allbinary\graphics\form\item\LimitCommandsVisitor())->jinit_LimitCommandsVisitor_0());
        return $this;
    }

    public function jinit_GameLimitedCommandTextItemArrayFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameLimitedCommandTextItemArrayFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getCommandTextItemArrayFactory_0(): dynamic {
        return $this->commandTextItemArrayFactory;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameLimitedCommandTextItemArrayFactory(): void {
    \org\allbinary\game\displayable\canvas\GameLimitedCommandTextItemArrayFactory::jclinit();
}

