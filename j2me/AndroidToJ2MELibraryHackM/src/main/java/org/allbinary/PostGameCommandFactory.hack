// Generated Code Do Not Modify
namespace org\allbinary;

class PostGameCommandFactory extends \java\lang\Object_ {
    public static bool $jci_PostGameCommandFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PostGameCommandFactory) {
            return;
        }
        self::$jci_PostGameCommandFactory = true;
        self::$instance = (new \org\allbinary\PostGameCommandFactory())->jinit_PostGameCommandFactory_0();
    }

    public function initFields_PostGameCommandFactory(): this {
        return $this;
    }

    public function jinit_PostGameCommandFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PostGameCommandFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function addCommands_1(dynamic $canvas): void {
        $operatingSystemInterface = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
        $gameCommandsFactory = \org\allbinary\game\commands\GameCommandsFactory::getInstance_0();
        if ((!$operatingSystemInterface->isOverScan_0())) {
            $canvas->addCommand_1($gameCommandsFactory->TOGGLE_KEYBOARD);
        }
        \org\allbinary\game\configuration\feature\MultiPlayerGameFeatureFactory::getInstance_0()->addCommands_1($canvas);
    }
}

<<__DynamicallyCallable>>
function jclinit_PostGameCommandFactory(): void {
    \org\allbinary\PostGameCommandFactory::jclinit();
}

