// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class SimultaneousCompoundIndexAnimationInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $basicAnimationInterfaceFactoryInterfaceArray = null;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_SimultaneousCompoundIndexAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SimultaneousCompoundIndexAnimationInterfaceFactory) {
            return;
        }
        self::$jci_SimultaneousCompoundIndexAnimationInterfaceFactory = true;
    }

    public function initFields_SimultaneousCompoundIndexAnimationInterfaceFactory(): this {
        return $this;
    }
    public function jinit_SimultaneousCompoundIndexAnimationInterfaceFactory_2(dynamic $basicAnimationInterfaceFactoryInterfaceArray, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_SimultaneousCompoundIndexAnimationInterfaceFactory();
        $this->basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $size = \JR::alen($this->basicAnimationInterfaceFactoryInterfaceArray);
        $animationInterfaceArray = \JR::newArray($size, null);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $animationInterfaceArray->a[$index] = $this->basicAnimationInterfaceFactoryInterfaceArray->a[$index]->getInstance_1($instanceId);
        }
        return $this->getOrCreate_1($animationInterfaceArray);
    }
    public function getOrCreate_1(dynamic $animationInterfaceArray): dynamic {
        return (new \org\allbinary\animation\compound\SimultaneousCompoundIndexAnimation())->jinit_SimultaneousCompoundIndexAnimation_2($animationInterfaceArray, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
    public function getBasicAnimationInterfaceFactoryInterfaceArray_0(): dynamic {
        return $this->basicAnimationInterfaceFactoryInterfaceArray;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SimultaneousCompoundIndexAnimationInterfaceFactory(): void {
    \org\allbinary\animation\compound\SimultaneousCompoundIndexAnimationInterfaceFactory::jclinit();
}

