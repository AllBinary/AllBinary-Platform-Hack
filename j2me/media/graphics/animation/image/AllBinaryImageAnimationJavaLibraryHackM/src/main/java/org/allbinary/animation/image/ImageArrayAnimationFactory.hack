// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArrayAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public int $dx = 0;
    public int $dy = 0;
    public dynamic $imageArray = null;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_ImageArrayAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayAnimationFactory) {
            return;
        }
        self::$jci_ImageArrayAnimationFactory = true;
    }

    public function initFields_ImageArrayAnimationFactory(): this {
        $this->dx = 0;
        $this->dy = 0;
        return $this;
    }
    public function jinit_ImageArrayAnimationFactory_4(dynamic $imageArray, int $dx, int $dy, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_ImageArrayAnimationFactory();
        $this->imageArray = $imageArray;
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        if ((($this->dx != 0) || ($this->dy != 0))) {
            return (new \org\allbinary\animation\image\AdjustedImageArrayAnimation())->jinit_AdjustedImageArrayAnimation_4($this->imageArray, $this->dx, $this->dy, $this->animationBehaviorFactory->getOrCreateInstance_0());
        } else {
            return (new \org\allbinary\animation\image\ImageArrayAnimation())->jinit_ImageArrayAnimation_2($this->imageArray, \org\allbinary\animation\AnimationBehavior::getInstance_0());
        }
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayAnimationFactory(): void {
    \org\allbinary\animation\image\ImageArrayAnimationFactory::jclinit();
}

