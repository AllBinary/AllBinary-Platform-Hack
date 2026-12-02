// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class RaceTrackPickupLayerFactory extends \java\lang\Object_ implements \org\allbinary\layer\AllBinaryLayerFactoryInterface {
    public static bool $jci_RaceTrackPickupLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackPickupLayerFactory) {
            return;
        }
        self::$jci_RaceTrackPickupLayerFactory = true;
    }

    public function initFields_RaceTrackPickupLayerFactory(): this {
        return $this;
    }

    public function jinit_RaceTrackPickupLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackPickupLayerFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\layer\pickup\RaceTrackPickupLayer())->jinit_RaceTrackPickupLayer_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackPickupLayerFactory(): void {
    \org\allbinary\game\layer\pickup\RaceTrackPickupLayerFactory::jclinit();
}

