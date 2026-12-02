// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class StreamUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_StreamUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StreamUtil) {
            return;
        }
        self::$jci_StreamUtil = true;
        self::$instance = (new \org\allbinary\logic\io\StreamUtil())->jinit_StreamUtil_0();
    }

    public function initFields_StreamUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StreamUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StreamUtil();
        return $this;
    }
    public function get_3(dynamic $inputStream, dynamic $outputStream, dynamic $buffer): dynamic {
        $len = 0;
        while (true) {
            $len = $inputStream->read_3($buffer, 0, \JR::alen($buffer));
            if (($len != -1)) {
            } else {
                break;
            }
            $outputStream->write_3($buffer, 0, $len);
        }
        return $outputStream;
    }
    public function getByteArray_3(dynamic $inputStream, dynamic $outputStream2, dynamic $byteArray): dynamic {
        $outputStream = $outputStream2;
        try {
            $this->get_3($inputStream, $outputStream, $byteArray);
            return $outputStream->toByteArray_0();
        } catch (\Throwable $jxN69239) {
            $jcN69239 = \JR::caught($jxN69239);
            if (($jcN69239 is \java\lang\Exception)) {
                $e = $jcN69239;
            throw \JR::t($e);
            } else {
                throw $jxN69239;
            }
        } finally {
            $this->close_1($outputStream);
        }
    }
    public function close_1(dynamic $closeable): bool {
        try {
            if (($closeable !== null)) {
                $closeable->close_0();
            }
            return true;
        } catch (\Throwable $jxN69511) {
            $jcN69511 = \JR::caught($jxN69511);
            if (($jcN69511 is \java\lang\Exception)) {
                $e = $jcN69511;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CLOSE, $e);
            return false;
            } else {
                throw $jxN69511;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StreamUtil(): void {
    \org\allbinary\logic\io\StreamUtil::jclinit();
}

