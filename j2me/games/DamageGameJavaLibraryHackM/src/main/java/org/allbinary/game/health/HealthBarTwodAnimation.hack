// Generated Code Do Not Modify
namespace org\allbinary\game\health;

class HealthBarTwodAnimation extends \org\allbinary\game\health\HealthBarAnimation {
    public static bool $jci_HealthBarTwodAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_HealthBarTwodAnimation) {
            return;
        }
        self::$jci_HealthBarTwodAnimation = true;
    }

    public function initFields_HealthBarTwodAnimation(): this {
        return $this;
    }
    public function jinit_HealthBarTwodAnimation_2(dynamic $layerInterface, int $location): this {
        $this->jinit_HealthBarAnimation_2($layerInterface, $location);
        $this->initFields_HealthBarTwodAnimation();
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $ax = $this->allbinaryLayer->getViewPosition_0()->getX_0();
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->basicColor, $this->colorP);
        $graphics->fillRect_4($ax, \JR::i32($this->getY_0() - 1), $this->x2, $this->thickness);
    }
}

<<__DynamicallyCallable>>
function jclinit_HealthBarTwodAnimation(): void {
    \org\allbinary\game\health\HealthBarTwodAnimation::jclinit();
}

