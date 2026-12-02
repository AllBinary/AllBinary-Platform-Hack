// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class UpgradableWideRTSLayerPaintable extends \org\allbinary\game\layer\RTSLayerCompositePaintable {
    public dynamic $cost = null;
    public static bool $jci_UpgradableWideRTSLayerPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_UpgradableWideRTSLayerPaintable) {
            return;
        }
        self::$jci_UpgradableWideRTSLayerPaintable = true;
    }

    public function initFields_UpgradableWideRTSLayerPaintable(): this {
        $this->cost = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_UpgradableWideRTSLayerPaintable_1(dynamic $upgradableRTSLayerHudPaintable): this {
        $this->jinit_RTSLayerCompositePaintable_1($upgradableRTSLayerHudPaintable);
        $this->initFields_UpgradableWideRTSLayerPaintable();
        return $this;
    }
    public function update_1(dynamic $rtsLayer): void {
        parent::update_1($rtsLayer);
        $this->setCost_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->getUpgradeCost_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($this->getDownGradeCost_0())->toString_0());
    }
    public function paint_1(dynamic $graphics): void {
        $graphics->drawString_4($this->getCost_0(), $this->upgradableRTSLayerHudPaintable->textX, $this->upgradableRTSLayerHudPaintable->costY, 0);
    }
    public function setCost_1(dynamic $cost): void {
        $this->cost = $cost;
    }
    public function getCost_0(): dynamic {
        return $this->cost;
    }
}

<<__DynamicallyCallable>>
function jclinit_UpgradableWideRTSLayerPaintable(): void {
    \org\allbinary\game\layer\UpgradableWideRTSLayerPaintable::jclinit();
}

