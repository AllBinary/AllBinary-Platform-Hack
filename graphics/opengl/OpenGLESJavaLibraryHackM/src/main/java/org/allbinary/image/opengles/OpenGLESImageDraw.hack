// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESImageDraw extends \java\lang\Object_ {
    public static bool $jci_OpenGLESImageDraw = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESImageDraw) {
            return;
        }
        self::$jci_OpenGLESImageDraw = true;
        self::$instance = (new \org\allbinary\image\opengles\OpenGLESImageDraw())->jinit_OpenGLESImageDraw_0();
    }

    public function initFields_OpenGLESImageDraw(): this {
        return $this;
    }

    public function jinit_OpenGLESImageDraw_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESImageDraw();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function drawRegion_9(dynamic $gl, int $viewHeight, num $x_src, num $y_src, num $width, num $height, int $x, int $y, int $z): void {
    }
    public function draw_4(dynamic $gl, int $x, int $y, int $z): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESImageDraw(): void {
    \org\allbinary\image\opengles\OpenGLESImageDraw::jclinit();
}

