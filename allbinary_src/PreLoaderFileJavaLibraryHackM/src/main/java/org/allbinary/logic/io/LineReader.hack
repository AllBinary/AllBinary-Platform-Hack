// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class LineReader extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $fileName = null;
    public dynamic $string = null;
    public int $index = 0;
    public dynamic $idFile = null;
    public dynamic $idData = null;
    public static bool $jci_LineReader = false;

    public static function jclinit(): void {
        if (self::$jci_LineReader) {
            return;
        }
        self::$jci_LineReader = true;
    }

    public function initFields_LineReader(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->index = 0;
        return $this;
    }
    public function jinit_LineReader_1(dynamic $fileName): this {
        $this->jinit_Object_0();
        $this->initFields_LineReader();
        try {
            $bytes = \JR::newArray(100000, 0);
            $this->fileName = $fileName;
            $this->idFile = (new \org\allbinary\logic\io\AbFileInputStream())->jinit_AbFileInputStream_1($fileName);
            $this->idFile->read_1($bytes);
            $this->string = \JR::newString($bytes);
        } catch (\Throwable $jxN69264) {
            $jcN69264 = \JR::caught($jxN69264);
            if (($jcN69264 is \java\lang\Exception)) {
                $e = $jcN69264;
            $this->logUtil->put_4(('File: ' . \JR::s($fileName)), $this, 'LineReader', $e);
            {
            }
            } else {
                throw $jxN69264;
            }
        }
        return $this;
    }
    public function hasNext_0(): bool {
        try {
            $nextIndex = \JS::indexOf_2($this->string, \org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE, $this->index);
            if (($nextIndex == -1)) {
                return false;
            }
            return true;
        } catch (\Throwable $jxN69617) {
            $jcN69617 = \JR::caught($jxN69617);
            if (($jcN69617 is \java\lang\Exception)) {
                $e = $jcN69617;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'hasNext', $e);
            {
            }
            return false;
            } else {
                throw $jxN69617;
            }
        }
    }
    public function next_0(): dynamic {
        try {
            $nextIndex = \JS::indexOf_2($this->string, \org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE, $this->index);
            if (($nextIndex == -1)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('next() should have been called first'));
            }
            $temp = \JS::substring_2($this->string, $this->index, $nextIndex);
            $this->index = \JR::i32($nextIndex + 1);
            return $temp;
        } catch (\Throwable $jxN69892) {
            $jcN69892 = \JR::caught($jxN69892);
            if (($jcN69892 is \java\lang\Exception)) {
                $e = $jcN69892;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'next', $e);
            {
            }
            throw \JR::t($e);
            } else {
                throw $jxN69892;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LineReader(): void {
    \org\allbinary\logic\io\LineReader::jclinit();
}

