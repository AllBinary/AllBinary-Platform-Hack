// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GameFeature extends \org\allbinary\game\configuration\feature\Feature {
    public static bool $jci_GameFeature = false;

    public static function jclinit(): void {
        if (self::$jci_GameFeature) {
            return;
        }
        self::$jci_GameFeature = true;
    }

    public function initFields_GameFeature(): this {
        return $this;
    }
    public function jinit_GameFeature_1(dynamic $name): this {
        $this->jinit_Feature_1($name);
        $this->initFields_GameFeature();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeature(): void {
    \org\allbinary\game\configuration\feature\GameFeature::jclinit();
}

