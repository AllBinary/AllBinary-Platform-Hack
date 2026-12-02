// Generated Code Do Not Modify
namespace org\allbinary\image;

class GameFeatureImageCacheFactory extends \java\lang\Object_ {
    public static bool $jci_GameFeatureImageCacheFactory = false;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureImageCacheFactory) {
            return;
        }
        self::$jci_GameFeatureImageCacheFactory = true;
    }

    public function initFields_GameFeatureImageCacheFactory(): this {
        return $this;
    }

    public function jinit_GameFeatureImageCacheFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameFeatureImageCacheFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return \org\allbinary\image\ImageCacheFactory::getInstance_0();
    }
    public static function init_0(): void {
        \org\allbinary\image\ImageCacheFactory::init_0();
    }
    public static function releaseAll_0(): void {
        \org\allbinary\image\ImageCacheFactory::getInstance_0()->releaseAll_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureImageCacheFactory(): void {
    \org\allbinary\image\GameFeatureImageCacheFactory::jclinit();
}

