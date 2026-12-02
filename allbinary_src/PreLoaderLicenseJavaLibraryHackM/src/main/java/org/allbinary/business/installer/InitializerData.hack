// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class InitializerData extends \java\lang\Object_ {
    public dynamic $DBUSER = null;
    public dynamic $DBPASSWORD = null;
    public dynamic $ADMINJDBCDRIVER = null;
    public dynamic $ADMINSCHEMA = null;
    public dynamic $ADMINSERVER = null;
    public dynamic $ADMINPORT = null;
    public dynamic $CUSTOMERJDBCDRIVER = null;
    public dynamic $CUSTOMERNAME = null;
    public dynamic $CUSTOMERUSERNAME = null;
    public dynamic $CUSTOMERPASSWORD = null;
    public dynamic $CUSTOMERSCHEMA = null;
    public dynamic $CUSTOMERSERVER = null;
    public dynamic $CUSTOMERPORT = null;
    public dynamic $HISTORYJDBCDRIVER = null;
    public dynamic $HISTORYNAME = null;
    public dynamic $HISTORYUSERNAME = null;
    public dynamic $HISTORYPASSWORD = null;
    public dynamic $HISTORYSCHEMA = null;
    public dynamic $HISTORYSERVER = null;
    public dynamic $HISTORYPORT = null;
    public dynamic $LOGJDBCDRIVER = null;
    public dynamic $LOGNAME = null;
    public dynamic $LOGUSERNAME = null;
    public dynamic $LOGPASSWORD = null;
    public dynamic $LOGSCHEMA = null;
    public dynamic $LOGSERVER = null;
    public dynamic $LOGPORT = null;
    public dynamic $INVENTORYJDBCDRIVER = null;
    public dynamic $INVENTORYNAME = null;
    public dynamic $INVENTORYUSERNAME = null;
    public dynamic $INVENTORYPASSWORD = null;
    public dynamic $INVENTORYSCHEMA = null;
    public dynamic $INVENTORYSERVER = null;
    public dynamic $INVENTORYPORT = null;
    public dynamic $STATICPAGESJDBCDRIVER = null;
    public dynamic $STATICPAGESNAME = null;
    public dynamic $STATICPAGESUSERNAME = null;
    public dynamic $STATICPAGESPASSWORD = null;
    public dynamic $STATICPAGESSCHEMA = null;
    public dynamic $STATICPAGESSERVER = null;
    public dynamic $STATICPAGESPORT = null;
    public static bool $jci_InitializerData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InitializerData) {
            return;
        }
        self::$jci_InitializerData = true;
        self::$instance = (new \org\allbinary\business\installer\InitializerData())->jinit_InitializerData_0();
    }

    public function initFields_InitializerData(): this {
        $this->DBUSER = 'DBUSER';
        $this->DBPASSWORD = 'DBPASSWORD';
        $this->ADMINJDBCDRIVER = 'ADMIN_JDBCDRIVER';
        $this->ADMINSCHEMA = 'ADMINSCHEMA';
        $this->ADMINSERVER = 'ADMINSERVER';
        $this->ADMINPORT = 'ADMINPORT';
        $this->CUSTOMERJDBCDRIVER = 'CUSTOMER_JDBCDRIVER';
        $this->CUSTOMERNAME = 'CUSTOMERNAME';
        $this->CUSTOMERUSERNAME = 'CUSTOMERUSERNAME';
        $this->CUSTOMERPASSWORD = 'CUSTOMERPASSWORD';
        $this->CUSTOMERSCHEMA = 'CUSTOMERSCHEMA';
        $this->CUSTOMERSERVER = 'CUSTOMERSERVER';
        $this->CUSTOMERPORT = 'CUSTOMERPORT';
        $this->HISTORYJDBCDRIVER = 'HISTORY_JDBCDRIVER';
        $this->HISTORYNAME = 'HISTORYNAME';
        $this->HISTORYUSERNAME = 'HISTORYUSERNAME';
        $this->HISTORYPASSWORD = 'HISTORYPASSWORD';
        $this->HISTORYSCHEMA = 'HISTORYSCHEMA';
        $this->HISTORYSERVER = 'HISTORYSERVER';
        $this->HISTORYPORT = 'HISTORYPORT';
        $this->LOGJDBCDRIVER = 'LOG_JDBCDRIVER';
        $this->LOGNAME = 'LOGNAME';
        $this->LOGUSERNAME = 'LOGUSERNAME';
        $this->LOGPASSWORD = 'LOGPASSWORD';
        $this->LOGSCHEMA = 'LOGSCHEMA';
        $this->LOGSERVER = 'LOGSERVER';
        $this->LOGPORT = 'LOGPORT';
        $this->INVENTORYJDBCDRIVER = 'INVENTORY_JDBCDRIVER';
        $this->INVENTORYNAME = 'INVENTORYNAME';
        $this->INVENTORYUSERNAME = 'INVENTORYUSERNAME';
        $this->INVENTORYPASSWORD = 'INVENTORYPASSWORD';
        $this->INVENTORYSCHEMA = 'INVENTORYSCHEMA';
        $this->INVENTORYSERVER = 'INVENTORYSERVER';
        $this->INVENTORYPORT = 'INVENTORYPORT';
        $this->STATICPAGESJDBCDRIVER = 'STATICPAGES_JDBCDRIVER';
        $this->STATICPAGESNAME = 'STATICPAGESNAME';
        $this->STATICPAGESUSERNAME = 'STATICPAGESUSERNAME';
        $this->STATICPAGESPASSWORD = 'STATICPAGESPASSWORD';
        $this->STATICPAGESSCHEMA = 'STATICPAGESSCHEMA';
        $this->STATICPAGESSERVER = 'STATICPAGESSERVER';
        $this->STATICPAGESPORT = 'STATICPAGESPORT';
        return $this;
    }

    public function jinit_InitializerData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitializerData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getJdbcDriverSolutionInfo_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>');
        $stringBuffer->append_1('1. A JDBC driver you specified is not in your classpath.<br/>');
        $stringBuffer->append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>');
        $stringBuffer->append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>');
        $stringBuffer->append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>');
        $stringBuffer->append_1('2. The JDBC driver you specified does not exit.<br/>');
        $stringBuffer->append_1('Solution: Get a JDBC driver. <br/>');
        $stringBuffer->append_1('3. The JDBC driver you specified is not valid.<br/>');
        $stringBuffer->append_1('Solution: Use a valid JDBC driver.<p/>');
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_InitializerData(): void {
    \org\allbinary\business\installer\InitializerData::jclinit();
}

