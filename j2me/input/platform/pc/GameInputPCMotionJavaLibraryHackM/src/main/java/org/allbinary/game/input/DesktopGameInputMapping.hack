// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class DesktopGameInputMapping extends \org\allbinary\game\input\PCGameInputMapping {
    public static bool $jci_DesktopGameInputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_DesktopGameInputMapping) {
            return;
        }
        self::$jci_DesktopGameInputMapping = true;
    }

    public function initFields_DesktopGameInputMapping(): this {
        return $this;
    }

    public function jinit_DesktopGameInputMapping_0(): this {
        $this->jinit_PCGameInputMapping_0();
        $this->initFields_DesktopGameInputMapping();
        return $this;
    }
    public function getDefault_0(): dynamic {
        return (new \org\allbinary\game\input\DesktopDefaultGameInputMapping())->jinit_DesktopDefaultGameInputMapping_0()->getInputMapping_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DesktopGameInputMapping(): void {
    \org\allbinary\game\input\DesktopGameInputMapping::jclinit();
}

