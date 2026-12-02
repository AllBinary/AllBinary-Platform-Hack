// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class SpinnerAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_SpinnerAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SpinnerAIFactory) {
            return;
        }
        self::$jci_SpinnerAIFactory = true;
    }

    public function initFields_SpinnerAIFactory(): this {
        return $this;
    }

    public function jinit_SpinnerAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SpinnerAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $direction = \JR::arr(vec[\javax\microedition\lcdui\Canvas::$LEFT]);
        return (new \org\allbinary\game\ag\ai\SpinnerAI())->jinit_SpinnerAI_3($direction, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpinnerAIFactory(): void {
    \org\allbinary\game\ag\ai\SpinnerAIFactory::jclinit();
}

