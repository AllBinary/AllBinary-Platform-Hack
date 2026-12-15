// Generated Code Do Not Modify
namespace org\allbinary\graphics\threed;

class SWTJOGLProcessor extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $glHolder = null;
    public static bool $jci_SWTJOGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SWTJOGLProcessor) {
            return;
        }
        self::$jci_SWTJOGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\threed\SWTJOGLProcessor())->jinit_SWTJOGLProcessor_0();
    }

    public function initFields_SWTJOGLProcessor(): this {
        $this->glHolder = (new \org\allbinary\graphics\threed\SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1())->jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0();
        return $this;
    }

    public function jinit_SWTJOGLProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SWTJOGLProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_2(dynamic $display, dynamic $comp): void {
    }
    public function isHolderCreated_0(): bool {
        return $this->glHolder->isCreated;
    }
    public function setRenderer_1(dynamic $renderer): void {
    }
    public function isJOGL_0(): bool {
        return false;
    }
    public function createSurface_0(): void {
    }
    public function onSurfaceCreated_0(): void {
    }
    public function onSurfaceChangedForEvent_1(dynamic $event): void {
    }
    public function onSurfaceChanged_0(): void {
    }
    public function onSurfaceChangedWH_2(int $width, int $height): void {
    }
    public function addListener_0(): void {
    }
    public function addListeners_1(dynamic $midlet): void {
    }
    public function run_0(): void {
    }
    public function clear_0(): void {
    }
    public function setCustom_3(int $width, int $height, num $ratio): void {
    }
    public function setRatioProcessor_1(dynamic $ratioProcessor): void {
    }
    public function charWidth_2(dynamic $font, int $ch): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function charsWidth_4(dynamic $font, dynamic $ch, int $offset, int $length): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function stringWidth_2(dynamic $font, dynamic $str): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function substringWidth_4(dynamic $font, dynamic $str, int $offset, int $len): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

class SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 extends \org\allbinary\graphics\threed\GLHolder {
    public static bool $jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 = false;

    public static function jclinit(): void {
        if (self::$jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1) {
            return;
        }
        self::$jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 = true;
    }

    public function initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1(): this {
        return $this;
    }
        public function jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0(): this {
            $this->jinit_GLHolder_0();
            $this->initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1();
            return $this;
        }
        public function run_1_Any(dynamic $renderer): void {
        }
    public function run_1_AllBinaryRendererBase2(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'run_1_AllBinaryRendererBase2'))->invoke($this, $a1);
    }
    public function run_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'AllBinaryRendererBase2') || $a1 === null)) {
            $this->run_1_AllBinaryRendererBase2($a1); return;
        }
        $this->run_1_Any($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_SWTJOGLProcessor(): void {
    \org\allbinary\graphics\threed\SWTJOGLProcessor::jclinit();
    \org\allbinary\graphics\threed\SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1::jclinit();
}

