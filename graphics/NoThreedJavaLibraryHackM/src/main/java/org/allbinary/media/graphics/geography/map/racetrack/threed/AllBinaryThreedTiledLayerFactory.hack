// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack\threed;

class AllBinaryThreedTiledLayerFactory extends \java\lang\Object_ {
    public static bool $jci_AllBinaryThreedTiledLayerFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryThreedTiledLayerFactory) {
            return;
        }
        self::$jci_AllBinaryThreedTiledLayerFactory = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\racetrack\threed\AllBinaryThreedTiledLayerFactory())->jinit_AllBinaryThreedTiledLayerFactory_0();
    }

    public function initFields_AllBinaryThreedTiledLayerFactory(): this {
        return $this;
    }

    public function jinit_AllBinaryThreedTiledLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryThreedTiledLayerFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInstance_2(dynamic $raceTrackInfo, dynamic $raceTrackData): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Threed'));
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryThreedTiledLayerFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\threed\AllBinaryThreedTiledLayerFactory::jclinit();
}

