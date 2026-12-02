// Generated Code Do Not Modify
namespace org\allbinary\business\quoterequest;

class QuoteRequestData extends \java\lang\Object_ {
    public dynamic $ID = null;
    public dynamic $PROJECT_INFO = null;
    public dynamic $CUSTOMER_COMMENTS = null;
    public dynamic $BUDGET = null;
    public dynamic $TIMEFRAME = null;
    public dynamic $COMMENTS = null;
    public static bool $jci_QuoteRequestData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_QuoteRequestData) {
            return;
        }
        self::$jci_QuoteRequestData = true;
        self::$instance = (new \org\allbinary\business\quoterequest\QuoteRequestData())->jinit_QuoteRequestData_0();
    }

    public function initFields_QuoteRequestData(): this {
        $this->ID = 'QUOTEREQUEST_ID';
        $this->PROJECT_INFO = 'QUOTEREQUEST_PROJECT_INFO';
        $this->CUSTOMER_COMMENTS = 'QUOTEREQUEST_CUSTOMER_COMMENTS';
        $this->BUDGET = 'QUOTEREQUEST_BUDGET';
        $this->TIMEFRAME = 'QUOTEREQUEST_TIMEFRAME';
        $this->COMMENTS = 'QUOTEREQUEST_COMMENTS';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_QuoteRequestData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_QuoteRequestData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteRequestData(): void {
    \org\allbinary\business\quoterequest\QuoteRequestData::jclinit();
}

