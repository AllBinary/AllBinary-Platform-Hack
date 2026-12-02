// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class IconLayerFactory extends \java\lang\Object_ {
    public static bool $jci_IconLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_IconLayerFactory) {
            return;
        }
        self::$jci_IconLayerFactory = true;
    }

    public function initFields_IconLayerFactory(): this {
        return $this;
    }

    public function jinit_IconLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_IconLayerFactory();
        return $this;
    }
    public static function getInstance_3(dynamic $animationInterface, int $width, int $height): dynamic {
        return (new \org\allbinary\game\layer\pickup\IconLayer())->jinit_IconLayer_3($animationInterface, $width, $height);
    }
}

<<__DynamicallyCallable>>
function jclinit_IconLayerFactory(): void {
    \org\allbinary\game\layer\pickup\IconLayerFactory::jclinit();
}

