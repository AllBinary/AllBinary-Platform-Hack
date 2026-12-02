// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\health;

class HealLayerFactory extends \java\lang\Object_ implements \org\allbinary\layer\AllBinaryLayerFactoryInterface {
    public static bool $jci_HealLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HealLayerFactory) {
            return;
        }
        self::$jci_HealLayerFactory = true;
    }

    public function initFields_HealLayerFactory(): this {
        return $this;
    }

    public function jinit_HealLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HealLayerFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\ag\layer\pickup\health\HealLayer())->jinit_HealLayer_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HealLayerFactory(): void {
    \org\allbinary\game\ag\layer\pickup\health\HealLayerFactory::jclinit();
}

