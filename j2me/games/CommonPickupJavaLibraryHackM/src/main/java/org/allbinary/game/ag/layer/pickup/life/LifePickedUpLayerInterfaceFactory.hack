// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\life;

class LifePickedUpLayerInterfaceFactory extends \org\allbinary\game\layer\pickup\PickedUpLayerInterfaceFactory implements \org\allbinary\game\layer\pickup\PickupProcessorInterface {
    public dynamic $pool = null;
    public static bool $jci_LifePickedUpLayerInterfaceFactory = false;
    public static dynamic $pickedUpLayerInterfaceFactoryInterface = null;

    public static function jclinit(): void {
        if (self::$jci_LifePickedUpLayerInterfaceFactory) {
            return;
        }
        self::$jci_LifePickedUpLayerInterfaceFactory = true;
        self::$pickedUpLayerInterfaceFactoryInterface = \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactory::$NULL_COUNTED_PICKUP_LAYER_FACTORY;
    }

    public function initFields_LifePickedUpLayerInterfaceFactory(): this {
        $this->pool = (new \org\allbinary\game\ag\layer\pickup\life\LifeLayerCircularStaticPool())->jinit_LifeLayerCircularStaticPool_2((new \org\allbinary\game\ag\layer\pickup\life\LifeLayerFactory())->jinit_LifeLayerFactory_0(), 1);
        return $this;
    }
    public static function init_0(): void {
        self::$pickedUpLayerInterfaceFactoryInterface = (new \org\allbinary\game\ag\layer\pickup\life\LifePickedUpLayerInterfaceFactory())->jinit_LifePickedUpLayerInterfaceFactory_0();
    }
    public function jinit_LifePickedUpLayerInterfaceFactory_0(): this {
        $this->jinit_PickedUpLayerInterfaceFactory_3(\org\allbinary\game\layer\pickup\PickedUpLayerTypeFactory::getInstance_0()->LIFE, \org\allbinary\game\layer\pickup\IconLayerFactory::getInstance_3(\org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0()->get_1(\org\allbinary\game\ag\layer\pickup\life\LifeResources::getInstance_0()->RESOURCE)->getInstance_1(0), 10, 10), \org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0()->get_1(\org\allbinary\game\ag\layer\pickup\life\LifeResources::getInstance_0()->RESOURCE)->getInstance_1(0));
        $this->initFields_LifePickedUpLayerInterfaceFactory();
        return $this;
    }
    public function getTotal_0(): int {
        return 1;
    }
    public static function getInstance_0(): dynamic {
        return self::$pickedUpLayerInterfaceFactoryInterface;
    }
    public function process_1(dynamic $sourceLayerInterface): void {
        $this->pool->visit_1($sourceLayerInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_LifePickedUpLayerInterfaceFactory(): void {
    \org\allbinary\game\ag\layer\pickup\life\LifePickedUpLayerInterfaceFactory::jclinit();
}

