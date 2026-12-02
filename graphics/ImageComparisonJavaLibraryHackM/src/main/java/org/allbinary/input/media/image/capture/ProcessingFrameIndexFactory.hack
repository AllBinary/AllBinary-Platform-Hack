// Generated Code Do Not Modify
namespace org\allbinary\input\media\image\capture;

class ProcessingFrameIndexFactory extends \java\lang\Object_ {
    public static bool $jci_ProcessingFrameIndexFactory = false;
    public static int $currentFrame = 0;

    public static function jclinit(): void {
        if (self::$jci_ProcessingFrameIndexFactory) {
            return;
        }
        self::$jci_ProcessingFrameIndexFactory = true;
    }

    public function initFields_ProcessingFrameIndexFactory(): this {
        return $this;
    }
    public function jinit_ProcessingFrameIndexFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ProcessingFrameIndexFactory();
        return $this;
    }
    public static function next_0(): int {
        return (() ==> { $jt = self::$currentFrame; self::$currentFrame = ($jt + 1); return $jt; })();
    }
}

<<__DynamicallyCallable>>
function jclinit_ProcessingFrameIndexFactory(): void {
    \org\allbinary\input\media\image\capture\ProcessingFrameIndexFactory::jclinit();
}

