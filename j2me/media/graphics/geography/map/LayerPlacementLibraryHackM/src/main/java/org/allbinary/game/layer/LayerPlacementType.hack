// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class LayerPlacementType extends \java\lang\Object_ {
    public int $type = 0;
    public static bool $jci_LayerPlacementType = false;

    public static function jclinit(): void {
        if (self::$jci_LayerPlacementType) {
            return;
        }
        self::$jci_LayerPlacementType = true;
    }

    public function initFields_LayerPlacementType(): this {
        return $this;
    }
    public function jinit_LayerPlacementType_1(int $type): this {
        $this->jinit_Object_0();
        $this->initFields_LayerPlacementType();
        $this->type = $type;
        return $this;
    }
    public function getType_0(): int {
        return $this->type;
    }
    public function setType_1(int $type): void {
        $this->type = $type;
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerPlacementType(): void {
    \org\allbinary\game\layer\LayerPlacementType::jclinit();
}

