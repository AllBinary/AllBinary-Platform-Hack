// Generated Code Do Not Modify
namespace org\allbinary\android\view;

class AllBinaryRenderer extends \java\lang\Object_ {
    public static bool $jci_AllBinaryRenderer = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryRenderer) {
            return;
        }
        self::$jci_AllBinaryRenderer = true;
        self::$instance = (new \org\allbinary\android\view\AllBinaryRenderer())->jinit_AllBinaryRenderer_0();
    }

    public function initFields_AllBinaryRenderer(): this {
        return $this;
    }

    public function jinit_AllBinaryRenderer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryRenderer();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setRunnable_1(dynamic $runnable): void {
    }
    public function clearRunnable_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryRenderer(): void {
    \org\allbinary\android\view\AllBinaryRenderer::jclinit();
}

