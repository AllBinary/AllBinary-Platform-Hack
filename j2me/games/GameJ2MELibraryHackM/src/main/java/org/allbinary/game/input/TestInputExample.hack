// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class TestInputExample extends \java\lang\Object_ implements \org\allbinary\game\input\TestInputInterface {
    public int $testValue = 0;
    public static bool $jci_TestInputExample = false;

    public static function jclinit(): void {
        if (self::$jci_TestInputExample) {
            return;
        }
        self::$jci_TestInputExample = true;
    }

    public function initFields_TestInputExample(): this {
        return $this;
    }

    public function jinit_TestInputExample_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TestInputExample();
        return $this;
    }
    public function up_0(): void {
    }
    public function down_0(): void {
    }
    public function left_0(): void {
        $this->testValue = \JR::i32($this->testValue + 1);
    }
    public function right_0(): void {
        $this->testValue = \JR::i32($this->testValue - 1);
    }
    public function strafeLeft_0(): void {
    }
    public function strafeRight_0(): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_TestInputExample(): void {
    \org\allbinary\game\input\TestInputExample::jclinit();
}

