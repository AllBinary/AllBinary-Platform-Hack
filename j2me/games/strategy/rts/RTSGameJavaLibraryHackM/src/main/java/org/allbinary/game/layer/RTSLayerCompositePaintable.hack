// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayerCompositePaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $upgradeCost = null;
    public dynamic $downGradeCost = null;
    public dynamic $UPGRADE = null;
    public dynamic $DOWNGRADE = null;
    public dynamic $upgradableRTSLayerHudPaintable = null;
    public static bool $jci_RTSLayerCompositePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerCompositePaintable) {
            return;
        }
        self::$jci_RTSLayerCompositePaintable = true;
    }

    public function initFields_RTSLayerCompositePaintable(): this {
        $this->upgradeCost = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->downGradeCost = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->UPGRADE = 'Up: $';
        $this->DOWNGRADE = 'Down: $-';
        return $this;
    }
    public function jinit_RTSLayerCompositePaintable_1(dynamic $upgradableRTSLayerHudPaintable): this {
        $this->jinit_Paintable_0();
        $this->initFields_RTSLayerCompositePaintable();
        $this->upgradableRTSLayerHudPaintable = $upgradableRTSLayerHudPaintable;
        return $this;
    }
    public function update_1(dynamic $rtsLayer): void {
        if ($rtsLayer->isUpgradeable_0()) {
            $this->setUpgradeCost_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->UPGRADE)->appendint_1(\JR::d2i($rtsLayer->getUpgradeCost_0()))->toString_0());
        } else {
            $this->setUpgradeCost_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        }
        if ($rtsLayer->isDowngradeable_0()) {
            $this->setDownGradeCost_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->DOWNGRADE)->appendint_1($rtsLayer->getDowngradeCost_0())->toString_0());
        } else {
            $this->setDownGradeCost_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        }
    }
    public function paint_1(dynamic $graphics): void {
        $graphics->drawString_4($this->getDownGradeCost_0(), $this->upgradableRTSLayerHudPaintable->textX, $this->upgradableRTSLayerHudPaintable->costY1, 0);
        $graphics->drawString_4($this->getUpgradeCost_0(), $this->upgradableRTSLayerHudPaintable->textX, $this->upgradableRTSLayerHudPaintable->costY, 0);
    }
    public function setUpgradeCost_1(dynamic $upgradeCost): void {
        $this->upgradeCost = $upgradeCost;
    }
    public function getUpgradeCost_0(): dynamic {
        return $this->upgradeCost;
    }
    public function setDownGradeCost_1(dynamic $downGradeCost): void {
        $this->downGradeCost = $downGradeCost;
    }
    public function getDownGradeCost_0(): dynamic {
        return $this->downGradeCost;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerCompositePaintable(): void {
    \org\allbinary\game\layer\RTSLayerCompositePaintable::jclinit();
}

