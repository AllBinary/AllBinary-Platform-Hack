// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\tactical;

class BasicRandomAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_BasicRandomAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicRandomAIFactory) {
            return;
        }
        self::$jci_BasicRandomAIFactory = true;
    }

    public function initFields_BasicRandomAIFactory(): this {
        return $this;
    }

    public function jinit_BasicRandomAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicRandomAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $visitor = $hashtable->get_1(\org\allbinary\game\ai\BasicAI::$AI_VISITOR);
        if (($visitor === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Visitor Provided'));
        }
        $inputProbability = $hashtable->get_1(\org\allbinary\game\ag\ai\InputProbability::$INPUT_PROBABILITY);
        return (new \org\allbinary\game\ag\ai\tactical\BasicRandomAI())->jinit_BasicRandomAI_4($ownerLayerInterface, $gameInput, $inputProbability, $visitor);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicRandomAIFactory(): void {
    \org\allbinary\game\ag\ai\tactical\BasicRandomAIFactory::jclinit();
}

