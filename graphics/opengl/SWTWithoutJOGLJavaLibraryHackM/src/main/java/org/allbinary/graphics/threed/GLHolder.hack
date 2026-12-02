// Generated Code Do Not Modify
namespace org\allbinary\graphics\threed;

class GLHolder extends \java\lang\Object_ {
    public bool $isCreated = false;
    public static bool $jci_GLHolder = false;

    public static function jclinit(): void {
        if (self::$jci_GLHolder) {
            return;
        }
        self::$jci_GLHolder = true;
    }

    public function initFields_GLHolder(): this {
        $this->isCreated = true;
        return $this;
    }
    public function jinit_GLHolder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GLHolder();
        return $this;
    }
    public function runOnSurfaceCreated_1(dynamic $renderer): void {
    }
    public function runOnSurfaceChanged_3(dynamic $renderer, int $width, int $height): void {
    }
    public function run_1(dynamic $renderer): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_GLHolder(): void {
    \org\allbinary\graphics\threed\GLHolder::jclinit();
}

