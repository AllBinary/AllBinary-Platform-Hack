// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class LurchRotationAI extends \org\allbinary\game\ag\ai\tactical\LurchAI {
    public dynamic $rotationAnimationInterface = null;
    public static bool $jci_LurchRotationAI = false;

    public static function jclinit(): void {
        if (self::$jci_LurchRotationAI) {
            return;
        }
        self::$jci_LurchRotationAI = true;
    }

    public function initFields_LurchRotationAI(): this {
        return $this;
    }
    public function jinit_LurchRotationAI_2(dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_LurchAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_LurchRotationAI();
        $rotationAnimationInterfaceCompositeInterface = $this->getOwnerLayerInterface_0();
        $this->rotationAnimationInterface = $rotationAnimationInterfaceCompositeInterface->getRotationAnimationInterface_0();
        $this->update_0();
        return $this;
    }
    public function reverse_0(): void {
        parent::reverse_0();
        $this->update_0();
    }
    public function update_0(): void {
        if (($this->currentRelativeAngle == 0)) {
            $rotationAnimationInterface = $this->rotationAnimationInterface;
            $angleIncrementInfo = $rotationAnimationInterface->getAngleInfoP_0()->getAngleIncrementInfo_0();
            $rotationAnimationInterfaceCompositeInterface = $this->getOwnerLayerInterface_0();
            $rotationAnimationInterfaceCompositeInterface->setFrame_1(\JV::intValue_0($angleIncrementInfo->RIGHT_FRAME));
        } else if (($this->currentRelativeAngle == 180)) {
            $rotationAnimationInterface = $this->rotationAnimationInterface;
            $angleIncrementInfo = $rotationAnimationInterface->getAngleInfoP_0()->getAngleIncrementInfo_0();
            $rotationAnimationInterfaceCompositeInterface = $this->getOwnerLayerInterface_0();
            $rotationAnimationInterfaceCompositeInterface->setFrame_1(\JV::intValue_0($angleIncrementInfo->LEFT_FRAME));
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LurchRotationAI(): void {
    \org\allbinary\game\ag\ai\LurchRotationAI::jclinit();
}

