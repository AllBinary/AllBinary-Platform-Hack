// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class PickedUpLayerTypeFactory extends \java\lang\Object_ {
    public dynamic $NONE = null;
    public dynamic $BEAM = null;
    public dynamic $MINE = null;
    public dynamic $PROJECTILE = null;
    public dynamic $ENHANCEMENT = null;
    public dynamic $MORPH = null;
    public dynamic $PART = null;
    public dynamic $HEAL = null;
    public dynamic $LIFE = null;
    public dynamic $POINTS = null;
    public static bool $jci_PickedUpLayerTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PickedUpLayerTypeFactory) {
            return;
        }
        self::$jci_PickedUpLayerTypeFactory = true;
        self::$instance = (new \org\allbinary\game\layer\pickup\PickedUpLayerTypeFactory())->jinit_PickedUpLayerTypeFactory_0();
    }

    public function initFields_PickedUpLayerTypeFactory(): this {
        $this->NONE = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING);
        $this->BEAM = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('BEAM');
        $this->MINE = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('MINE');
        $this->PROJECTILE = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('PROJECTILE');
        $this->ENHANCEMENT = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('Enhancement');
        $this->MORPH = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('Morph');
        $this->PART = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('Part');
        $this->HEAL = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('Heal');
        $this->LIFE = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('Life');
        $this->POINTS = (new \org\allbinary\game\layer\pickup\PickedUpLayerType())->jinit_PickedUpLayerType_1('Points');
        return $this;
    }

    public function jinit_PickedUpLayerTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PickedUpLayerTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickedUpLayerTypeFactory(): void {
    \org\allbinary\game\layer\pickup\PickedUpLayerTypeFactory::jclinit();
}

