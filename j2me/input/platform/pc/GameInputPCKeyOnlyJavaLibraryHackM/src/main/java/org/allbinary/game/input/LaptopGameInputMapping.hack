// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class LaptopGameInputMapping extends \org\allbinary\game\input\PCGameInputMapping {
    public static bool $jci_LaptopGameInputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_LaptopGameInputMapping) {
            return;
        }
        self::$jci_LaptopGameInputMapping = true;
    }

    public function initFields_LaptopGameInputMapping(): this {
        return $this;
    }

    public function jinit_LaptopGameInputMapping_0(): this {
        $this->jinit_PCGameInputMapping_0();
        $this->initFields_LaptopGameInputMapping();
        return $this;
    }
    public function getDefault_0(): dynamic {
        return (new \org\allbinary\game\input\LaptopDefaultGameInputMapping())->jinit_LaptopDefaultGameInputMapping_0()->getInputMapping_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LaptopGameInputMapping(): void {
    \org\allbinary\game\input\LaptopGameInputMapping::jclinit();
}

