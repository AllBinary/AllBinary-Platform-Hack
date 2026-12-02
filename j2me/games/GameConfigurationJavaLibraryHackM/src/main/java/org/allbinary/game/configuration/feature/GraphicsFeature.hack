// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GraphicsFeature extends \org\allbinary\game\configuration\feature\Feature {
    public static bool $jci_GraphicsFeature = false;

    public static function jclinit(): void {
        if (self::$jci_GraphicsFeature) {
            return;
        }
        self::$jci_GraphicsFeature = true;
    }

    public function initFields_GraphicsFeature(): this {
        return $this;
    }
    public function jinit_GraphicsFeature_1(dynamic $name): this {
        $this->jinit_Feature_1($name);
        $this->initFields_GraphicsFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GraphicsFeature(): void {
    \org\allbinary\game\configuration\feature\GraphicsFeature::jclinit();
}

