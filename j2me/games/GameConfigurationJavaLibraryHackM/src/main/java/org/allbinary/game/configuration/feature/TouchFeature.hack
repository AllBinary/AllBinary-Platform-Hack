// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class TouchFeature extends \org\allbinary\game\configuration\feature\Feature {
    public static bool $jci_TouchFeature = false;

    public static function jclinit(): void {
        if (self::$jci_TouchFeature) {
            return;
        }
        self::$jci_TouchFeature = true;
    }

    public function initFields_TouchFeature(): this {
        return $this;
    }
    public function jinit_TouchFeature_1(dynamic $name): this {
        $this->jinit_Feature_1($name);
        $this->initFields_TouchFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchFeature(): void {
    \org\allbinary\game\configuration\feature\TouchFeature::jclinit();
}

