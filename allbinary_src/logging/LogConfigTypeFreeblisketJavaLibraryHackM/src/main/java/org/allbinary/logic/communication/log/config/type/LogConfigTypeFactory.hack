// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigTypeFactory extends \java\lang\Object_ {
    public dynamic $NO_DESCRIPTION = null;
    public dynamic $AUTHENTICATION = null;
    public dynamic $AUTHENTICATIONERROR = null;
    public dynamic $CATEGORY = null;
    public dynamic $CATEGORYERROR = null;
    public dynamic $CRYPT = null;
    public dynamic $CRYPTERROR = null;
    public dynamic $EMAILLOGGING = null;
    public dynamic $EMAILLOGGINGERROR = null;
    public dynamic $ENTITYFACTORYERROR = null;
    public dynamic $NETBEANS_MODULE = null;
    public dynamic $NETBEANS_MODULE_ERROR = null;
    public dynamic $FACTORYERROR = null;
    public dynamic $FILE = null;
    public dynamic $FILEERROR = null;
    public dynamic $HTTP = null;
    public dynamic $HTTPERROR = null;
    public dynamic $HTTPREQUEST = null;
    public dynamic $HTTPREQUESTERROR = null;
    public dynamic $IDLOGGING = null;
    public dynamic $JSPEXTRAOUTPUT = null;
    public dynamic $JSPTAGEXTRAOUTPUT = null;
    public dynamic $JSPTAG = null;
    public dynamic $JSPTAGERROR = null;
    public dynamic $LICENSING = null;
    public dynamic $LICENSINGERROR = null;
    public dynamic $LOADER = null;
    public dynamic $LOADERERROR = null;
    public dynamic $OS = null;
    public dynamic $OSERROR = null;
    public dynamic $PAYMENT = null;
    public dynamic $PAYMENTERROR = null;
    public dynamic $PRELOADER = null;
    public dynamic $PRELOADERERROR = null;
    public dynamic $PRODUCTSEARCHLOGGING = null;
    public dynamic $PRODUCTSEARCHLOGGINGERROR = null;
    public dynamic $SERVLET = null;
    public dynamic $SERVLETERROR = null;
    public dynamic $SHIPPINGERROR = null;
    public dynamic $SQLLOGGINGERROR = null;
    public dynamic $SQLLOGGING = null;
    public dynamic $SQLTAGS = null;
    public dynamic $SQLTAGSERROR = null;
    public dynamic $STYLE = null;
    public dynamic $STYLEERROR = null;
    public dynamic $TAGHELPER = null;
    public dynamic $TAGHELPERERROR = null;
    public dynamic $TAGHELPERFACTORY = null;
    public dynamic $TAGHELPERFACTORYERROR = null;
    public dynamic $TAX = null;
    public dynamic $TAXERROR = null;
    public dynamic $VALIDATION = null;
    public dynamic $VALIDATIONERROR = null;
    public dynamic $VIEW = null;
    public dynamic $VIEWERROR = null;
    public dynamic $VIEWFACTORYERROR = null;
    public dynamic $WORKFLOW = null;
    public dynamic $WORKFLOWERROR = null;
    public dynamic $XMLLOGGING = null;
    public dynamic $XMLLOGGINGERROR = null;
    public dynamic $XSLLOGGING = null;
    public dynamic $XSLLOGGINGERROR = null;
    public dynamic $REPLACE = null;
    public dynamic $REPLACE_INFO = null;
    public dynamic $REPLACEERROR = null;
    public dynamic $SQLLOGGINGPOOL = null;
    public dynamic $SQLLOGGINGPOOLERROR = null;
    public dynamic $STATICPAGEGENERATIONLOGGING = null;
    public dynamic $STATICPAGEGENERATIONLOGGINGERROR = null;
    public static bool $jci_LogConfigTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigTypeFactory) {
            return;
        }
        self::$jci_LogConfigTypeFactory = true;
        self::$instance = (new \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory())->jinit_LogConfigTypeFactory_0();
    }

    public function initFields_LogConfigTypeFactory(): this {
        $this->NO_DESCRIPTION = 'No Description';
        $this->AUTHENTICATION = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Authentication', $this->NO_DESCRIPTION);
        $this->AUTHENTICATIONERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Authentication Error', $this->NO_DESCRIPTION);
        $this->CATEGORY = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Category', $this->NO_DESCRIPTION);
        $this->CATEGORYERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Category Error', $this->NO_DESCRIPTION);
        $this->CRYPT = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Crypt', $this->NO_DESCRIPTION);
        $this->CRYPTERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Crypt Error', $this->NO_DESCRIPTION);
        $this->EMAILLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Email', $this->NO_DESCRIPTION);
        $this->EMAILLOGGINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Email Error', $this->NO_DESCRIPTION);
        $this->ENTITYFACTORYERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Entity Factory Error', $this->NO_DESCRIPTION);
        $this->NETBEANS_MODULE = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('NetBeans Module', $this->NO_DESCRIPTION);
        $this->NETBEANS_MODULE_ERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('NetBeans Module Error', $this->NO_DESCRIPTION);
        $this->FACTORYERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('General Factory Error', $this->NO_DESCRIPTION);
        $this->FILE = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('File', $this->NO_DESCRIPTION);
        $this->FILEERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('File Error', $this->NO_DESCRIPTION);
        $this->HTTP = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('HTTP', $this->NO_DESCRIPTION);
        $this->HTTPERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('HTTP Error', $this->NO_DESCRIPTION);
        $this->HTTPREQUEST = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Http Request', $this->NO_DESCRIPTION);
        $this->HTTPREQUESTERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Http Request Error', $this->NO_DESCRIPTION);
        $this->IDLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('ID Logging', $this->NO_DESCRIPTION);
        $this->JSPEXTRAOUTPUT = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('JSP Extra Output', $this->NO_DESCRIPTION);
        $this->JSPTAGEXTRAOUTPUT = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('JSP Tag Extra Output', $this->NO_DESCRIPTION);
        $this->JSPTAG = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('JSP Tag', $this->NO_DESCRIPTION);
        $this->JSPTAGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('JSP Tag Error', $this->NO_DESCRIPTION);
        $this->LICENSING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Licensing', $this->NO_DESCRIPTION);
        $this->LICENSINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Licensing Error', $this->NO_DESCRIPTION);
        $this->LOADER = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Loader', $this->NO_DESCRIPTION);
        $this->LOADERERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Loader Error', $this->NO_DESCRIPTION);
        $this->OS = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('OS', $this->NO_DESCRIPTION);
        $this->OSERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('OS Error', $this->NO_DESCRIPTION);
        $this->PAYMENT = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Payment', $this->NO_DESCRIPTION);
        $this->PAYMENTERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Payment Error', $this->NO_DESCRIPTION);
        $this->PRELOADER = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('PreLoader', $this->NO_DESCRIPTION);
        $this->PRELOADERERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('PreLoader Error', $this->NO_DESCRIPTION);
        $this->PRODUCTSEARCHLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Product Search Logging', $this->NO_DESCRIPTION);
        $this->PRODUCTSEARCHLOGGINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Product Search Logging Error', $this->NO_DESCRIPTION);
        $this->SERVLET = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Servlet', $this->NO_DESCRIPTION);
        $this->SERVLETERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Servlet Error', $this->NO_DESCRIPTION);
        $this->SHIPPINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Shipping Error', $this->NO_DESCRIPTION);
        $this->SQLLOGGINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('SQL Error', $this->NO_DESCRIPTION);
        $this->SQLLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('SQL Logging', $this->NO_DESCRIPTION);
        $this->SQLTAGS = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('SQL Tag Logging', $this->NO_DESCRIPTION);
        $this->SQLTAGSERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('SQL Tag Error', $this->NO_DESCRIPTION);
        $this->STYLE = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Style', $this->NO_DESCRIPTION);
        $this->STYLEERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Style Error', $this->NO_DESCRIPTION);
        $this->TAGHELPER = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Tag Helper', $this->NO_DESCRIPTION);
        $this->TAGHELPERERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Tag Helper Error', $this->NO_DESCRIPTION);
        $this->TAGHELPERFACTORY = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Tag Helper Factory', $this->NO_DESCRIPTION);
        $this->TAGHELPERFACTORYERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Tag Helper Factory Error', $this->NO_DESCRIPTION);
        $this->TAX = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Tax', $this->NO_DESCRIPTION);
        $this->TAXERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Tax Error', $this->NO_DESCRIPTION);
        $this->VALIDATION = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Validation', $this->NO_DESCRIPTION);
        $this->VALIDATIONERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Validation Error', $this->NO_DESCRIPTION);
        $this->VIEW = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('View', $this->NO_DESCRIPTION);
        $this->VIEWERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('View Error', $this->NO_DESCRIPTION);
        $this->VIEWFACTORYERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('View Factory Error', $this->NO_DESCRIPTION);
        $this->WORKFLOW = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Workflow', $this->NO_DESCRIPTION);
        $this->WORKFLOWERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Workflow Error', $this->NO_DESCRIPTION);
        $this->XMLLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('XML Logging', $this->NO_DESCRIPTION);
        $this->XMLLOGGINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('XML Logging Error', $this->NO_DESCRIPTION);
        $this->XSLLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('XSL Logging', $this->NO_DESCRIPTION);
        $this->XSLLOGGINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('XSL Logging Error', $this->NO_DESCRIPTION);
        $this->REPLACE = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Replace', $this->NO_DESCRIPTION);
        $this->REPLACE_INFO = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Replace Info', $this->NO_DESCRIPTION);
        $this->REPLACEERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Replace Error', $this->NO_DESCRIPTION);
        $this->SQLLOGGINGPOOL = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('SQL Pool', $this->NO_DESCRIPTION);
        $this->SQLLOGGINGPOOLERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('SQL Pool Error', $this->NO_DESCRIPTION);
        $this->STATICPAGEGENERATIONLOGGING = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Static Page Generation Logging', $this->NO_DESCRIPTION);
        $this->STATICPAGEGENERATIONLOGGINGERROR = (new \org\allbinary\logic\communication\log\config\type\LogConfigType())->jinit_LogConfigType_2('Static Page Generation Logging Error', $this->NO_DESCRIPTION);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogConfigTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigTypeFactory();
        \org\allbinary\logic\communication\log\PreLogUtil::put_3('FreeBlisket', $this, \org\allbinary\string\CommonStrings::getInstance_0()->CONSTRUCTOR);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigTypeFactory(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::jclinit();
}

