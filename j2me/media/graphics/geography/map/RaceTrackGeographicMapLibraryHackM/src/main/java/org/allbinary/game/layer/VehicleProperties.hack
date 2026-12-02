// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class VehicleProperties extends \java\lang\Object_ {
    public dynamic $velocityProperties = null;
    public dynamic $vehicleFrictionProperties = null;
    public static bool $jci_VehicleProperties = false;

    public static function jclinit(): void {
        if (self::$jci_VehicleProperties) {
            return;
        }
        self::$jci_VehicleProperties = true;
    }

    public function initFields_VehicleProperties(): this {
        return $this;
    }
    public function jinit_VehicleProperties_2(dynamic $velocityProperties, dynamic $vehicleFrictionProperties): this {
        $this->jinit_Object_0();
        $this->initFields_VehicleProperties();
        $this->velocityProperties = $velocityProperties;
        $this->vehicleFrictionProperties = $vehicleFrictionProperties;
        return $this;
    }
    public function getVehicleFrictionProperties_0(): dynamic {
        return $this->vehicleFrictionProperties;
    }
    public function setVehicleFrictionProperties_1(dynamic $vehicleFrictionProperties): void {
        $this->vehicleFrictionProperties = $vehicleFrictionProperties;
    }
    public function getVelocityProperties_0(): dynamic {
        return $this->velocityProperties;
    }
}

<<__DynamicallyCallable>>
function jclinit_VehicleProperties(): void {
    \org\allbinary\game\layer\VehicleProperties::jclinit();
}

