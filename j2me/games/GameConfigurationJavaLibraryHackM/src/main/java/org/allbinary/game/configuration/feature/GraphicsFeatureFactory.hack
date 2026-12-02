// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GraphicsFeatureFactory extends \java\lang\Object_ {
    public dynamic $NONE = null;
    public dynamic $TRANSPARENT_IMAGE_CREATION = null;
    public dynamic $IMAGE_GRAPHICS = null;
    public dynamic $IMAGE_ROTATION_ON_THE_FLY = null;
    public dynamic $IMAGE_TO_ARRAY_GRAPHICS = null;
    public dynamic $SPRITE_QUARTER_ROTATION_GRAPHICS = null;
    public dynamic $SPRITE_FULL_GRAPHICS = null;
    public dynamic $VECTOR_GRAPHICS = null;
    public dynamic $VECTOR_TO_IMAGE_GRAPHICS = null;
    public static bool $jci_GraphicsFeatureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GraphicsFeatureFactory) {
            return;
        }
        self::$jci_GraphicsFeatureFactory = true;
        self::$instance = (new \org\allbinary\game\configuration\feature\GraphicsFeatureFactory())->jinit_GraphicsFeatureFactory_0();
    }

    public function initFields_GraphicsFeatureFactory(): this {
        $this->NONE = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING);
        $this->TRANSPARENT_IMAGE_CREATION = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('Transparent Image Creation');
        $this->IMAGE_GRAPHICS = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('Image Graphics');
        $this->IMAGE_ROTATION_ON_THE_FLY = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('Image Rotated On The Fly');
        $this->IMAGE_TO_ARRAY_GRAPHICS = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('Image To Array Graphics');
        $this->SPRITE_QUARTER_ROTATION_GRAPHICS = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('Sprite Quarter Rotation Graphics');
        $this->SPRITE_FULL_GRAPHICS = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('Sprite Full Rotation Graphics');
        $this->VECTOR_GRAPHICS = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('BasicArrayList Graphics');
        $this->VECTOR_TO_IMAGE_GRAPHICS = (new \org\allbinary\game\configuration\feature\GraphicsFeature())->jinit_GraphicsFeature_1('BasicArrayList To Image Graphics');
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GraphicsFeatureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GraphicsFeatureFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GraphicsFeatureFactory(): void {
    \org\allbinary\game\configuration\feature\GraphicsFeatureFactory::jclinit();
}

