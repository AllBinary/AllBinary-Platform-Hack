// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me;

class StatusFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $SETSTATUS = null;
    public dynamic $STATUS_LABEL = null;
    public static bool $jci_StatusFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StatusFactory) {
            return;
        }
        self::$jci_StatusFactory = true;
        self::$instance = (new \org\allbinary\graphics\j2me\StatusFactory())->jinit_StatusFactory_0();
    }

    public function initFields_StatusFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->SETSTATUS = 'setStatus';
        $this->STATUS_LABEL = 'Status: ';
        return $this;
    }

    public function jinit_StatusFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StatusFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setStatusNoLog_1(dynamic $status): void {
        \org\allbinary\graphics\j2me\MyFrame::$statusJLabel->setText_1($status);
    }
    public function setStatus_1(dynamic $status): void {
        $this->setStatusNoLog_1($status);
        $this->logUtil->putF_3((\JR::s($this->STATUS_LABEL) . \JR::s($status)), $this, $this->SETSTATUS);
    }
}

<<__DynamicallyCallable>>
function jclinit_StatusFactory(): void {
    \org\allbinary\graphics\j2me\StatusFactory::jclinit();
}

