// Generated Code Do Not Modify
namespace org\allbinary\animation;

class BaseAnimationInterfaceFactoryInterfaceComposite extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $basicAnimationInterfaceFactoryInterfaceArray = null;
    public static bool $jci_BaseAnimationInterfaceFactoryInterfaceComposite = false;

    public static function jclinit(): void {
        if (self::$jci_BaseAnimationInterfaceFactoryInterfaceComposite) {
            return;
        }
        self::$jci_BaseAnimationInterfaceFactoryInterfaceComposite = true;
    }

    public function initFields_BaseAnimationInterfaceFactoryInterfaceComposite(): this {
        return $this;
    }
    public function jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(dynamic $basicAnimationInterfaceFactoryInterfaceArray): this {
        $this->jinit_Object_0();
        $this->initFields_BaseAnimationInterfaceFactoryInterfaceComposite();
        $this->basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
    }
    public function getBasicAnimationInterfaceFactoryInterfaceArray_0(): dynamic {
        return $this->basicAnimationInterfaceFactoryInterfaceArray;
    }
    public function setBasicAnimationInterfaceFactoryInterfaceArray_1(dynamic $basicAnimationInterfaceFactoryInterfaceArray): void {
        $this->basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseAnimationInterfaceFactoryInterfaceComposite(): void {
    \org\allbinary\animation\BaseAnimationInterfaceFactoryInterfaceComposite::jclinit();
}

