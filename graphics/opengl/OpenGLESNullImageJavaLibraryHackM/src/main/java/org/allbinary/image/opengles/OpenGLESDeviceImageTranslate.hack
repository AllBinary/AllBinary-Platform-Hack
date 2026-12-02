// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESDeviceImageTranslate extends \org\allbinary\image\opengles\OpenGLESImageTranslate {
    public num $translateX = 0.0;
    public num $translateY = 0.0;
    public num $translateX2 = 0.0;
    public num $translateY2 = 0.0;
    public static bool $jci_OpenGLESDeviceImageTranslate = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESDeviceImageTranslate) {
            return;
        }
        self::$jci_OpenGLESDeviceImageTranslate = true;
    }

    public function initFields_OpenGLESDeviceImageTranslate(): this {
        $this->translateX = \JR::f32(0.0);
        $this->translateY = \JR::f32(0.0);
        $this->translateX2 = \JR::f32(0.0);
        $this->translateY2 = \JR::f32(0.0);
        return $this;
    }

    public function jinit_OpenGLESDeviceImageTranslate_0(): this {
        $this->jinit_OpenGLESImageTranslate_0();
        $this->initFields_OpenGLESDeviceImageTranslate();
        return $this;
    }
    public function translate_4(dynamic $gl, dynamic $openGLESImage, num $x, num $y): void {
        $openGLESImage->imageProcessor->translate_3($gl, \JR::f32($this->translateX + (\JR::f32($openGLESImage->openGLESImageProperties->scaleX * $x))), \JR::f32($this->translateY + (\JR::f32($openGLESImage->openGLESImageProperties->scaleY * $y))));
    }
    public function translate2_2(dynamic $gl, dynamic $openGLESImage): void {
        $openGLESImage->imageProcessor->translate_3($gl, $this->translateX2, $this->translateY2);
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESDeviceImageTranslate(): void {
    \org\allbinary\image\opengles\OpenGLESDeviceImageTranslate::jclinit();
}

