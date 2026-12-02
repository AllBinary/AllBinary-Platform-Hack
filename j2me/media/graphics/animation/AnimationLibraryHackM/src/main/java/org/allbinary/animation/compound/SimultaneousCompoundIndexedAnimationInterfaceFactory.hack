// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class SimultaneousCompoundIndexedAnimationInterfaceFactory extends \org\allbinary\animation\compound\CompoundAnimationInterfaceFactory {
    public static bool $jci_SimultaneousCompoundIndexedAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SimultaneousCompoundIndexedAnimationInterfaceFactory) {
            return;
        }
        self::$jci_SimultaneousCompoundIndexedAnimationInterfaceFactory = true;
    }

    public function initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory(): this {
        return $this;
    }
    public function jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory_2(dynamic $basicAnimationInterfaceFactoryInterfaceArray, dynamic $animationBehaviorFactory): this {
        $this->jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        $this->initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory();
        return $this;
    }
    public function createArray_1(int $size): dynamic {
        return \JR::newArray($size, null);
    }
    public function createAnimation_1(dynamic $animationArray): dynamic {
        return (new \org\allbinary\animation\compound\SimultaneousCompoundIndexedAnimation())->jinit_SimultaneousCompoundIndexedAnimation_2($animationArray, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SimultaneousCompoundIndexedAnimationInterfaceFactory(): void {
    \org\allbinary\animation\compound\SimultaneousCompoundIndexedAnimationInterfaceFactory::jclinit();
}

