// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class SimultaneousCompoundRotationAnimationInterfaceFactory extends \org\allbinary\animation\compound\CompoundAnimationInterfaceFactory {
    public static bool $jci_SimultaneousCompoundRotationAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SimultaneousCompoundRotationAnimationInterfaceFactory) {
            return;
        }
        self::$jci_SimultaneousCompoundRotationAnimationInterfaceFactory = true;
    }

    public function initFields_SimultaneousCompoundRotationAnimationInterfaceFactory(): this {
        return $this;
    }
    public function jinit_SimultaneousCompoundRotationAnimationInterfaceFactory_2(dynamic $basicAnimationInterfaceFactoryInterfaceArray, dynamic $animationBehaviorFactory): this {
        $this->jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        $this->initFields_SimultaneousCompoundRotationAnimationInterfaceFactory();
        if ((\JR::same($animationBehaviorFactory, \org\allbinary\animation\AnimationBehaviorFactory::getInstance_0()))) {
            \org\allbinary\logic\communication\log\ForcedLogUtil::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this);
        }
        return $this;
    }
    public function createArray_1(int $size): dynamic {
        return \JR::newArray($size, null);
    }
    public function createAnimation_1(dynamic $animationInterfaceArray): dynamic {
        return (new \org\allbinary\animation\compound\SimultaneousCompoundRotationAnimation())->jinit_SimultaneousCompoundRotationAnimation_2($animationInterfaceArray, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SimultaneousCompoundRotationAnimationInterfaceFactory(): void {
    \org\allbinary\animation\compound\SimultaneousCompoundRotationAnimationInterfaceFactory::jclinit();
}

