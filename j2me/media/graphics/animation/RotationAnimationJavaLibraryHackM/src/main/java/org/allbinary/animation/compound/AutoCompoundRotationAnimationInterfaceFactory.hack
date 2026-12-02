// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class AutoCompoundRotationAnimationInterfaceFactory extends \org\allbinary\animation\compound\CompoundAnimationInterfaceFactory {
    public static bool $jci_AutoCompoundRotationAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AutoCompoundRotationAnimationInterfaceFactory) {
            return;
        }
        self::$jci_AutoCompoundRotationAnimationInterfaceFactory = true;
    }

    public function initFields_AutoCompoundRotationAnimationInterfaceFactory(): this {
        return $this;
    }
    public function jinit_AutoCompoundRotationAnimationInterfaceFactory_2(dynamic $basicAnimationInterfaceFactoryInterfaceArray, dynamic $animationBehaviorFactory): this {
        $this->jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        $this->initFields_AutoCompoundRotationAnimationInterfaceFactory();
        return $this;
    }
    public function createArray_1(int $size): dynamic {
        return \JR::newArray($size, null);
    }
    public function createAnimation_1(dynamic $animationInterfaceArray): dynamic {
        return (new \org\allbinary\animation\compound\AutoCompoundRotationAnimation())->jinit_AutoCompoundRotationAnimation_2($animationInterfaceArray, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_AutoCompoundRotationAnimationInterfaceFactory(): void {
    \org\allbinary\animation\compound\AutoCompoundRotationAnimationInterfaceFactory::jclinit();
}

