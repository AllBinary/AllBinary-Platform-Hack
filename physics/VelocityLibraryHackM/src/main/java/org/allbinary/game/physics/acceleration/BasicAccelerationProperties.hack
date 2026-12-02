// Generated Code Do Not Modify
namespace org\allbinary\game\physics\acceleration;

class BasicAccelerationProperties extends \java\lang\Object_ {
    public int $forward = 0;
    public int $reverse = 0;
    public static bool $jci_BasicAccelerationProperties = false;

    public static function jclinit(): void {
        if (self::$jci_BasicAccelerationProperties) {
            return;
        }
        self::$jci_BasicAccelerationProperties = true;
    }

    public function initFields_BasicAccelerationProperties(): this {
        return $this;
    }
    public function jinit_BasicAccelerationProperties_2(int $forward, int $reverse): this {
        $this->jinit_Object_0();
        $this->initFields_BasicAccelerationProperties();
        $this->setForward_1($forward);
        $this->setReverse_1($reverse);
        return $this;
    }
    public function setReverse_1(int $reverse): void {
        $this->reverse = $reverse;
    }
    public function getReverse_0(): int {
        return $this->reverse;
    }
    public function setForward_1(int $forward): void {
        $this->forward = $forward;
    }
    public function getForward_0(): int {
        return $this->forward;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicAccelerationProperties(): void {
    \org\allbinary\game\physics\acceleration\BasicAccelerationProperties::jclinit();
}

