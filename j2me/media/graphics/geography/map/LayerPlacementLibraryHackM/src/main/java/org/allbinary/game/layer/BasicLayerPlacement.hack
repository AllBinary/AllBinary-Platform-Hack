// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class BasicLayerPlacement extends \java\lang\Object_ {
    public dynamic $layerType = null;
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_BasicLayerPlacement = false;

    public static function jclinit(): void {
        if (self::$jci_BasicLayerPlacement) {
            return;
        }
        self::$jci_BasicLayerPlacement = true;
    }

    public function initFields_BasicLayerPlacement(): this {
        return $this;
    }
    public function jinit_BasicLayerPlacement_3(dynamic $layerType, int $width, int $height): this {
        $this->jinit_Object_0();
        $this->initFields_BasicLayerPlacement();
        $this->layerType = $layerType;
        $this->width = $width;
        $this->height = $height;
        return $this;
    }
    public function getWidth_0(): int {
        return $this->width;
    }
    public function getHeight_0(): int {
        return $this->height;
    }
    public function getLayerType_0(): dynamic {
        return $this->layerType;
    }
    public function setLayerType_1(dynamic $layerType): void {
        $this->layerType = $layerType;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicLayerPlacement(): void {
    \org\allbinary\game\layer\BasicLayerPlacement::jclinit();
}

