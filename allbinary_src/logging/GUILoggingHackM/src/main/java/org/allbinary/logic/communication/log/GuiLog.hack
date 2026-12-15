// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class GuiLog extends \java\lang\Object_ {
    public dynamic $logFormatUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_GuiLog = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GuiLog) {
            return;
        }
        self::$jci_GuiLog = true;
        self::$instance = (new \org\allbinary\logic\communication\log\GuiLog())->jinit_GuiLog_0();
    }

    public function initFields_GuiLog(): this {
        $this->logFormatUtil = \org\allbinary\logic\communication\log\LogFormatUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GuiLog_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GuiLog();
        return $this;
    }
    public function showDialog_1(dynamic $msg): void {
        $error = (new \javax\swing\JDialog())->jinit_JDialog_0();
        $size = \JR::i32(\JS::length_0($msg) * 9);
        $x = $size;
        if (($x > 550)) {
            $x = 550;
        }
        $error->getContentPane_0()->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
        if (($size > 255)) {
            $y = 550;
            $error->setSize_2($x, $y);
            $error->getContentPane_0()->add_1((new \javax\swing\JScrollPane())->jinit_JScrollPane_1((new \javax\swing\JTextArea())->jinit_JTextArea_1($msg)));
        } else if (($size > 0)) {
            $y = 50;
            $error->setSize_2($x, $y);
            $error->getContentPane_0()->add_1((new \javax\swing\JScrollPane())->jinit_JScrollPane_1((new \javax\swing\JLabel())->jinit_JLabel_1($msg)));
        }
        $error->show_0();
    }
    public function put_3_String_Any_String(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): dynamic {
        return $this->put_4($specialMessage, $anyType, $functionName, null);
    }
    public function put_4_String_Any_String_Exception(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): dynamic {
        try {
            $data = $this->logFormatUtil->get_4($specialMessage, \JR::getClass($anyType)->getName_0(), $functionName, $exception);
            $this->showDialog_1($data);
            \java\lang\System::$out->println_1($data);
            return $data;
        } catch (\Throwable $jxN68916) {
            $jcN68916 = \JR::caught($jxN68916);
            if (($jcN68916 is \java\lang\Exception)) {
                $e = $jcN68916;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'put', $e);
            return 'Logging Error';
            } else {
                throw $jxN68916;
            }
        }
    }
    public function put_3_String_String_String(dynamic $specialMessage, dynamic $className, dynamic $functionName): dynamic {
        return $this->put_4($specialMessage, $className, $functionName, null);
    }
    public function put_4_String_String_String_Exception(dynamic $specialMessage, dynamic $className, dynamic $functionName, dynamic $exception): dynamic {
        try {
            $data = $this->logFormatUtil->get_4($specialMessage, $className, $functionName, $exception);
            $this->showDialog_1($data);
            \java\lang\System::$out->println_1($data);
            return $data;
        } catch (\Throwable $jxN69437) {
            $jcN69437 = \JR::caught($jxN69437);
            if (($jcN69437 is \java\lang\Exception)) {
                $e = $jcN69437;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'put', $e);
            return 'Logging Error';
            } else {
                throw $jxN69437;
            }
        }
    }
    public function put_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->put_3_String_String_String($a1, $a2, $a3);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->put_3_String_Any_String($a1, $a2, $a3);
        }
        return $this->put_3_String_String_String($a1, $a2, $a3);
    }
    public function put_4(dynamic $a1, dynamic $a2, dynamic $a3, dynamic $a4): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isA($a4, 'Exception') || $a4 === null)) {
            return $this->put_4_String_String_String_Exception($a1, $a2, $a3, $a4);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isA($a4, 'Exception') || $a4 === null)) {
            return $this->put_4_String_Any_String_Exception($a1, $a2, $a3, $a4);
        }
        return $this->put_4_String_String_String_Exception($a1, $a2, $a3, $a4);
    }
}

<<__DynamicallyCallable>>
function jclinit_GuiLog(): void {
    \org\allbinary\logic\communication\log\GuiLog::jclinit();
}

