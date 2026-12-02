// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class AnimationCompositePaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable {
    public dynamic $animationInterface = null;
    public static bool $jci_AnimationCompositePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_AnimationCompositePaintable) {
            return;
        }
        self::$jci_AnimationCompositePaintable = true;
    }

    public function initFields_AnimationCompositePaintable(): this {
        return $this;
    }
    public function jinit_AnimationCompositePaintable_1(dynamic $animationInterface): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_AnimationCompositePaintable();
        $this->animationInterface = $animationInterface;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->animationInterface->paintXY_3($graphics, 0, 0);
    }
    public function paintThreed_1(dynamic $graphics): void {
        $this->animationInterface->paintThreedXYZ_4($graphics, 0, 0, 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationCompositePaintable(): void {
    \org\allbinary\graphics\paint\AnimationCompositePaintable::jclinit();
}

