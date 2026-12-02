// Generated Code Do Not Modify
namespace org\allbinary\ai;

class ArtificialIntelligenceFactory extends \java\lang\Object_ implements \org\allbinary\ai\ArtificialIntelligenceFactoryInterface {
    public static bool $jci_ArtificialIntelligenceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ArtificialIntelligenceFactory) {
            return;
        }
        self::$jci_ArtificialIntelligenceFactory = true;
    }

    public function initFields_ArtificialIntelligenceFactory(): this {
        return $this;
    }

    public function jinit_ArtificialIntelligenceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ArtificialIntelligenceFactory();
        return $this;
    }
    public function getInstance_1(dynamic $anyType): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ArtificialIntelligenceFactory(): void {
    \org\allbinary\ai\ArtificialIntelligenceFactory::jclinit();
}

