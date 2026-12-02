// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class HorizontalRotationManeuverAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_HorizontalRotationManeuverAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HorizontalRotationManeuverAIFactory) {
            return;
        }
        self::$jci_HorizontalRotationManeuverAIFactory = true;
    }

    public function initFields_HorizontalRotationManeuverAIFactory(): this {
        return $this;
    }

    public function jinit_HorizontalRotationManeuverAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HorizontalRotationManeuverAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\HorizontaRotationManeuverAI())->jinit_HorizontaRotationManeuverAI_2($ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_HorizontalRotationManeuverAIFactory(): void {
    \org\allbinary\game\ag\ai\HorizontalRotationManeuverAIFactory::jclinit();
}

