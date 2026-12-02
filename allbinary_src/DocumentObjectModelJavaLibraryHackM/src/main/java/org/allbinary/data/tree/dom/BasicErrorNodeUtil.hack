// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class BasicErrorNodeUtil extends \java\lang\Object_ {
    public static bool $jci_BasicErrorNodeUtil = false;

    public static function jclinit(): void {
        if (self::$jci_BasicErrorNodeUtil) {
            return;
        }
        self::$jci_BasicErrorNodeUtil = true;
    }

    public function initFields_BasicErrorNodeUtil(): this {
        return $this;
    }
    public function jinit_BasicErrorNodeUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicErrorNodeUtil();
        return $this;
    }
    public static function get_2(dynamic $document, dynamic $errorText): dynamic {
        try {
            $node = $document->createElement_1(\org\allbinary\business\error\ErrorData::getInstance_0()->NAME);
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\error\ErrorData::getInstance_0()->TEXT, $errorText));
            return $node;
        } catch (\Throwable $jxN66905) {
            $jcN66905 = \JR::caught($jxN66905);
            if (($jcN66905 is \java\lang\Exception)) {
                $e = $jcN66905;
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Error Node Creation Failure'));
            } else {
                throw $jxN66905;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicErrorNodeUtil(): void {
    \org\allbinary\data\tree\dom\BasicErrorNodeUtil::jclinit();
}

