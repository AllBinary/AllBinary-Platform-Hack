// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArrayRotationAnimationPool extends \org\allbinary\logic\util\cache\BasicArrayListResetablePool {
    public static bool $jci_ImageArrayRotationAnimationPool = false;
    public static dynamic $IMAGE_ROTATION_ANIMATION_POOL = null;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayRotationAnimationPool) {
            return;
        }
        self::$jci_ImageArrayRotationAnimationPool = true;
        self::$IMAGE_ROTATION_ANIMATION_POOL = (new \org\allbinary\animation\image\ImageArrayRotationAnimationPool())->jinit_ImageArrayRotationAnimationPool_1((new \org\allbinary\animation\image\ImageArrayRotationAnimationCacheableInterfaceFactory())->jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0());
    }

    public function initFields_ImageArrayRotationAnimationPool(): this {
        return $this;
    }
    public function jinit_ImageArrayRotationAnimationPool_1(dynamic $cacheableInterfaceFactoryInterface): this {
        $this->jinit_BasicArrayListResetablePool_1($cacheableInterfaceFactoryInterface);
        $this->initFields_ImageArrayRotationAnimationPool();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$IMAGE_ROTATION_ANIMATION_POOL;
    }
    public function remove_1(dynamic $key): dynamic {
        $cacheableInterface = parent::remove_1($key);
        $allBinaryImageRotationAnimationInfo = $key;
        $imageArrayRotationAnimationCacheable = ($cacheableInterface);
        $imageArrayRotationAnimationCacheable->setImageArray_1($allBinaryImageRotationAnimationInfo->getImageArray_0());
        return $cacheableInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayRotationAnimationPool(): void {
    \org\allbinary\animation\image\ImageArrayRotationAnimationPool::jclinit();
}

