// Generated Code Do Not Modify
namespace org\allbinary\layer;

class LayerManagerNoDebug extends \org\allbinary\layer\LayerManagerLoggingBase {
    public static bool $jci_LayerManagerNoDebug = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerManagerNoDebug) {
            return;
        }
        self::$jci_LayerManagerNoDebug = true;
        self::$instance = (new \org\allbinary\layer\LayerManagerNoDebug())->jinit_LayerManagerNoDebug_0();
    }

    public function initFields_LayerManagerNoDebug(): this {
        return $this;
    }

    public function jinit_LayerManagerNoDebug_0(): this {
        $this->jinit_LayerManagerLoggingBase_0();
        $this->initFields_LayerManagerNoDebug();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerManagerNoDebug(): void {
    \org\allbinary\layer\LayerManagerNoDebug::jclinit();
}

