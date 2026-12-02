// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class DiveAndDirectionalTrackingAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_DiveAndDirectionalTrackingAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_DiveAndDirectionalTrackingAIFactory) {
            return;
        }
        self::$jci_DiveAndDirectionalTrackingAIFactory = true;
    }

    public function initFields_DiveAndDirectionalTrackingAIFactory(): this {
        return $this;
    }

    public function jinit_DiveAndDirectionalTrackingAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DiveAndDirectionalTrackingAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $visitorCanBeNull = $hashtable->get_1(\org\allbinary\game\ai\BasicAI::$AI_VISITOR);
        if (($visitorCanBeNull === null)) {
            $visitorCanBeNull = \org\allbinary\game\ag\ai\ThrustAIVisitorFactory::getInstance_0();
        }
        $hashtable2 = (new \org\allbinary\game\ag\ai\BasicProbabilityAIDataFactory())->jinit_BasicProbabilityAIDataFactory_0()->getInstance_0();
        $hashtable2->put_2(\org\allbinary\game\ai\BasicAI::$AI_VISITOR, \org\allbinary\game\ag\ai\LastKeyAIVisitorFactory::getInstance_0());
        $artificialIntelligenceInterface = (new \org\allbinary\game\ag\ai\tactical\BasicRandomAIFactory())->jinit_BasicRandomAIFactory_0()->getInstance_3($hashtable2, $ownerLayerInterface, $gameInput);
        return (new \org\allbinary\game\ag\ai\DiveAndDirectionalTrackingAI())->jinit_DiveAndDirectionalTrackingAI_4($ownerLayerInterface, $artificialIntelligenceInterface, $gameInput, $visitorCanBeNull);
    }
}

<<__DynamicallyCallable>>
function jclinit_DiveAndDirectionalTrackingAIFactory(): void {
    \org\allbinary\game\ag\ai\DiveAndDirectionalTrackingAIFactory::jclinit();
}

