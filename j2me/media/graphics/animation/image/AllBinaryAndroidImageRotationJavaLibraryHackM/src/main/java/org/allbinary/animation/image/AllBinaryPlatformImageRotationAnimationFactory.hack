// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AllBinaryPlatformImageRotationAnimationFactory extends \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory {
    public static bool $jci_AllBinaryPlatformImageRotationAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryPlatformImageRotationAnimationFactory) {
            return;
        }
        self::$jci_AllBinaryPlatformImageRotationAnimationFactory = true;
    }

    public function initFields_AllBinaryPlatformImageRotationAnimationFactory(): this {
        return $this;
    }
    public function jinit_AllBinaryPlatformImageRotationAnimationFactory_6(dynamic $image, int $width, int $height, int $angleIncrement, dynamic $animationBehaviorFactory, bool $resizeCanvasForRotation): this {
        $this->jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        $this->initFields_AllBinaryPlatformImageRotationAnimationFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryPlatformImageRotationAnimationFactory(): void {
    \org\allbinary\animation\image\AllBinaryPlatformImageRotationAnimationFactory::jclinit();
}

