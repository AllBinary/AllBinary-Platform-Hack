// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class NullWriter extends \java\io\Writer {
    public static bool $jci_NullWriter = false;
    public static dynamic $NULL_WRITER = null;

    public static function jclinit(): void {
        if (self::$jci_NullWriter) {
            return;
        }
        self::$jci_NullWriter = true;
        self::$NULL_WRITER = (new \org\allbinary\logic\io\NullWriter())->jinit_NullWriter_0();
    }

    public function initFields_NullWriter(): this {
        return $this;
    }

    public function jinit_NullWriter_0(): this {
        $this->jinit_Writer_0();
        $this->initFields_NullWriter();
        return $this;
    }
    public function write_1_int(int $c): void {
    }
    public function write_3_charA_int_int(dynamic $cbuf, int $off, int $len): void {
    }
    public function write_1_String(dynamic $str): void {
    }
    public function write_3_String_int_int(dynamic $str, int $off, int $len): void {
    }
    public function flush_0(): void {
    }
    public function close_0(): void {
    }
    public function write_1_charA(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'write_1_charA'))->invoke($this, $a1);
    }
    public function write_1(mixed $a1): void {
        if (\JR::isInt($a1)) {
            $this->write_1_int(\JR::asInt($a1)); return;
        }
        if ((\JR::isStr($a1) || $a1 === null)) {
            $this->write_1_String(\JR::dyn($a1)); return;
        }
        if ((\JR::isArr($a1) || $a1 === null)) {
            $this->write_1_charA(\JR::dyn($a1)); return;
        }
        $this->write_1_int(\JR::asInt($a1)); return;
    }
    public function write_3(dynamic $a1, int $a2, int $a3): void {
        if ((\JR::isStr($a1) || $a1 === null) && \JR::isInt($a2) && \JR::isInt($a3)) {
            $this->write_3_String_int_int($a1, $a2, $a3); return;
        }
        if ((\JR::isArr($a1) || $a1 === null) && \JR::isInt($a2) && \JR::isInt($a3)) {
            $this->write_3_charA_int_int($a1, $a2, $a3); return;
        }
        $this->write_3_String_int_int($a1, $a2, $a3); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullWriter(): void {
    \org\allbinary\logic\io\NullWriter::jclinit();
}

