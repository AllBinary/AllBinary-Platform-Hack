// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class CustomMapGeneratorBaseFactory extends \java\lang\Object_ {
    public static bool $jci_CustomMapGeneratorBaseFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CustomMapGeneratorBaseFactory) {
            return;
        }
        self::$jci_CustomMapGeneratorBaseFactory = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\racetrack\CustomMapGeneratorBaseFactory())->jinit_CustomMapGeneratorBaseFactory_0();
    }

    public function initFields_CustomMapGeneratorBaseFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CustomMapGeneratorBaseFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomMapGeneratorBaseFactory();
        return $this;
    }
    public function create_1(dynamic $raceTrackGeographicMap): dynamic {
        return (new \org\allbinary\media\graphics\geography\map\racetrack\CustomMapGeneratorBase())->jinit_CustomMapGeneratorBase_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomMapGeneratorBaseFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\CustomMapGeneratorBaseFactory::jclinit();
}

