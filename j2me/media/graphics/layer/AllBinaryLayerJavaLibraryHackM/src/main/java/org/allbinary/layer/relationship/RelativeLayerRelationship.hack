// Generated Code Do Not Modify
namespace org\allbinary\layer\relationship;

class RelativeLayerRelationship extends \org\allbinary\graphics\RelativeRelationship {
    public dynamic $layer = null;
    public static bool $jci_RelativeLayerRelationship = false;

    public static function jclinit(): void {
        if (self::$jci_RelativeLayerRelationship) {
            return;
        }
        self::$jci_RelativeLayerRelationship = true;
    }

    public function initFields_RelativeLayerRelationship(): this {
        $this->layer = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        return $this;
    }
    public function jinit_RelativeLayerRelationship_3(dynamic $layer, dynamic $point, dynamic $typesAllowedList): this {
        $this->jinit_RelativeRelationship_2($point, $typesAllowedList);
        $this->initFields_RelativeLayerRelationship();
        $this->layer = $layer;
        return $this;
    }
    public function getX_0(): int {
        return \JR::arith('PLUS', $this->layer->getXP_0(), parent::getX_0());
    }
    public function getY_0(): int {
        return \JR::arith('PLUS', $this->layer->getYP_0(), parent::getY_0());
    }
    public function getZ_0(): int {
        return \JR::arith('PLUS', $this->layer->getZP_0(), parent::getZ_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_RelativeLayerRelationship(): void {
    \org\allbinary\layer\relationship\RelativeLayerRelationship::jclinit();
}

