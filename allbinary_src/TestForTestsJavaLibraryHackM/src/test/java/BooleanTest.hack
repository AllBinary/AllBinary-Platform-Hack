// Generated Code Do Not Modify

class BooleanTest extends \java\lang\Object_ {
    public static bool $jci_BooleanTest = false;

    public static function jclinit(): void {
        if (self::$jci_BooleanTest) {
            return;
        }
        self::$jci_BooleanTest = true;
    }

    public function initFields_BooleanTest(): this {
        return $this;
    }

    public function jinit_BooleanTest_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BooleanTest();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BooleanTest(): void {
    \BooleanTest::jclinit();
}

