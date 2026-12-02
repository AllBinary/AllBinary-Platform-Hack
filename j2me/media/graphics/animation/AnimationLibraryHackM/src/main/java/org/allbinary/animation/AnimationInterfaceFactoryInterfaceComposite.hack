// Generated Code Do Not Modify
namespace org\allbinary\animation;

class AnimationInterfaceFactoryInterfaceComposite extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $animationInterfaceFactoryInterfaceArray = null;
    public static bool $jci_AnimationInterfaceFactoryInterfaceComposite = false;

    public static function jclinit(): void {
        if (self::$jci_AnimationInterfaceFactoryInterfaceComposite) {
            return;
        }
        self::$jci_AnimationInterfaceFactoryInterfaceComposite = true;
    }

    public function initFields_AnimationInterfaceFactoryInterfaceComposite(): this {
        return $this;
    }
    public function jinit_AnimationInterfaceFactoryInterfaceComposite_1(dynamic $basicAnimationInterfaceFactoryInterfaceArray): this {
        $this->jinit_Object_0();
        $this->initFields_AnimationInterfaceFactoryInterfaceComposite();
        $this->animationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
    }
    public function getAnimationInterfaceFactoryInterfaceArray_0(): dynamic {
        return $this->animationInterfaceFactoryInterfaceArray;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationInterfaceFactoryInterfaceComposite(): void {
    \org\allbinary\animation\AnimationInterfaceFactoryInterfaceComposite::jclinit();
}

