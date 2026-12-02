// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class NullReader extends \java\io\Reader {
    public static bool $jci_NullReader = false;
    public static dynamic $NULL_READER = null;

    public static function jclinit(): void {
        if (self::$jci_NullReader) {
            return;
        }
        self::$jci_NullReader = true;
        self::$NULL_READER = (new \org\allbinary\logic\io\NullReader())->jinit_NullReader_0();
    }

    public function initFields_NullReader(): this {
        return $this;
    }

    public function jinit_NullReader_0(): this {
        $this->jinit_Reader_0();
        $this->initFields_NullReader();
        return $this;
    }
    public function read_0(): int {
        return -1;
    }
    public function read_3(dynamic $cbuf, int $off, int $len): int {
        return -1;
    }
    public function ready_0(): bool {
        return false;
    }
    public function skip_1(int $n): int {
        return 0;
    }
    public function close_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullReader(): void {
    \org\allbinary\logic\io\NullReader::jclinit();
}

