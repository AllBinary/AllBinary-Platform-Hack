// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class LayerPlacementTypeFactory extends \java\lang\Object_ {
    public dynamic $MAP = null;
    public dynamic $LEFT = null;
    public dynamic $DOWN = null;
    public dynamic $UP = null;
    public dynamic $RIGHT = null;
    public static bool $jci_LayerPlacementTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerPlacementTypeFactory) {
            return;
        }
        self::$jci_LayerPlacementTypeFactory = true;
        self::$instance = (new \org\allbinary\game\layer\LayerPlacementTypeFactory())->jinit_LayerPlacementTypeFactory_0();
    }

    public function initFields_LayerPlacementTypeFactory(): this {
        $this->MAP = (new \org\allbinary\game\layer\LayerPlacementType())->jinit_LayerPlacementType_1(\java\lang\Integer::$MAX_VALUE);
        $this->LEFT = (new \org\allbinary\game\layer\LayerPlacementType())->jinit_LayerPlacementType_1(\org\allbinary\direction\DirectionFactory::getInstance_0()->LEFT->getValue_0());
        $this->DOWN = (new \org\allbinary\game\layer\LayerPlacementType())->jinit_LayerPlacementType_1(\org\allbinary\direction\DirectionFactory::getInstance_0()->DOWN->getValue_0());
        $this->UP = (new \org\allbinary\game\layer\LayerPlacementType())->jinit_LayerPlacementType_1(\org\allbinary\direction\DirectionFactory::getInstance_0()->UP->getValue_0());
        $this->RIGHT = (new \org\allbinary\game\layer\LayerPlacementType())->jinit_LayerPlacementType_1(\org\allbinary\direction\DirectionFactory::getInstance_0()->RIGHT->getValue_0());
        return $this;
    }

    public function jinit_LayerPlacementTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LayerPlacementTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerPlacementTypeFactory(): void {
    \org\allbinary\game\layer\LayerPlacementTypeFactory::jclinit();
}

