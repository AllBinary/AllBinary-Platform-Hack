// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class AdjustedSpriteIndexedAnimation extends \org\allbinary\animation\image\sprite\SpriteIndexedAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AdjustedSpriteIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustedSpriteIndexedAnimation) {
            return;
        }
        self::$jci_AdjustedSpriteIndexedAnimation = true;
    }

    public function initFields_AdjustedSpriteIndexedAnimation(): this {
        return $this;
    }
    public function jinit_AdjustedSpriteIndexedAnimation_6(dynamic $sprite, dynamic $image, dynamic $basicColorArray, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_SpriteIndexedAnimation_4($sprite, $image, $basicColorArray, $animationBehavior);
        $this->initFields_AdjustedSpriteIndexedAnimation();
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function paintFrame_4(dynamic $graphics, int $frame, int $x, int $y): void {
        $this->setFrame_1($frame);
        $this->sprite->setPosition_2(\JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
        parent::paint_1($graphics);
    }
    public function paintXY_3(dynamic $g, int $x, int $y): void {
        $this->sprite->setPosition_2(\JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
        parent::paint_1($g);
    }
    public function paint_1(dynamic $g): void {
        $this->sprite->setPosition_2($this->dx, $this->dy);
        parent::paint_1($g);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustedSpriteIndexedAnimation(): void {
    \org\allbinary\animation\image\sprite\AdjustedSpriteIndexedAnimation::jclinit();
}

