// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ResizableListenerHandler extends \java\lang\Object_ {
    public static bool $jci_ResizableListenerHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ResizableListenerHandler) {
            return;
        }
        self::$jci_ResizableListenerHandler = true;
        self::$instance = (new \org\allbinary\graphics\ResizableListenerHandler())->jinit_ResizableListenerHandler_0();
    }

    public function initFields_ResizableListenerHandler(): this {
        return $this;
    }

    public function jinit_ResizableListenerHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ResizableListenerHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setListener_1(dynamic $resizableListenerInterface): void {
    }
    public function fire_1(bool $isFullScreen): void {
    }
    public function fireEvent_1(bool $value): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ResizableListenerHandler(): void {
    \org\allbinary\graphics\ResizableListenerHandler::jclinit();
}

