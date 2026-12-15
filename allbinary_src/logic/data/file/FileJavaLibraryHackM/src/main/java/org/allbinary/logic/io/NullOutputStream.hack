// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class NullOutputStream extends \java\io\OutputStream {
    public static bool $jci_NullOutputStream = false;
    public static dynamic $NULL_OUTPUT_STREAM = null;

    public static function jclinit(): void {
        if (self::$jci_NullOutputStream) {
            return;
        }
        self::$jci_NullOutputStream = true;
        self::$NULL_OUTPUT_STREAM = (new \org\allbinary\logic\io\NullOutputStream())->jinit_NullOutputStream_0();
    }

    public function initFields_NullOutputStream(): this {
        return $this;
    }

    public function jinit_NullOutputStream_0(): this {
        $this->jinit_OutputStream_0();
        $this->initFields_NullOutputStream();
        return $this;
    }
    public function write_1_int(int $b): void {
    }
    public function write_3(dynamic $b, int $off, int $len): void {
    }
    public function close_0(): void {
    }
    public function write_1_byteA(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'write_1_byteA'))->invoke($this, $a1);
    }
    public function write_1(mixed $a1): void {
        if (\JR::isInt($a1)) {
            $this->write_1_int(\JR::asInt($a1)); return;
        }
        if ((\JR::isArr($a1) || $a1 === null)) {
            $this->write_1_byteA(\JR::dyn($a1)); return;
        }
        $this->write_1_int(\JR::asInt($a1)); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullOutputStream(): void {
    \org\allbinary\logic\io\NullOutputStream::jclinit();
}

