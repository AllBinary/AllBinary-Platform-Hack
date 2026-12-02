// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class CompoundAnimationInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $basicAnimationInterfaceFactoryInterfaceArrayP = null;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_CompoundAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CompoundAnimationInterfaceFactory) {
            return;
        }
        self::$jci_CompoundAnimationInterfaceFactory = true;
    }

    public function initFields_CompoundAnimationInterfaceFactory(): this {
        return $this;
    }
    public function jinit_CompoundAnimationInterfaceFactory_2(dynamic $basicAnimationInterfaceFactoryInterfaceArray, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_CompoundAnimationInterfaceFactory();
        $this->basicAnimationInterfaceFactoryInterfaceArrayP = $basicAnimationInterfaceFactoryInterfaceArray;
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $size = \JR::alen($this->basicAnimationInterfaceFactoryInterfaceArrayP);
        $animationInterfaceArray = $this->createArray_1($size);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $animationInterfaceArray->a[$index] = $this->basicAnimationInterfaceFactoryInterfaceArrayP->a[$index]->getInstance_1($instanceId);
        }
        return $this->createAnimation_1($animationInterfaceArray);
    }
    public function createArray_1(int $size): dynamic {
        return \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->EMPTY_ARRAY;
    }
    public function createAnimation_1(dynamic $animationInterfaceArray): dynamic {
        return \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
    }
    public function getBasicAnimationInterfaceFactoryInterfaceArray_0(): dynamic {
        return $this->basicAnimationInterfaceFactoryInterfaceArrayP;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
        $size = \JR::alen($this->basicAnimationInterfaceFactoryInterfaceArrayP);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->basicAnimationInterfaceFactoryInterfaceArrayP->a[$index]->setInitialScale_1($scaleProperties);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CompoundAnimationInterfaceFactory(): void {
    \org\allbinary\animation\compound\CompoundAnimationInterfaceFactory::jclinit();
}

