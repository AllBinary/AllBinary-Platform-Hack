// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class OpenGLBitmapConfig extends \java\lang\Object_ {
    public dynamic $bitmapConfig = null;
    public static bool $jci_OpenGLBitmapConfig = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLBitmapConfig) {
            return;
        }
        self::$jci_OpenGLBitmapConfig = true;
    }

    public function initFields_OpenGLBitmapConfig(): this {
        return $this;
    }
    public function jinit_OpenGLBitmapConfig_1(dynamic $bitmapConfig): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLBitmapConfig();
        $this->bitmapConfig = $bitmapConfig;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLBitmapConfig(): void {
    \org\allbinary\graphics\OpenGLBitmapConfig::jclinit();
}

