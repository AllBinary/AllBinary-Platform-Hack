// Generated Code Do Not Modify
namespace org\allbinary\string;

class CommonSeps extends \java\lang\Object_ {
    public dynamic $NEW_LINE = null;
    public dynamic $SEMICOLON = null;
    public dynamic $EQUALS = null;
    public dynamic $SPACE = null;
    public dynamic $COMMA = null;
    public dynamic $COLON = null;
    public dynamic $PERIOD = null;
    public dynamic $UNDERSCORE = null;
    public dynamic $COLON_SEP = null;
    public dynamic $COMMA_SEP = null;
    public dynamic $PARENTHESIS_OPEN = null;
    public dynamic $PARENTHESIS_CLOSE = null;
    public dynamic $BRACE_OPEN = null;
    public dynamic $BRACE_CLOSE = null;
    public dynamic $BRACKET_OPEN = null;
    public dynamic $BRACKET_CLOSE = null;
    public dynamic $DASH = null;
    public dynamic $PERCENT = null;
    public dynamic $AMPERSAND = null;
    public dynamic $FORWARD_SLASH = null;
    public dynamic $BACK_SLASH = null;
    public dynamic $QUESTION = null;
    public dynamic $QUOTE = null;
    public dynamic $QUOTE_END = null;
    public dynamic $COMMENT = null;
    public dynamic $INDENT = null;
    public static bool $jci_CommonSeps = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CommonSeps) {
            return;
        }
        self::$jci_CommonSeps = true;
        self::$instance = (new \org\allbinary\string\CommonSeps())->jinit_CommonSeps_0();
    }

    public function initFields_CommonSeps(): this {
        $this->NEW_LINE = "\n";
        $this->SEMICOLON = ';';
        $this->EQUALS = '=';
        $this->SPACE = ' ';
        $this->COMMA = ',';
        $this->COLON = ':';
        $this->PERIOD = '.';
        $this->UNDERSCORE = '_';
        $this->COLON_SEP = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->COLON)->append_1($this->SPACE)->toString_0();
        $this->COMMA_SEP = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->COMMA)->append_1($this->SPACE)->toString_0();
        $this->PARENTHESIS_OPEN = '(';
        $this->PARENTHESIS_CLOSE = ')';
        $this->BRACE_OPEN = '{';
        $this->BRACE_CLOSE = '}';
        $this->BRACKET_OPEN = '[';
        $this->BRACKET_CLOSE = ']';
        $this->DASH = '-';
        $this->PERCENT = '%';
        $this->AMPERSAND = '&';
        $this->FORWARD_SLASH = '/';
        $this->BACK_SLASH = "\\";
        $this->QUESTION = '?';
        $this->QUOTE = "\"";
        $this->QUOTE_END = "\",";
        $this->COMMENT = '//';
        $this->INDENT = '    ';
        return $this;
    }

    public function jinit_CommonSeps_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommonSeps();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommonSeps(): void {
    \org\allbinary\string\CommonSeps::jclinit();
}

