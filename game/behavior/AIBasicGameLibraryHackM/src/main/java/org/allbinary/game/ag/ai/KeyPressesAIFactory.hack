// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class KeyPressesAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_KeyPressesAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_KeyPressesAIFactory) {
            return;
        }
        self::$jci_KeyPressesAIFactory = true;
    }

    public function initFields_KeyPressesAIFactory(): this {
        return $this;
    }

    public function jinit_KeyPressesAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KeyPressesAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $isSingleKeyProcessing = \org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0()->isSingleKeyProcessing_0();
        if ($isSingleKeyProcessing) {
            return (new \org\allbinary\game\ag\ai\KeyPressesAI())->jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput);
        } else {
            return (new \org\allbinary\game\ag\ai\MultiKeyPressesAI())->jinit_MultiKeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyPressesAIFactory(): void {
    \org\allbinary\game\ag\ai\KeyPressesAIFactory::jclinit();
}

