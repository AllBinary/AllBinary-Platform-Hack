// Generated Code Do Not Modify
namespace org\allbinary\globals;

class UrlGlobalsInterface extends \java\lang\Object_ {
    public static bool $jci_UrlGlobalsInterface = false;

    public static function jclinit(): void {
        if (self::$jci_UrlGlobalsInterface) {
            return;
        }
        self::$jci_UrlGlobalsInterface = true;
    }

    public function initFields_UrlGlobalsInterface(): this {
        return $this;
    }

    public function jinit_UrlGlobalsInterface_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UrlGlobalsInterface();
        return $this;
    }
    public function getMainPath_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getTestHtmlPath_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getWebappPath_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function isTestingMode_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_UrlGlobalsInterface(): void {
    \org\allbinary\globals\UrlGlobalsInterface::jclinit();
}

