// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class MultiPlayerGameFeatureFactory extends \java\lang\Object_ {
    public static bool $jci_MultiPlayerGameFeatureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MultiPlayerGameFeatureFactory) {
            return;
        }
        self::$jci_MultiPlayerGameFeatureFactory = true;
        self::$instance = (new \org\allbinary\game\configuration\feature\MultiPlayerGameFeatureFactory())->jinit_MultiPlayerGameFeatureFactory_0();
    }

    public function initFields_MultiPlayerGameFeatureFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_MultiPlayerGameFeatureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MultiPlayerGameFeatureFactory();
        return $this;
    }
    public function addCommands_1(dynamic $anyType): void {
        $gameCommandsFactory = \org\allbinary\game\commands\GameCommandsFactory::getInstance_0();
        $canvas = $anyType;
        $canvas->addCommand_1($gameCommandsFactory->QUIT_COMMAND);
    }
}

<<__DynamicallyCallable>>
function jclinit_MultiPlayerGameFeatureFactory(): void {
    \org\allbinary\game\configuration\feature\MultiPlayerGameFeatureFactory::jclinit();
}

