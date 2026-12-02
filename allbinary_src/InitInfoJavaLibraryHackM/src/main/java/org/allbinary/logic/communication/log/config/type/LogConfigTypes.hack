// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigTypes extends \java\lang\Object_ {
    public static bool $jci_LogConfigTypes = false;
    public static dynamic $JSP_ERROR_NO_FUNCTION = 'in JSP Not In Function';
    public static dynamic $LOGGING = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigTypes) {
            return;
        }
        self::$jci_LogConfigTypes = true;
        self::$LOGGING = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        \org\allbinary\logic\communication\log\config\type\LogConfigTypes::init_0();
    }

    public function initFields_LogConfigTypes(): this {
        return $this;
    }
    
    public function jinit_LogConfigTypes_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigTypes();
        return $this;
    }
    public static function init_0(): void {
        try {
            \org\allbinary\logic\communication\log\PreLogUtil::put_3('Initialize LogconfigTypes', 'LogConfigTypes', 'init()');
            \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0();
            $loggingInitInfo = (new \org\allbinary\logic\communication\log\config\LoggingInitInfo())->jinit_LoggingInitInfo_0();
            $logConfigTypeVector = $loggingInitInfo->getTypeList_0();
            \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Number Of Log Configs: ' . ($loggingInitInfo->getNumberOfLogConfigs_0())), 'LogConfigTypes', 'init()');
            \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Number Of Log Config Type Names: ' . ($logConfigTypeVector->size_0())), 'LogConfigTypes', 'init()');
            self::$LOGGING->addAllList_1($logConfigTypeVector);
            self::$LOGGING->add_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->NETBEANS_MODULE);
        } catch (\Throwable $jxN68332) {
            $jcN68332 = \JR::caught($jxN68332);
            if (($jcN68332 is \java\lang\Exception)) {
                $e = $jcN68332;
            \org\allbinary\logic\communication\log\PreLogUtil::putSE_4('Unable to initialize LogConfigTypes', 'LogConfigTypes', 'init()', $e);
            } else {
                throw $jxN68332;
            }
        }
    }
    public static function getInstance_1(dynamic $node): dynamic {
        $nameValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\communication\log\config\type\LogConfigTypeData::getInstance_0()->NAME, $node->getChildNodes_0());
        $name = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($nameValueNode);
        $descriptionValueNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2(\org\allbinary\logic\communication\log\config\type\LogConfigTypeData::getInstance_0()->DESCRIPTION, $node->getChildNodes_0());
        if (($descriptionValueNode !== null)) {
            $description = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($descriptionValueNode);
        }
        $availableLogConfigTypes = \org\allbinary\logic\communication\log\config\type\LogConfigType::$availableLogConfigTypes;
        $size = $availableLogConfigTypes->size_0();
        $logConfigType = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $logConfigType = $availableLogConfigTypes->get_1($index);
            if ((\JS::compareTo_1($logConfigType->getName_0(), $name) == 0)) {
                return $logConfigType;
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such LogConfigType: ' . \JR::s($name))));
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigTypes(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigTypes::jclinit();
}

