// Generated Code Do Not Modify
namespace org\allbinary\content;

class CommandUriAction extends \java\lang\Object_ {
    public dynamic $logUtil = null;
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
            $intent = $this->getIntent_1($command);
            \org\allbinary\data\resource\ResourceUtil::getInstance_0()->getContext_0()->startActivity_1($intent);
        } catch (\Throwable $jxN71577) {
            $jcN71577 = \JR::caught($jxN71577);
            if (($jcN71577 is \java\lang\Exception)) {
                $e = $jcN71577;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->PROCESS, $e);
            } else {
                throw $jxN71577;
            }
        }
    }
    public function getIntent_1(dynamic $command): dynamic {
        $url = $this->hashtable->get_1($command);
        $uri = \android\net\Uri::parse_1($url);
        $intent = (new \android\content\Intent())->jinit_Intent_2(\android\content\Intent::$ACTION_VIEW, $uri);
        return $intent;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandUriAction(): void {
    \org\allbinary\content\CommandUriAction::jclinit();
}

