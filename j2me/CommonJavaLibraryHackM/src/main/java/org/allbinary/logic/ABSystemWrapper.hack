// Generated Code Do Not Modify
namespace org\allbinary\logic;

class ABSystemWrapper extends \java\lang\Object_ {
    public static bool $jci_ABSystemWrapper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ABSystemWrapper) {
            return;
        }
        self::$jci_ABSystemWrapper = true;
        self::$instance = (new \org\allbinary\logic\ABSystemWrapper())->jinit_ABSystemWrapper_0();
    }

    public function initFields_ABSystemWrapper(): this {
        return $this;
    }

    public function jinit_ABSystemWrapper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ABSystemWrapper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function arraycopy_5(dynamic $src, int $srcPos, dynamic $dest, int $destPos, int $length): void {
        \java\lang\System::arraycopy_5($src, $srcPos, $dest, $destPos, $length);
    }
    public function currentTimeMillis_0(): int {
        return \java\lang\System::currentTimeMillis_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ABSystemWrapper(): void {
    \org\allbinary\logic\ABSystemWrapper::jclinit();
}

