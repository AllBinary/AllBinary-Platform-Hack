// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class SensorFeature extends \org\allbinary\game\configuration\feature\Feature {
    public static bool $jci_SensorFeature = false;

    public static function jclinit(): void {
        if (self::$jci_SensorFeature) {
            return;
        }
        self::$jci_SensorFeature = true;
    }

    public function initFields_SensorFeature(): this {
        return $this;
    }
    public function jinit_SensorFeature_1(dynamic $name): this {
        $this->jinit_Feature_1($name);
        $this->initFields_SensorFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SensorFeature(): void {
    \org\allbinary\game\configuration\feature\SensorFeature::jclinit();
}

