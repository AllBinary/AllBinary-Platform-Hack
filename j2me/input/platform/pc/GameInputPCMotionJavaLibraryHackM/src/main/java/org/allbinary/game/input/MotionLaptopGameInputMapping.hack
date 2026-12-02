// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class MotionLaptopGameInputMapping extends \org\allbinary\game\input\PCGameInputMapping {
    public static bool $jci_MotionLaptopGameInputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_MotionLaptopGameInputMapping) {
            return;
        }
        self::$jci_MotionLaptopGameInputMapping = true;
    }

    public function initFields_MotionLaptopGameInputMapping(): this {
        return $this;
    }

    public function jinit_MotionLaptopGameInputMapping_0(): this {
        $this->jinit_PCGameInputMapping_0();
        $this->initFields_MotionLaptopGameInputMapping();
        return $this;
    }
    public function getDefault_0(): dynamic {
        return (new \org\allbinary\game\input\MotionLaptopDefaultGameInputMapping())->jinit_MotionLaptopDefaultGameInputMapping_0()->getInputMapping_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionLaptopGameInputMapping(): void {
    \org\allbinary\game\input\MotionLaptopGameInputMapping::jclinit();
}

