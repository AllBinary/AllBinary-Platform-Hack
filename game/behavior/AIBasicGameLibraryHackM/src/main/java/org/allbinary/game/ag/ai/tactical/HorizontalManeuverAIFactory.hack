// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\tactical;

class HorizontalManeuverAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_HorizontalManeuverAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HorizontalManeuverAIFactory) {
            return;
        }
        self::$jci_HorizontalManeuverAIFactory = true;
    }

    public function initFields_HorizontalManeuverAIFactory(): this {
        return $this;
    }

    public function jinit_HorizontalManeuverAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HorizontalManeuverAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\tactical\HorizontalManeuverAI())->jinit_HorizontalManeuverAI_2($ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_HorizontalManeuverAIFactory(): void {
    \org\allbinary\game\ag\ai\tactical\HorizontalManeuverAIFactory::jclinit();
}

