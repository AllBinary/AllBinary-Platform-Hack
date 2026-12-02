// Generated Code Do Not Modify
namespace org\platform\opengl;

class OpenGLGLU extends \java\lang\Object_ {
    public static bool $jci_OpenGLGLU = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLGLU) {
            return;
        }
        self::$jci_OpenGLGLU = true;
        self::$instance = (new \org\platform\opengl\OpenGLGLU())->jinit_OpenGLGLU_0();
    }

    public function initFields_OpenGLGLU(): this {
        return $this;
    }

    public function jinit_OpenGLGLU_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLGLU();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function gluLookAt_10(dynamic $gl, num $eyeX, num $eyeY, num $eyeZ, num $centerX, num $centerY, num $centerZ, num $upX, num $upY, num $upZ): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function gluProject_12(dynamic $gl, num $objX, num $objY, num $objZ, dynamic $model, int $modelOffset, dynamic $project, int $projectOffset, dynamic $view, int $viewOffset, dynamic $win, int $winOffset): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function gluUnProject_12(dynamic $gl, num $winX, num $winY, num $winZ, dynamic $model, int $modelOffset, dynamic $project, int $projectOffset, dynamic $view, int $viewOffset, dynamic $obj, int $objOffset): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function glFrustumf_7(dynamic $gl, num $lt, num $rt, num $btm, num $top, num $zNear, num $zFar): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLGLU(): void {
    \org\platform\opengl\OpenGLGLU::jclinit();
}

