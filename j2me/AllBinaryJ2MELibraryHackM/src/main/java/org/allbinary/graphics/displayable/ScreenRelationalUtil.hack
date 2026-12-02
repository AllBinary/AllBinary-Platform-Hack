// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable;

class ScreenRelationalUtil extends \java\lang\Object_ {
    public static bool $jci_ScreenRelationalUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ScreenRelationalUtil) {
            return;
        }
        self::$jci_ScreenRelationalUtil = true;
        self::$instance = (new \org\allbinary\graphics\displayable\ScreenRelationalUtil())->jinit_ScreenRelationalUtil_0();
    }

    public function initFields_ScreenRelationalUtil(): this {
        return $this;
    }

    public function jinit_ScreenRelationalUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenRelationalUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getScaleImage_1(dynamic $image): num {
        return $this->getScaleWH_2($image->getWidth_0(), $image->getHeight_0());
    }
    public function getScaleWH_2(int $aWidth, int $aHeight): num {
        return $this->getScaleWHA_3($aWidth, $aHeight, 20);
    }
    public function getScaleWHA_3(int $aWidth, int $aHeight, int $add): num {
        $displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $last = $displayInfoSingleton->getLast_0();
        $width = \JR::f32($last->a[$displayInfoSingleton->WIDTH]);
        $height = \JR::f32($last->a[$displayInfoSingleton->HEIGHT]);
        $largestSize = $width;
        if (($largestSize < $height)) {
            $largestSize = $height;
        }
        $scale = \JR::f32(\JR::ddiv(($largestSize), \JR::f32($aWidth)));
        return $scale;
    }
    public function getScaledHeight_2(int $aWidth, int $aHeight): int {
        return \JR::d2i((\JR::f32($this->getScaleWH_2($aWidth, $aHeight) * \JR::f32($aHeight))));
    }
    public function getScaledHeightAdd_3(int $aWidth, int $aHeight, int $add): int {
        return \JR::d2i((\JR::f32($this->getScaleWHA_3($aWidth, $aHeight, $add) * \JR::f32($aHeight))));
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenRelationalUtil(): void {
    \org\allbinary\graphics\displayable\ScreenRelationalUtil::jclinit();
}

