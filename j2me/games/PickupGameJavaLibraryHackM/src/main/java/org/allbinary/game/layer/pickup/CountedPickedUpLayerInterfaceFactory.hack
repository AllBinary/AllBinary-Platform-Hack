// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class CountedPickedUpLayerInterfaceFactory extends \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactory implements \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactoryInterface {
    public int $id = 0;
    public static bool $jci_CountedPickedUpLayerInterfaceFactory = false;
    public static dynamic $NULL_COUNTED_PICKUP_LAYER_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_CountedPickedUpLayerInterfaceFactory) {
            return;
        }
        self::$jci_CountedPickedUpLayerInterfaceFactory = true;
        self::$NULL_COUNTED_PICKUP_LAYER_FACTORY = (new \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactory())->jinit_CountedPickedUpLayerInterfaceFactory_3(\org\allbinary\game\layer\pickup\PickedUpLayerTypeFactory::getInstance_0()->NONE, \org\allbinary\game\layer\pickup\IconLayer::$NULL_ICON_LAYER, \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0));
    }

    public function initFields_CountedPickedUpLayerInterfaceFactory(): this {
        return $this;
    }
    public function jinit_CountedPickedUpLayerInterfaceFactory_3(dynamic $pickeUpLayerType, dynamic $iconLayer, dynamic $animationInterface): this {
        $this->jinit_PickedUpLayerInterfaceFactory_3($pickeUpLayerType, $iconLayer, $animationInterface);
        $this->initFields_CountedPickedUpLayerInterfaceFactory();
        $list = \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactoryPool::getInstance_0()->getList_0();
        $this->id = $list->size_0();
        $list->add_1($this);
        return $this;
    }
    public function getNextInstance_4(dynamic $hashtable, int $x, int $y, int $z): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
    }
    public function getTotal_0(): int {
        return -1;
    }
    public function getId_0(): int {
        return $this->id;
    }
}

<<__DynamicallyCallable>>
function jclinit_CountedPickedUpLayerInterfaceFactory(): void {
    \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactory::jclinit();
}

