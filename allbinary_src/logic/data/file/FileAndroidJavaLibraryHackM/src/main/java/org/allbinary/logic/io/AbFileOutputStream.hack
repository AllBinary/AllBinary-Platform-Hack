// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class AbFileOutputStream extends \java\io\OutputStream {
    public dynamic $fileOutputStream = null;
    public static bool $jci_AbFileOutputStream = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileOutputStream) {
            return;
        }
        self::$jci_AbFileOutputStream = true;
    }

    public function initFields_AbFileOutputStream(): this {
        return $this;
    }
    public static function createFromAbFile_1(dynamic $file): dynamic {
        return (new \org\allbinary\logic\io\AbFileOutputStream())->jinit_AbFileOutputStream_1((new \java\io\FileOutputStream())->jinit_FileOutputStream_1(\org\allbinary\logic\io\file\AbFileNativeUtil::get_1($file)));
    }
    public static function createFromAbFileAppend_2(dynamic $file, bool $append): dynamic {
        return (new \org\allbinary\logic\io\AbFileOutputStream())->jinit_AbFileOutputStream_1((new \java\io\FileOutputStream())->jinit_FileOutputStream_1($file->getPath_0()));
    }
    public static function createFromFilePath_1(dynamic $name): dynamic {
        return (new \org\allbinary\logic\io\AbFileOutputStream())->jinit_AbFileOutputStream_1((new \java\io\FileOutputStream())->jinit_FileOutputStream_1($name));
    }
    public static function createFromFilePathAppend_2(dynamic $name, bool $append): dynamic {
        return (new \org\allbinary\logic\io\AbFileOutputStream())->jinit_AbFileOutputStream_1((new \java\io\FileOutputStream())->jinit_FileOutputStream_1($name));
    }
    public function jinit_AbFileOutputStream_1(dynamic $fileOutputStream): this {
        $this->jinit_OutputStream_0();
        $this->initFields_AbFileOutputStream();
        $this->fileOutputStream = $fileOutputStream;
        return $this;
    }
    public function close_0(): void {
        $this->fileOutputStream->close_0();
    }
    public function getChannel_0(): dynamic {
        return $this->fileOutputStream->getChannel_0();
    }
    public function write_1_byteA(dynamic $buffer): void {
        $this->fileOutputStream->write_1($buffer);
    }
    public function write_3(dynamic $buffer, int $offset, int $count): void {
        $this->fileOutputStream->write_3($buffer, $offset, $count);
    }
    public function write_1_int(int $b): void {
        $this->fileOutputStream->write_1($b);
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
function jclinit_AbFileOutputStream(): void {
    \org\allbinary\logic\io\AbFileOutputStream::jclinit();
}

