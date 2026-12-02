// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class VehicleFrictionProperties extends \org\allbinary\game\physics\FrictionProperties {
    public int $TIRE_FRICTION_NOMINATOR = 0;
    public int $BRAKE_FRICTION_NOMINATOR = 0;
    public int $AIR_FRICTION_NOMINATOR = 0;
    public int $CRASH_FRICTION_NOMINATOR = 0;
    public static bool $jci_VehicleFrictionProperties = false;

    public static function jclinit(): void {
        if (self::$jci_VehicleFrictionProperties) {
            return;
        }
        self::$jci_VehicleFrictionProperties = true;
    }

    public function initFields_VehicleFrictionProperties(): this {
        return $this;
    }
    public function jinit_VehicleFrictionProperties_4(int $tireFriction, int $brakeFriction, int $airFriction, int $crashFriction): this {
        $this->jinit_FrictionProperties_0();
        $this->initFields_VehicleFrictionProperties();
        $this->TIRE_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $tireFriction);
        $this->BRAKE_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $brakeFriction);
        $this->AIR_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $airFriction);
        $this->CRASH_FRICTION_NOMINATOR = \JR::i32(\org\allbinary\game\physics\friction\FrictionData::getFrictionDenominator_0() - $crashFriction);
        return $this;
    }
    public function getTireFrictionNominator_0(): int {
        return $this->TIRE_FRICTION_NOMINATOR;
    }
    public function getBrakeFrictionNominator_0(): int {
        return $this->BRAKE_FRICTION_NOMINATOR;
    }
    public function getAirFrictionNominator_0(): int {
        return $this->AIR_FRICTION_NOMINATOR;
    }
    public function getCrashFrictionNominator_0(): int {
        return $this->CRASH_FRICTION_NOMINATOR;
    }
}

<<__DynamicallyCallable>>
function jclinit_VehicleFrictionProperties(): void {
    \org\allbinary\game\layer\VehicleFrictionProperties::jclinit();
}

