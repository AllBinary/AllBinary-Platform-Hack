// Generated Code Do Not Modify
namespace org\allbinary\game\layer\unit;

class DecalAnimationInterfaceFactory extends \java\lang\Object_ {
    public static bool $jci_DecalAnimationInterfaceFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DecalAnimationInterfaceFactory) {
            return;
        }
        self::$jci_DecalAnimationInterfaceFactory = true;
        self::$instance = (new \org\allbinary\game\layer\unit\DecalAnimationInterfaceFactory())->jinit_DecalAnimationInterfaceFactory_0();
    }

    public function initFields_DecalAnimationInterfaceFactory(): this {
        return $this;
    }

    public function jinit_DecalAnimationInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DecalAnimationInterfaceFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getAnimationFactory_2(dynamic $basicGameResources, dynamic $basicColor): dynamic {
        $animationInterfaceFactoryInterface = \JR::nul();
        if ((\JR::same($basicColor, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED))) {
            $animationInterfaceFactoryInterface = \org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0()->get_1($basicGameResources->RESOURCE);
        } else {
            $animationInterfaceFactoryInterface = \org\allbinary\animation\NullRotationAnimationFactory::getFactoryInstance_0();
        }
        return $animationInterfaceFactoryInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_DecalAnimationInterfaceFactory(): void {
    \org\allbinary\game\layer\unit\DecalAnimationInterfaceFactory::jclinit();
}

