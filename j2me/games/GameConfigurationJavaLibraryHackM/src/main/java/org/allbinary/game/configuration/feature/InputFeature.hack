// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class InputFeature extends \org\allbinary\game\configuration\feature\Feature {
    public static bool $jci_InputFeature = false;

    public static function jclinit(): void {
        if (self::$jci_InputFeature) {
            return;
        }
        self::$jci_InputFeature = true;
    }

    public function initFields_InputFeature(): this {
        return $this;
    }
    public function jinit_InputFeature_1(dynamic $name): this {
        $this->jinit_Feature_1($name);
        $this->initFields_InputFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputFeature(): void {
    \org\allbinary\game\configuration\feature\InputFeature::jclinit();
}

