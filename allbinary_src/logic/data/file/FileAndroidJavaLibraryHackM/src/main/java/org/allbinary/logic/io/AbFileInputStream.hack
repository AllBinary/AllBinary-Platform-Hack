// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class AbFileInputStream extends \java\io\InputStream {
    public dynamic $fileInputStream = null;
    public static bool $jci_AbFileInputStream = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileInputStream) {
            return;
        }
        self::$jci_AbFileInputStream = true;
    }

    public function initFields_AbFileInputStream(): this {
        return $this;
    }
    public function jinit_AbFileInputStream_1(dynamic $fileInputStream): this {
        $this->jinit_InputStream_0();
        $this->initFields_AbFileInputStream();
        $this->fileInputStream = $fileInputStream;
        return $this;
    }
    public function mark_1(int $readlimit): void {
        $this->fileInputStream->mark_1($readlimit);
    }
    public function markSupported_0(): bool {
        return $this->fileInputStream->markSupported_0();
    }
    public function reset_0(): void {
        $this->fileInputStream->reset_0();
    }
    public function available_0(): int {
        return $this->fileInputStream->available_0();
    }
    public function close_0(): void {
        $this->fileInputStream->close_0();
    }
    public function getChannel_0(): dynamic {
        return $this->fileInputStream->getChannel_0();
    }
    public function read_0(): int {
        return $this->fileInputStream->read_0();
    }
    public function read_1(dynamic $b): int {
        return $this->fileInputStream->read_1($b);
    }
    public function read_3(dynamic $buffer, int $offset, int $count): int {
        return $this->fileInputStream->read_3($buffer, $offset, $count);
    }
    public function skip_1(int $n): int {
        return $this->fileInputStream->skip_1($n);
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileInputStream(): void {
    \org\allbinary\logic\io\AbFileInputStream::jclinit();
}

