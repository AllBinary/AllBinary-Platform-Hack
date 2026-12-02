// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayerInfoPaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable {
    public dynamic $initUpdatePaintable = null;
    public static bool $jci_RTSLayerInfoPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerInfoPaintable) {
            return;
        }
        self::$jci_RTSLayerInfoPaintable = true;
    }

    public function initFields_RTSLayerInfoPaintable(): this {
        $this->initUpdatePaintable = \org\allbinary\graphics\paint\NullInitUpdatePaintable::getInstance_0();
        return $this;
    }
    public function jinit_RTSLayerInfoPaintable_0(): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_RTSLayerInfoPaintable();
        return $this;
    }
    public function update_0(): void {
        $this->initUpdatePaintable->update_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->initUpdatePaintable->paint_1($graphics);
    }
    public function updateRTSLayerInfoInit_1(dynamic $hudPaintable): void {
        $this->initUpdatePaintable = $hudPaintable;
    }
    public function updateRTSLayerInfoSelection_1(dynamic $hudPaintable): void {
        $hudPaintable->updateSelectionInfo_0();
        $this->initUpdatePaintable = $hudPaintable;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerInfoPaintable(): void {
    \org\allbinary\game\layer\RTSLayerInfoPaintable::jclinit();
}

