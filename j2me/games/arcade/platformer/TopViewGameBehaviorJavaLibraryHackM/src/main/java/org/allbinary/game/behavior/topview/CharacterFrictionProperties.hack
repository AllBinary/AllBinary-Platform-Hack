// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview;

class CharacterFrictionProperties extends \org\allbinary\game\physics\FrictionProperties {
    public int $WATER_FRICTION_NOMINATOR = 0;
    public int $AIR_FRICTION_NOMINATOR = 0;
    public int $COLLISION_FRICTION_NOMINATOR = 0;
    public static bool $jci_CharacterFrictionProperties = false;

    public static function jclinit(): void {
        if (self::$jci_CharacterFrictionProperties) {
            return;
        }
        self::$jci_CharacterFrictionProperties = true;
    }

    public function initFields_CharacterFrictionProperties(): this {
        return $this;
    }
    public function jinit_CharacterFrictionProperties_3(int $airFriction, int $waterFriction, int $collisionFriction): this {
        $this->jinit_FrictionProperties_0();
        $this->initFields_CharacterFrictionProperties();
        $this->AIR_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $airFriction);
        $this->COLLISION_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $collisionFriction);
        $this->WATER_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $waterFriction);
        return $this;
    }
    public function getWATER_FRICTION_NOMINATOR_0(): int {
        return $this->WATER_FRICTION_NOMINATOR;
    }
    public function getAIR_FRICTION_NOMINATOR_0(): int {
        return $this->AIR_FRICTION_NOMINATOR;
    }
    public function getCOLLISION_FRICTION_NOMINATOR_0(): int {
        return $this->COLLISION_FRICTION_NOMINATOR;
    }
}

<<__DynamicallyCallable>>
function jclinit_CharacterFrictionProperties(): void {
    \org\allbinary\game\behavior\topview\CharacterFrictionProperties::jclinit();
}

