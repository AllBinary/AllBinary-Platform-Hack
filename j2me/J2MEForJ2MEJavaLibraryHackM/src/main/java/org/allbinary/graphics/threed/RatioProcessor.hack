// Generated Code Do Not Modify
namespace org\allbinary\graphics\threed;

class RatioProcessor extends \java\lang\Object_ {
    public static bool $jci_RatioProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_RatioProcessor) {
            return;
        }
        self::$jci_RatioProcessor = true;
    }

    public function initFields_RatioProcessor(): this {
        return $this;
    }

    public function jinit_RatioProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RatioProcessor();
        return $this;
    }
    public function setCustom_3(int $width, int $height, num $ratio): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_RatioProcessor(): void {
    \org\allbinary\graphics\threed\RatioProcessor::jclinit();
}

