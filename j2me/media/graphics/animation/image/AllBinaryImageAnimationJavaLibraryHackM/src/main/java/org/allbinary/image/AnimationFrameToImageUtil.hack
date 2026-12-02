// Generated Code Do Not Modify
namespace org\allbinary\image;

class AnimationFrameToImageUtil extends \java\lang\Object_ {
    public static bool $jci_AnimationFrameToImageUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AnimationFrameToImageUtil) {
            return;
        }
        self::$jci_AnimationFrameToImageUtil = true;
        self::$instance = (new \org\allbinary\image\AnimationFrameToImageUtil())->jinit_AnimationFrameToImageUtil_0();
    }

    public function initFields_AnimationFrameToImageUtil(): this {
        return $this;
    }

    public function jinit_AnimationFrameToImageUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AnimationFrameToImageUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInstanceTranslate_3(int $width, int $height, dynamic $animationInterface): dynamic {
        $image = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->get_3(\JR::getClass(self::$instance)->getName_0(), (\JR::shr((\JR::i32($width * 3)), 1)), (\JR::shr((\JR::i32($height * 3)), 1)));
        $graphics = $image->getGraphics_0();
        $tranlateX = (\JR::shr($width, 2));
        $tranlateY = (\JR::shr($height, 2));
        $graphics->translate_2($tranlateX, $tranlateY);
        $animationInterface->paintXY_3($graphics, 0, 0);
        $graphics->translate_2(\JR::i32(-$tranlateX), \JR::i32(-$tranlateY));
        return $image;
    }
    public function getInstanceWH_3(int $width, int $height, dynamic $animationInterface): dynamic {
        $image = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->get_3(\JR::getClass(self::$instance)->getName_0(), $width, $height);
        $graphics = $image->getGraphics_0();
        $animationInterface->paintXY_3($graphics, 0, 0);
        return $image;
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationFrameToImageUtil(): void {
    \org\allbinary\image\AnimationFrameToImageUtil::jclinit();
}

