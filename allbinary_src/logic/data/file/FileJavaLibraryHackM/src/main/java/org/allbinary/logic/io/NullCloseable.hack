// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class NullCloseable extends \java\lang\Object_ implements \java\io\Closeable {
    public static bool $jci_NullCloseable = false;
    public static dynamic $NULL_CLOSEABLE = null;

    public static function jclinit(): void {
        if (self::$jci_NullCloseable) {
            return;
        }
        self::$jci_NullCloseable = true;
        self::$NULL_CLOSEABLE = (new \org\allbinary\logic\io\NullCloseable())->jinit_NullCloseable_0();
    }

    public function initFields_NullCloseable(): this {
        return $this;
    }

    public function jinit_NullCloseable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullCloseable();
        return $this;
    }
    public function close_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullCloseable(): void {
    \org\allbinary\logic\io\NullCloseable::jclinit();
}

