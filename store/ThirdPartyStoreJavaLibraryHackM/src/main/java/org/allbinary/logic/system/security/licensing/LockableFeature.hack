// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LockableFeature extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_LockableFeature = false;

    public static function jclinit(): void {
        if (self::$jci_LockableFeature) {
            return;
        }
        self::$jci_LockableFeature = true;
    }

    public function initFields_LockableFeature(): this {
        return $this;
    }
    public function jinit_LockableFeature_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_LockableFeature();
        $this->name = $name;
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_LockableFeature(): void {
    \org\allbinary\logic\system\security\licensing\LockableFeature::jclinit();
}

