// Generated Code Do Not Modify
namespace org\allbinary\animation;

class Animation extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterface, \org\allbinary\image\opengles\OpenGLSurfaceChangedInterface {
    public dynamic $basicSetColorUtil = null;
    public dynamic $basicColor = null;
    public int $colorP = 0;
    public dynamic $changeBasicColorP = null;
    public int $changeColorP = 0;
    public int $alphaP = 0;
    public static bool $jci_Animation = false;

    public static function jclinit(): void {
        if (self::$jci_Animation) {
            return;
        }
        self::$jci_Animation = true;
    }

    public function initFields_Animation(): this {
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        $this->changeBasicColorP = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->NULL_COLOR;
        return $this;
    }
    public function jinit_Animation_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Animation();
        return $this;
    }
    public function setAlpha_1(int $alpha): void {
        $this->alphaP = $alpha;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
    }
    public function isThreed_0(): bool {
        return false;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
        $this->colorP = $this->basicColor->intValue_0();
    }
    public function setBackgroundBasicColorP_1(dynamic $basicColor): void {
    }
    public function getChangeBasicColor_0(): dynamic {
        return $this->changeBasicColorP;
    }
    public function changeBasicColor_1(dynamic $basicColor): void {
        $this->changeBasicColorP = $basicColor;
        $this->changeColorP = $this->changeBasicColorP->intValue_0();
    }
    public function getChangeColor_0(): int {
        return $this->changeColorP;
    }
    public function getColor_0(): int {
        return $this->colorP;
    }
    public function setScale_2(num $scaleX, num $scaleY): void {
    }
    public function setMaxScale_2(num $maxScaleX, num $maxScaleY): void {
    }
    public function set_1(dynamic $gl): void {
    }
    public function setDx_1(int $dx): void {
    }
    public function getDx_0(): int {
        return 0;
    }
    public function setDy_1(int $dy): void {
    }
    public function getDy_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_Animation(): void {
    \org\allbinary\animation\Animation::jclinit();
}

