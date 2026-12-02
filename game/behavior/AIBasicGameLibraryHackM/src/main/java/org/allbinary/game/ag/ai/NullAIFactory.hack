// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class NullAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_NullAIFactory = false;
    public static dynamic $NULL_AI = null;

    public static function jclinit(): void {
        if (self::$jci_NullAIFactory) {
            return;
        }
        self::$jci_NullAIFactory = true;
        self::$NULL_AI = (new \org\allbinary\game\ag\ai\NullAI())->jinit_NullAI_0();
    }

    public function initFields_NullAIFactory(): this {
        return $this;
    }

    public function jinit_NullAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return self::$NULL_AI;
    }
    public static function getInstance_0(): dynamic {
        return self::$NULL_AI;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullAIFactory(): void {
    \org\allbinary\game\ag\ai\NullAIFactory::jclinit();
}

