// Generated Code Do Not Modify
namespace org\allbinary\content;

class CommandUriAction extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $hashtable = null;
    public static bool $jci_CommandUriAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CommandUriAction) {
            return;
        }
        self::$jci_CommandUriAction = true;
        self::$instance = (new \org\allbinary\content\CommandUriAction())->jinit_CommandUriAction_0();
    }

    public function initFields_CommandUriAction(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }

    public function jinit_CommandUriAction_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommandUriAction();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function add_2(dynamic $command, dynamic $url): void {
        $this->hashtable->put_2($command, $url);
    }
    public function process_1(dynamic $command): void {
        try {
        } catch (\Throwable $jxN71007) {
            $jcN71007 = \JR::caught($jxN71007);
            if (($jcN71007 is \java\lang\Exception)) {
                $e = $jcN71007;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            } else {
                throw $jxN71007;
            }
        }
    }
    public function getIntent_1(dynamic $command): dynamic {
        $url = $this->hashtable->get_1($command);
        return $this->intent;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandUriAction(): void {
    \org\allbinary\content\CommandUriAction::jclinit();
}

