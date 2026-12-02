// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\life;

class LifeLayerFactory extends \java\lang\Object_ implements \org\allbinary\layer\AllBinaryLayerFactoryInterface {
    public static bool $jci_LifeLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LifeLayerFactory) {
            return;
        }
        self::$jci_LifeLayerFactory = true;
    }

    public function initFields_LifeLayerFactory(): this {
        return $this;
    }

    public function jinit_LifeLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LifeLayerFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\ag\layer\pickup\life\LifeLayer())->jinit_LifeLayer_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LifeLayerFactory(): void {
    \org\allbinary\game\ag\layer\pickup\life\LifeLayerFactory::jclinit();
}

