// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageAnimationSingletonInterfaceFactory extends \org\allbinary\animation\SingletonAnimationInterfaceFactory {
    public static bool $jci_ImageAnimationSingletonInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ImageAnimationSingletonInterfaceFactory) {
            return;
        }
        self::$jci_ImageAnimationSingletonInterfaceFactory = true;
    }

    public function initFields_ImageAnimationSingletonInterfaceFactory(): this {
        return $this;
    }
    public function jinit_ImageAnimationSingletonInterfaceFactory_3(dynamic $animationInterface, int $width, int $height): this {
        $this->jinit_SingletonAnimationInterfaceFactory_1((new \org\allbinary\animation\image\ImageAnimation())->jinit_ImageAnimation_2(\org\allbinary\image\AnimationFrameToImageUtil::getInstance_0()->getInstanceWH_3($width, $height, $animationInterface), \org\allbinary\animation\AnimationBehavior::getInstance_0()));
        $this->initFields_ImageAnimationSingletonInterfaceFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageAnimationSingletonInterfaceFactory(): void {
    \org\allbinary\animation\image\ImageAnimationSingletonInterfaceFactory::jclinit();
}

