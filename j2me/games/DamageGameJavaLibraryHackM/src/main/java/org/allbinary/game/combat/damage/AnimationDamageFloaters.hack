// Generated Code Do Not Modify
namespace org\allbinary\game\combat\damage;

class AnimationDamageFloaters extends \org\allbinary\game\combat\damage\DamageFloaters {
    public dynamic $logUtil = null;
    public dynamic $layerInterface = null;
    public dynamic $animationInterfaceArray = null;
    public dynamic $circularIndexUtil = null;
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_AnimationDamageFloaters = false;

    public static function jclinit(): void {
        if (self::$jci_AnimationDamageFloaters) {
            return;
        }
        self::$jci_AnimationDamageFloaters = true;
    }

    public function initFields_AnimationDamageFloaters(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AnimationDamageFloaters_4(dynamic $layerInterface, dynamic $animationInterfaceArray, int $dx, int $dy): this {
        $this->jinit_DamageFloaters_0();
        $this->initFields_AnimationDamageFloaters();
        $this->animationInterfaceArray = $animationInterfaceArray;
        $index = \JR::i32(\JR::alen($this->animationInterfaceArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->animationInterfaceArray->a[$index]->setFrame_1(\JR::i32($this->animationInterfaceArray->a[$index]->getSize_0() - 1));
        }
        $this->layerInterface = $layerInterface;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::alen($this->animationInterfaceArray));
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function add_1(int $damage): void {
        $i = $this->circularIndexUtil->getIndex_0();
        $this->animationInterfaceArray->a[$i]->setFrame_1(0);
        $this->circularIndexUtil->next_0();
    }
    public function paint_1(dynamic $graphics): void {
        try {
            $viewPosition = $this->layerInterface->getViewPosition_0();
            $x = $viewPosition->getX_0();
            $y = $viewPosition->getY_0();
            $index = 0;
            for (; ($index < \JR::alen($this->animationInterfaceArray)); $index = \JR::i32($index + 1)) {
                $animationInterface = $this->animationInterfaceArray->a[$index];
                if (($animationInterface->getFrame_0() < \JR::i32($animationInterface->getAnimationSize_0() - 1))) {
                    $delta = \JR::i32($animationInterface->getFrame_0() * 20);
                    $animationInterface->paintXY_3($graphics, \JR::i32($x + $this->dx), \JR::i32(\JR::i32($y - $delta) + $this->dy));
                    $animationInterface->nextFrame_0();
                }
            }
        } catch (\Throwable $jxN72000) {
            $jcN72000 = \JR::caught($jxN72000);
            if (($jcN72000 is \java\lang\Exception)) {
                $e = $jcN72000;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $canvasStrings = \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $canvasStrings->PAINT, $e);
            } else {
                throw $jxN72000;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationDamageFloaters(): void {
    \org\allbinary\game\combat\damage\AnimationDamageFloaters::jclinit();
}

