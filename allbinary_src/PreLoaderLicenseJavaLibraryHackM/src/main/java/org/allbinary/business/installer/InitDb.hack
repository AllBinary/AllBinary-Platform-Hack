// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class InitDb extends \java\lang\Object_ {
    public dynamic $anyType = null;
    public dynamic $METHOD_CALL_GET_HOST_NAME = null;
    public dynamic $METHOD_CALL_ADD_USERS = null;
    public dynamic $METHOD_CALL_ADD_DATABASES = null;
    public dynamic $METHOD_CALL_ADD_TABLES = null;
    public dynamic $METHOD_CALL_TEMP_MAIN_PATH = null;
    public dynamic $METHOD_CALL_MAIN_PATH = null;
    public static bool $jci_InitDb = false;

    public static function jclinit(): void {
        if (self::$jci_InitDb) {
            return;
        }
        self::$jci_InitDb = true;
    }

    public function initFields_InitDb(): this {
        $this->METHOD_CALL_GET_HOST_NAME = 'getHostName';
        $this->METHOD_CALL_ADD_USERS = 'addUsers';
        $this->METHOD_CALL_ADD_DATABASES = 'addDatabases';
        $this->METHOD_CALL_ADD_TABLES = 'addTables';
        $this->METHOD_CALL_TEMP_MAIN_PATH = 'useTemporaryMainPath';
        $this->METHOD_CALL_MAIN_PATH = 'useNormalMainPath';
        return $this;
    }
    public function jinit_InitDb_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitDb();
        return $this;
    }
    public function jinit_InitDb_1(dynamic $dbConnectionInfo): this {
        $this->jinit_Object_0();
        $this->initFields_InitDb();
        return $this;
    }
    public function setHelper_1(dynamic $anyType): void {
        $this->anyType = $anyType;
    }
    public function getHelper_0(): dynamic {
        return $this->anyType;
    }
    public function getHostName_0(): dynamic {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_GET_HOST_NAME, null);
            $result = $method->invoke_2($this->anyType, null);
            return $result;
        } catch (\Throwable $jxN67857) {
            $jcN67857 = \JR::caught($jxN67857);
            if (($jcN67857 is \java\lang\Exception)) {
                $e = $jcN67857;
            return null;
            } else {
                throw $jxN67857;
            }
        }
    }
    public function addUsers_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_ADD_USERS, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68127) {
            $jcN68127 = \JR::caught($jxN68127);
            if (($jcN68127 is \java\lang\Exception)) {
                $e = $jcN68127;
            return false;
            } else {
                throw $jxN68127;
            }
        }
    }
    public function addDatabases_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_ADD_DATABASES, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68402) {
            $jcN68402 = \JR::caught($jxN68402);
            if (($jcN68402 is \java\lang\Exception)) {
                $e = $jcN68402;
            return false;
            } else {
                throw $jxN68402;
            }
        }
    }
    public function addTables_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_ADD_TABLES, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68677) {
            $jcN68677 = \JR::caught($jxN68677);
            if (($jcN68677 is \java\lang\Exception)) {
                $e = $jcN68677;
            return false;
            } else {
                throw $jxN68677;
            }
        }
    }
    public function useTemporaryMainPath_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_TEMP_MAIN_PATH, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68952) {
            $jcN68952 = \JR::caught($jxN68952);
            if (($jcN68952 is \java\lang\Exception)) {
                $e = $jcN68952;
            return false;
            } else {
                throw $jxN68952;
            }
        }
    }
    public function useNormalMainPath_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_MAIN_PATH, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN69227) {
            $jcN69227 = \JR::caught($jxN69227);
            if (($jcN69227 is \java\lang\Exception)) {
                $e = $jcN69227;
            return false;
            } else {
                throw $jxN69227;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitDb(): void {
    \org\allbinary\business\installer\InitDb::jclinit();
}

