// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class PartnerIdentifierFileUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $FILE_NAME = null;
    public static bool $jci_PartnerIdentifierFileUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PartnerIdentifierFileUtil) {
            return;
        }
        self::$jci_PartnerIdentifierFileUtil = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\PartnerIdentifierFileUtil())->jinit_PartnerIdentifierFileUtil_0();
    }

    public function initFields_PartnerIdentifierFileUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->FILE_NAME = 'partner.txt';
        return $this;
    }

    public function jinit_PartnerIdentifierFileUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PartnerIdentifierFileUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function get_0(): dynamic {
        try {
            $resourceUtil = \org\allbinary\data\resource\ResourceUtil::getInstance_0();
            $partnerString = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            return $partnerString;
        } catch (\Throwable $jxN68548) {
            $jcN68548 = \JR::caught($jxN68548);
            if (($jcN68548 is \java\lang\Exception)) {
                $e = $jcN68548;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET, $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN68548;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PartnerIdentifierFileUtil(): void {
    \org\allbinary\logic\system\security\licensing\PartnerIdentifierFileUtil::jclinit();
}

