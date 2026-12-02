// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class LurchRotationAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_LurchRotationAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LurchRotationAIFactory) {
            return;
        }
        self::$jci_LurchRotationAIFactory = true;
    }

    public function initFields_LurchRotationAIFactory(): this {
        return $this;
    }

    public function jinit_LurchRotationAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LurchRotationAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\LurchRotationAI())->jinit_LurchRotationAI_2($ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_LurchRotationAIFactory(): void {
    \org\allbinary\game\ag\ai\LurchRotationAIFactory::jclinit();
}

