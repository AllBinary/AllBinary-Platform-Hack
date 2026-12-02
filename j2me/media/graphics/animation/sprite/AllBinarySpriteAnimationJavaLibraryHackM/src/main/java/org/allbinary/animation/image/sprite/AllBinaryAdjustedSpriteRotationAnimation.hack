// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class AllBinaryAdjustedSpriteRotationAnimation extends \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimation {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AllBinaryAdjustedSpriteRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryAdjustedSpriteRotationAnimation) {
            return;
        }
        self::$jci_AllBinaryAdjustedSpriteRotationAnimation = true;
    }

    public function initFields_AllBinaryAdjustedSpriteRotationAnimation(): this {
        return $this;
    }
    public function jinit_AllBinaryAdjustedSpriteRotationAnimation_5(dynamic $sprite, dynamic $image, int $dx, int $dy, dynamic $animationBehavior): this {
        $this->jinit_AllBinarySpriteRotationAnimation_3($sprite, $image, $animationBehavior);
        $this->initFields_AllBinaryAdjustedSpriteRotationAnimation();
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function paintXY_3(dynamic $g, int $x, int $y): void {
        $this->sprite->setPosition_2(\JR::i32($x + $this->dx), \JR::i32($y + $this->dy));
        $this->paint_1($g);
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryAdjustedSpriteRotationAnimation(): void {
    \org\allbinary\animation\image\sprite\AllBinaryAdjustedSpriteRotationAnimation::jclinit();
}

