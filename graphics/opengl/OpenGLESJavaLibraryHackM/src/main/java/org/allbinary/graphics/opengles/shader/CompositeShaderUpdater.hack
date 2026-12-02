// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class CompositeShaderUpdater extends \org\allbinary\graphics\opengles\shader\ShaderUpdater {
    public dynamic $commonSeps = null;
    public dynamic $shaderStrings = null;
    public dynamic $uniformBlockHandleArray = null;
    public dynamic $uniformBlockArray = null;
    public dynamic $uniformHandleArray = null;
    public dynamic $uniformArray = null;
    public dynamic $attributeHandleArray = null;
    public dynamic $attributeArray = null;
    public static bool $jci_CompositeShaderUpdater = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_CompositeShaderUpdater) {
            return;
        }
        self::$jci_CompositeShaderUpdater = true;
        self::$instanceC = (new \org\allbinary\graphics\opengles\shader\CompositeShaderUpdater())->jinit_CompositeShaderUpdater_4(\org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0(), \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0(), \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0(), \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY);
    }

    public function initFields_CompositeShaderUpdater(): this {
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->shaderStrings = \org\allbinary\graphics\opengles\shader\ShaderStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function jinit_CompositeShaderUpdater_4(dynamic $uniformBlockArray, dynamic $uniformArray, dynamic $attributeArray, dynamic $attributeHandleArray): this {
        $this->jinit_ShaderUpdater_0();
        $this->initFields_CompositeShaderUpdater();
        $this->uniformBlockArray = $uniformBlockArray;
        $this->uniformBlockHandleArray = \JR::newArray(\JR::alen($this->uniformBlockArray), 0);
        $this->uniformArray = $uniformArray;
        $this->uniformHandleArray = \JR::newArray(\JR::alen($this->uniformArray), 0);
        $this->attributeArray = $attributeArray;
        $this->attributeHandleArray = $attributeHandleArray;
        return $this;
    }
    public function onSurfaceCreated_3(dynamic $gl, dynamic $eglConfig, int $programHandle): void {
    }
    public function onSurfaceDestroyed_1(dynamic $gl): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CompositeShaderUpdater(): void {
    \org\allbinary\graphics\opengles\shader\CompositeShaderUpdater::jclinit();
}

