// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class RenderQualityStrings extends \java\lang\Object_ {
    public dynamic $JOGL = null;
    public dynamic $DETAIL = null;
    public dynamic $CAMERA_BACK = null;
    public dynamic $CAR_GLOW = null;
    public dynamic $SAMPLER = null;
    public dynamic $LIGHT_POSITION = null;
    public dynamic $LIGHT_COLOR = null;
    public dynamic $CAMERA_POSITION = null;
    public dynamic $DIMENSION_SEPARATOR = null;
    public dynamic $BEGIN_METHOD = null;
    public dynamic $LINKED_PROGRAM = null;
    public dynamic $SHADER_LABEL = null;
    public dynamic $CREATE_METHOD = null;
    public dynamic $LINK_FAILURE = null;
    public dynamic $ES3_REQUIRED = null;
    public dynamic $LEGACY_CACHED = null;
    public dynamic $AUTOMATIC_METHOD = null;
    public static bool $jci_RenderQualityStrings = false;
    public static dynamic $INSTANCE = null;

    public static function jclinit(): void {
        if (self::$jci_RenderQualityStrings) {
            return;
        }
        self::$jci_RenderQualityStrings = true;
        self::$INSTANCE = (new \org\allbinary\graphics\opengles\RenderQualityStrings())->jinit_RenderQualityStrings_0();
    }

    public function initFields_RenderQualityStrings(): this {
        $this->JOGL = 'JOGL';
        $this->DETAIL = 'detail';
        $this->CAMERA_BACK = 'cameraBack';
        $this->CAR_GLOW = 'carGlow';
        $this->SAMPLER = 'myTexture';
        $this->LIGHT_POSITION = 'lightPos';
        $this->LIGHT_COLOR = 'lightColor';
        $this->CAMERA_POSITION = 'cameraPos';
        $this->DIMENSION_SEPARATOR = 'x';
        $this->BEGIN_METHOD = 'begin';
        $this->LINKED_PROGRAM = ' linked=true program=';
        $this->SHADER_LABEL = ' shader=';
        $this->CREATE_METHOD = 'create';
        $this->LINK_FAILURE = 'Failed to link ';
        $this->ES3_REQUIRED = 'Expected an ES 3 context, got major version ';
        $this->LEGACY_CACHED = ' quality=Legacy cached=true';
        $this->AUTOMATIC_METHOD = 'automatic';
        return $this;
    }
    public function jinit_RenderQualityStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RenderQualityStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$INSTANCE;
    }
}

<<__DynamicallyCallable>>
function jclinit_RenderQualityStrings(): void {
    \org\allbinary\graphics\opengles\RenderQualityStrings::jclinit();
}

