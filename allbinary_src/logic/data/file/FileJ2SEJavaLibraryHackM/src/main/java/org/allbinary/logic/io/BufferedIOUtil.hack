// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class BufferedIOUtil extends \java\lang\Object_ {
    public static bool $jci_BufferedIOUtil = false;

    public static function jclinit(): void {
        if (self::$jci_BufferedIOUtil) {
            return;
        }
        self::$jci_BufferedIOUtil = true;
    }

    public function initFields_BufferedIOUtil(): this {
        return $this;
    }

    public function jinit_BufferedIOUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedIOUtil();
        return $this;
    }
    public static function copy_2(dynamic $backupFile, dynamic $backupFileBak): void {
        $line = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $tmpOut = (new \java\io\BufferedWriter())->jinit_BufferedWriter_1((new \java\io\FileWriter())->jinit_FileWriter_1(\org\allbinary\logic\io\file\AbFileNativeUtil::get_1($backupFileBak)));
        $tmpIn = (new \java\io\BufferedReader())->jinit_BufferedReader_1((new \java\io\FileReader())->jinit_FileReader_1(\org\allbinary\logic\io\file\AbFileNativeUtil::get_1($backupFile)));
        while ($tmpIn->ready_0()) {
            $line = $tmpIn->readLine_0();
            $tmpOut->write_3($line, 0, \JS::length_0($line));
            $tmpOut->newLine_0();
        }
        $tmpOut->flush_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedIOUtil(): void {
    \org\allbinary\logic\io\BufferedIOUtil::jclinit();
}

