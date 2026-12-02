// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class SimpleCompositeShaderUpdater extends \org\allbinary\graphics\opengles\shader\CompositeShaderUpdater {
    public static bool $jci_SimpleCompositeShaderUpdater = false;

    public static function jclinit(): void {
        if (self::$jci_SimpleCompositeShaderUpdater) {
            return;
        }
        self::$jci_SimpleCompositeShaderUpdater = true;
    }

    public function initFields_SimpleCompositeShaderUpdater(): this {
        return $this;
    }
    public function jinit_SimpleCompositeShaderUpdater_4(dynamic $uniformBlockArray, dynamic $uniformArray, dynamic $attributeArray, dynamic $attributeHandleArray): this {
        $this->jinit_CompositeShaderUpdater_4($uniformBlockArray, $uniformArray, $attributeArray, $attributeHandleArray);
        $this->initFields_SimpleCompositeShaderUpdater();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleCompositeShaderUpdater(): void {
    \org\allbinary\graphics\opengles\shader\SimpleCompositeShaderUpdater::jclinit();
}

