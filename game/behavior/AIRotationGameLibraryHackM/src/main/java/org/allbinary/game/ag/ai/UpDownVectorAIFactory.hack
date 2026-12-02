// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class UpDownVectorAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_UpDownVectorAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_UpDownVectorAIFactory) {
            return;
        }
        self::$jci_UpDownVectorAIFactory = true;
    }

    public function initFields_UpDownVectorAIFactory(): this {
        return $this;
    }

    public function jinit_UpDownVectorAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UpDownVectorAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\UpDownVectorAI())->jinit_UpDownVectorAI_2($ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_UpDownVectorAIFactory(): void {
    \org\allbinary\game\ag\ai\UpDownVectorAIFactory::jclinit();
}

