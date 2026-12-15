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
        } catch (\Throwable $jxN67891) {
            $jcN67891 = \JR::caught($jxN67891);
            if (($jcN67891 is \java\lang\Exception)) {
                $e = $jcN67891;
            return null;
            } else {
                throw $jxN67891;
            }
        }
    }
    public function addUsers_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_ADD_USERS, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68161) {
            $jcN68161 = \JR::caught($jxN68161);
            if (($jcN68161 is \java\lang\Exception)) {
                $e = $jcN68161;
            return false;
            } else {
                throw $jxN68161;
            }
        }
    }
    public function addDatabases_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_ADD_DATABASES, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68436) {
            $jcN68436 = \JR::caught($jxN68436);
            if (($jcN68436 is \java\lang\Exception)) {
                $e = $jcN68436;
            return false;
            } else {
                throw $jxN68436;
            }
        }
    }
    public function addTables_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_ADD_TABLES, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68711) {
            $jcN68711 = \JR::caught($jxN68711);
            if (($jcN68711 is \java\lang\Exception)) {
                $e = $jcN68711;
            return false;
            } else {
                throw $jxN68711;
            }
        }
    }
    public function useTemporaryMainPath_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_TEMP_MAIN_PATH, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN68986) {
            $jcN68986 = \JR::caught($jxN68986);
            if (($jcN68986 is \java\lang\Exception)) {
                $e = $jcN68986;
            return false;
            } else {
                throw $jxN68986;
            }
        }
    }
    public function useNormalMainPath_0(): bool {
        try {
            $dynamicClass = \JR::getClass($this->anyType);
            $method = $dynamicClass->getMethod_2($this->METHOD_CALL_MAIN_PATH, null);
            $result = $method->invoke_2($this->anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN69261) {
            $jcN69261 = \JR::caught($jxN69261);
            if (($jcN69261 is \java\lang\Exception)) {
                $e = $jcN69261;
            return false;
            } else {
                throw $jxN69261;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitDb(): void {
    \org\allbinary\business\installer\InitDb::jclinit();
}

