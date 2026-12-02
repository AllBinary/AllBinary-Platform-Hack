// Generated Code Do Not Modify
namespace org\allbinary\business\init\db;

class DbConnectionInfo extends \java\lang\Object_ implements \org\allbinary\business\init\db\DatabaseConnectionInfoInterface {
    public dynamic $jdbcDriver = null;
    public dynamic $name = null;
    public dynamic $userName = null;
    public dynamic $password = null;
    public dynamic $schema = null;
    public dynamic $server = null;
    public dynamic $port = null;
    public dynamic $url = null;
    public dynamic $host = null;
    public dynamic $SCHEMA_SEP = null;
    public dynamic $USER_NAME_KEY = null;
    public dynamic $PASSWORD_KEY = null;
    public static bool $jci_DbConnectionInfo = false;

    public static function jclinit(): void {
        if (self::$jci_DbConnectionInfo) {
            return;
        }
        self::$jci_DbConnectionInfo = true;
    }

    public function initFields_DbConnectionInfo(): this {
        $this->SCHEMA_SEP = '://';
        $this->USER_NAME_KEY = '?user=';
        $this->PASSWORD_KEY = '&password=';
        return $this;
    }
    public function jinit_DbConnectionInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DbConnectionInfo();
        return $this;
    }
    public function updateUrl_0(): void {
        $this->updateHost_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->getHost_0());
        $stringBuffer->append_1($this->getName_0());
        $stringBuffer->append_1($this->getUserNameKey_0());
        $stringBuffer->append_1($this->getUserName_0());
        $stringBuffer->append_1($this->getPasswordKey_0());
        $stringBuffer->append_1($this->getPassword_0());
        $this->url = $stringBuffer->toString_0();
    }
    public function getUrl_0(): dynamic {
        return $this->url;
    }
    public function getJdbcDriver_0(): dynamic {
        return $this->jdbcDriver;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getUserName_0(): dynamic {
        return $this->userName;
    }
    public function getPassword_0(): dynamic {
        return $this->password;
    }
    public function updateHost_0(): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->getSchema_0());
        $stringBuffer->append_1($this->SCHEMA_SEP);
        $stringBuffer->append_1($this->getServer_0());
        if ((($this->getPort_0() !== null) && (\JS::length_0($this->getPort_0()) > 1))) {
            $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->COLON);
            $stringBuffer->append_1($this->getPort_0());
        }
        $stringBuffer->append_1(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATOR);
        $this->host = $stringBuffer->toString_0();
    }
    public function getHost_0(): dynamic {
        return $this->host;
    }
    public function getSchema_0(): dynamic {
        return $this->schema;
    }
    public function getServer_0(): dynamic {
        return $this->server;
    }
    public function getPort_0(): dynamic {
        return $this->port;
    }
    public function setJdbcDriver_1(dynamic $value): void {
        $this->jdbcDriver = $value;
    }
    public function setName_1(dynamic $value): void {
        $this->name = $value;
        $this->updateUrl_0();
    }
    public function setUserName_1(dynamic $value): void {
        $this->userName = $value;
        $this->updateUrl_0();
    }
    public function setPassword_1(dynamic $value): void {
        $this->password = $value;
        $this->updateUrl_0();
    }
    public function setSchema_1(dynamic $value): void {
        $this->schema = $value;
        $this->updateUrl_0();
    }
    public function setServer_1(dynamic $value): void {
        $this->server = $value;
        $this->updateUrl_0();
    }
    public function setPort_1(dynamic $value): void {
        $this->port = $value;
        $this->updateUrl_0();
    }
    public function getUserNameKey_0(): dynamic {
        return $this->USER_NAME_KEY;
    }
    public function getPasswordKey_0(): dynamic {
        return $this->PASSWORD_KEY;
    }
}

<<__DynamicallyCallable>>
function jclinit_DbConnectionInfo(): void {
    \org\allbinary\business\init\db\DbConnectionInfo::jclinit();
}

