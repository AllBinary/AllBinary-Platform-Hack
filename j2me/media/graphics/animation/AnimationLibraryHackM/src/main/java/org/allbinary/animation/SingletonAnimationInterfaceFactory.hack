// Generated Code Do Not Modify
namespace org\allbinary\animation;

class SingletonAnimationInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface, \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $animationInterface = null;
    public static bool $jci_SingletonAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SingletonAnimationInterfaceFactory) {
            return;
        }
        self::$jci_SingletonAnimationInterfaceFactory = true;
    }

    public function initFields_SingletonAnimationInterfaceFactory(): this {
        return $this;
    }
    public function jinit_SingletonAnimationInterfaceFactory_1(dynamic $animationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_SingletonAnimationInterfaceFactory();
        $this->animationInterface = $animationInterface;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return $this->animationInterface;
    }
    public function getInstanceAnimation_1(dynamic $animationInterface): dynamic {
        return $this->animationInterface;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SingletonAnimationInterfaceFactory(): void {
    \org\allbinary\animation\SingletonAnimationInterfaceFactory::jclinit();
}

