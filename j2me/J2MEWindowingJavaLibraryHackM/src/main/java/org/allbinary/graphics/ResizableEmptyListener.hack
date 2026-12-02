// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ResizableEmptyListener extends \java\lang\Object_ implements \org\allbinary\graphics\ResizableListenerInterface {
    public static bool $jci_ResizableEmptyListener = false;

    public static function jclinit(): void {
        if (self::$jci_ResizableEmptyListener) {
            return;
        }
        self::$jci_ResizableEmptyListener = true;
    }

    public function initFields_ResizableEmptyListener(): this {
        return $this;
    }

    public function jinit_ResizableEmptyListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ResizableEmptyListener();
        return $this;
    }
    public function onResizable_1(bool $isResizable): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ResizableEmptyListener(): void {
    \org\allbinary\graphics\ResizableEmptyListener::jclinit();
}

