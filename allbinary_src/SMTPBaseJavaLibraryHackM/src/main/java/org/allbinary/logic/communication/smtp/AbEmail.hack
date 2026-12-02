// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp;

class AbEmail extends \java\lang\Object_ implements \org\allbinary\logic\communication\smtp\EmailInterface {
    public dynamic $email = null;
    public static bool $jci_AbEmail = false;

    public static function jclinit(): void {
        if (self::$jci_AbEmail) {
            return;
        }
        self::$jci_AbEmail = true;
    }

    public function initFields_AbEmail(): this {
        return $this;
    }
    public function jinit_AbEmail_7(dynamic $server, dynamic $from, dynamic $to, dynamic $subject, dynamic $textBody, dynamic $htmlAttachment, dynamic $contentBase): this {
        $this->jinit_Object_0();
        $this->initFields_AbEmail();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGINGERROR)) {
            $this->email = (new \org\allbinary\logic\communication\smtp\Email())->jinit_Email_8($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase, true);
        } else {
            $this->email = (new \org\allbinary\logic\communication\smtp\Email())->jinit_Email_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
        }
        return $this;
    }
    public function getMimeMessage_0(): dynamic {
        return $this->email->getMimeMessage_0();
    }
    public function getDebugInfo_0(): dynamic {
        return $this->email->getDebugInfo_0();
    }
    public function log_0(): dynamic {
        return $this->email->log_0();
    }
    public function toHashMap_0(): dynamic {
        return $this->email->toHashMap_0();
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        return $this->email->toXmlNode_1($document);
    }
    public function getEmail_0(): dynamic {
        return $this->email;
    }
    public function toXmlDoc_0(): dynamic {
        return $this->email->toXmlDoc_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AbEmail(): void {
    \org\allbinary\logic\communication\smtp\AbEmail::jclinit();
}

