// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me;

class GraphicsException extends \java\lang\Exception {
    public dynamic $logUtil = null;
    public dynamic $guiLog = null;
    public static bool $jci_GraphicsException = false;

    public static function jclinit(): void {
        if (self::$jci_GraphicsException) {
            return;
        }
        self::$jci_GraphicsException = true;
    }

    public function initFields_GraphicsException(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->guiLog = \org\allbinary\logic\communication\log\GuiLog::getInstance_0();
        return $this;
    }
    public function jinit_GraphicsException_3_String_Any_String(dynamic $msg, dynamic $obj, dynamic $method): this {
        $this->jinit_Exception_1($msg);
        $this->initFields_GraphicsException();
        try {
            $this->guiLog->showDialog_1($msg);
            $this->logUtil->put_4($msg, $obj, $method, $this);
        } catch (\Throwable $jxN67567) {
            $jcN67567 = \JR::caught($jxN67567);
            if (($jcN67567 is \java\lang\Exception)) {
                $e = $jcN67567;
            } else {
                throw $jxN67567;
            }
        }
        return $this;
    }
    public function jinit_GraphicsException_3_String_String_String(dynamic $msg, dynamic $className, dynamic $method): this {
        $this->jinit_Exception_1($msg);
        $this->initFields_GraphicsException();
        try {
            $this->guiLog->showDialog_1($msg);
            $this->logUtil->put_4($msg, $className, $method, $this);
        } catch (\Throwable $jxN67785) {
            $jcN67785 = \JR::caught($jxN67785);
            if (($jcN67785 is \java\lang\Exception)) {
                $e = $jcN67785;
            } else {
                throw $jxN67785;
            }
        }
        return $this;
    }
    public function jinit_GraphicsException_3(dynamic $a1, dynamic $a2, dynamic $a3): this {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->jinit_GraphicsException_3_String_String_String($a1, $a2, $a3);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->jinit_GraphicsException_3_String_Any_String($a1, $a2, $a3);
        }
        return $this->jinit_GraphicsException_3_String_String_String($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_GraphicsException(): void {
    \org\allbinary\graphics\j2me\GraphicsException::jclinit();
}

