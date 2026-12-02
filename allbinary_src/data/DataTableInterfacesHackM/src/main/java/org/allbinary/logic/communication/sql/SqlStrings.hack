// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class SqlStrings extends \java\lang\Object_ {
    public dynamic $CREATE_DATABASE = null;
    public dynamic $DROP_TABLE = null;
    public dynamic $CREATE_TABLE = null;
    public dynamic $START = null;
    public dynamic $SELECT = null;
    public dynamic $FROM = null;
    public dynamic $SELECT_ALL = null;
    public dynamic $WHERE = null;
    public dynamic $AND = null;
    public dynamic $UPDATE = null;
    public dynamic $SET = null;
    public dynamic $SELECT_ALL_FROM = null;
    public dynamic $DELETE = null;
    public dynamic $LIKE_QUOTE = null;
    public dynamic $INSERT_INTO = null;
    public dynamic $VALUES = null;
    public dynamic $ORDER_BY = null;
    public dynamic $COUNT = null;
    public dynamic $ASC = null;
    public dynamic $DESC = null;
    public dynamic $PRIMARY_KEY = null;
    public dynamic $END = null;
    public dynamic $EQUAL_QUOTE = null;
    public dynamic $CLOSE_QUOTE = null;
    public dynamic $EQUAL_QUOTE_NO_SPACE = null;
    public dynamic $ESCAPE = null;
    public dynamic $DOUBLE_ESCAPE = null;
    public dynamic $MORE_THAN_QUOTE = null;
    public dynamic $LESS_THAN_QUOTE = null;
    public dynamic $SINGLE_QUOTE_COMMA_SEP = null;
    public dynamic $ID = null;
    public dynamic $SQL_STATEMENT_LABEL = null;
    public dynamic $COLUMN_VALUE = null;
    public dynamic $CREATE_RETURN = null;
    public dynamic $FIELD_VALUE = null;
    public static bool $jci_SqlStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SqlStrings) {
            return;
        }
        self::$jci_SqlStrings = true;
        self::$instance = (new \org\allbinary\logic\communication\sql\SqlStrings())->jinit_SqlStrings_0();
    }

    public function initFields_SqlStrings(): this {
        $this->CREATE_DATABASE = 'CREATE DATABASE ';
        $this->DROP_TABLE = 'DROP TABLE ';
        $this->CREATE_TABLE = 'CREATE TABLE ';
        $this->START = ' (';
        $this->SELECT = 'SELECT ';
        $this->FROM = ' FROM ';
        $this->SELECT_ALL = 'SELECT *';
        $this->WHERE = ' WHERE ';
        $this->AND = ' AND ';
        $this->UPDATE = 'UPDATE ';
        $this->SET = ' SET ';
        $this->SELECT_ALL_FROM = (\JR::s($this->SELECT_ALL) . \JR::s($this->FROM));
        $this->DELETE = 'DELETE';
        $this->LIKE_QUOTE = " LIKE \"";
        $this->INSERT_INTO = 'INSERT INTO ';
        $this->VALUES = ' VALUES (\'';
        $this->ORDER_BY = 'ORDER BY';
        $this->COUNT = 'COUNT(';
        $this->ASC = 'ASC';
        $this->DESC = 'DESC';
        $this->PRIMARY_KEY = 'PRIMARY KEY(';
        $this->END = ') )';
        $this->EQUAL_QUOTE = " = \"";
        $this->CLOSE_QUOTE = \org\allbinary\string\CommonSeps::getInstance_0()->QUOTE;
        $this->EQUAL_QUOTE_NO_SPACE = "=\"";
        $this->ESCAPE = "\\";
        $this->DOUBLE_ESCAPE = "\\\\";
        $this->MORE_THAN_QUOTE = " > \"";
        $this->LESS_THAN_QUOTE = " < \"";
        $this->SINGLE_QUOTE_COMMA_SEP = '\',\'';
        $this->ID = 'ID';
        $this->SQL_STATEMENT_LABEL = 'SQL Statement: ';
        $this->COLUMN_VALUE = "\nColumn Value: ";
        $this->CREATE_RETURN = ' Created Successfully';
        $this->FIELD_VALUE = "\nField Value: ";
        return $this;
    }

    public function jinit_SqlStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SqlStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_SqlStrings(): void {
    \org\allbinary\logic\communication\sql\SqlStrings::jclinit();
}

