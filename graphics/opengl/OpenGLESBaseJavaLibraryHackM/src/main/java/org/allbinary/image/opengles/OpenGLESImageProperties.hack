// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImageProperties extends \java\lang\Object_ {
    public int $textureID = 0;
    public num $scaleX = 0.0;
    public num $scaleY = 0.0;
    public num $scaleX2 = 0.0;
    public num $scaleY2 = 0.0;
    public int $angle = 0;
    public num $redf = 0.0;
    public num $greenf = 0.0;
    public num $bluef = 0.0;
    public num $alphaf = 0.0;
    public static bool $jci_OpenGLESImageProperties = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESImageProperties) {
            return;
        }
        self::$jci_OpenGLESImageProperties = true;
    }

    public function initFields_OpenGLESImageProperties(): this {
        $this->textureID = -1;
        $this->scaleX = \JR::f32(1.0);
        $this->scaleY = \JR::f32(1.0);
        $this->scaleX2 = \JR::f32(1.0);
        $this->scaleY2 = \JR::f32(1.0);
        $this->redf = \JR::f32(1.0);
        $this->greenf = \JR::f32(1.0);
        $this->bluef = \JR::f32(1.0);
        $this->alphaf = \JR::f32(1.0);
        return $this;
    }

    public function jinit_OpenGLESImageProperties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESImageProperties();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImageProperties(): void {
    \org\allbinary\image\opengles\OpenGLESImageProperties::jclinit();
}

