// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSLayerFormFactory extends \java\lang\Object_ implements \org\allbinary\game\input\RTSLayerFormFactoryInterface {
    public static bool $jci_RTSLayerFormFactory = false;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerFormFactory) {
            return;
        }
        self::$jci_RTSLayerFormFactory = true;
    }

    public function initFields_RTSLayerFormFactory(): this {
        return $this;
    }

    public function jinit_RTSLayerFormFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RTSLayerFormFactory();
        return $this;
    }
    public function getInstance_1(dynamic $rtsLayer): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerFormFactory(): void {
    \org\allbinary\game\input\RTSLayerFormFactory::jclinit();
}

