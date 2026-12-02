// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class DemoSetup extends \java\lang\Object_ {
    public static bool $jci_DemoSetup = false;

    public static function jclinit(): void {
        if (self::$jci_DemoSetup) {
            return;
        }
        self::$jci_DemoSetup = true;
    }

    public function initFields_DemoSetup(): this {
        return $this;
    }

    public function jinit_DemoSetup_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DemoSetup();
        return $this;
    }
    public function init_1(dynamic $gameMidlet): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoSetup(): void {
    \org\allbinary\game\midlet\DemoSetup::jclinit();
}

