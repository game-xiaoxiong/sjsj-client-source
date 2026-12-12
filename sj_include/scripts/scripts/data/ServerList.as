package data
{
   import Loading.LoadingConf;
   import cfg.Global;
   import event.LocalEvent;
   
   public class ServerList
   {
      
      public static var g_logServer:ServerData;
      
      public static var origionLine:int;
      
      public static var pkLineId:int;
      
      public static var lineStr:String;
      
      public static var serverName:String;
      
      public static var targetSvr:int;
      
      public static var keyReconnect:int;
      
      public static var guestGamePort:int;
      
      public static var guestChatPort:int;
      
      public static var isInFightServer:Boolean;
      
      public static var lastGSId:int;
      
      private static var g_serverList:Array = [];
      
      private static var g_loginList:Array = [];
      
      public static var gameIp:String = "192.168.8.151";
      
      public static var gamePort:int = 8990;
      
      public static var popularity:int = 1;
      
      private static var g_lineId:int = 0;
      
      public static var gameserToken:String = "";
      
      public static var chatIp:String = "192.168.8.151";
      
      public static var chatPort:int = 9000;
      
      public static var chatIpCache:String = "";
      
      public static var chatPortCache:int = 0;
      
      public static var isSwitchSvr:Boolean = false;
      
      public static var isReInGame:Boolean = false;
      
      public static var guestGameIp:String = "";
      
      public static var guestChatIp:String = "";
      
      public static var lastLoginSvr:int = 0;
      
      public function ServerList()
      {
         super();
      }
      
      public static function get lineId() : int
      {
         return g_lineId;
      }
      
      public static function set lineId(param1:int) : void
      {
         g_lineId = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHANGE_LINE));
      }
      
      public static function get serverList() : Array
      {
         return g_serverList;
      }
      
      public static function set serverList(param1:Array) : void
      {
         g_serverList = param1;
      }
      
      public static function get loginList() : Array
      {
         return g_loginList;
      }
      
      public static function getServerInfo(param1:int) : Object
      {
         var _loc2_:Object = null;
         for each(_loc2_ in g_serverList)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function updateServerName(param1:XML) : void
      {
         var obj:Object = null;
         var n:XML = null;
         var xml:XML = param1;
         var i:int = 0;
         var name:String = new String();
         for each(obj in g_serverList)
         {
            n = xml.item.(@Index == int(obj.byid))[0];
            if(n == null)
            {
               n = xml.item[i];
               if(n != null)
               {
                  name = n.@ServerName;
               }
               else
               {
                  name = "默认服务器";
               }
            }
            else
            {
               name = n.@ServerName;
            }
            i++;
            obj.name = name;
         }
      }
      
      public static function cacheChatAddr() : void
      {
         ServerList.chatIpCache = ServerList.chatIp;
         ServerList.chatPortCache = ServerList.chatPort;
      }
      
      public static function revertChatAddr() : void
      {
         ServerList.chatIp = ServerList.chatIpCache;
         ServerList.chatPort = ServerList.chatPortCache;
      }
      
      public static function checkIsSpecialLine() : Boolean
      {
         return lineId >= 222;
      }
      
      public static function checkIsSpecialLineOnly() : Boolean
      {
         return lineId >= 1 && lineId <= 6;
      }
      
      public static function setServerXml(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:XMLList = null;
         var _loc7_:XML = null;
         var _loc2_:XML = new XML(param1);
         serverName = _loc2_.DefaultServer.@name;
         gameIp = _loc2_.DefaultServer.@gameIp;
         gamePort = _loc2_.DefaultServer.@gamePort;
         popularity = _loc2_.DefaultServer.@popularity;
         chatIp = _loc2_.DefaultServer.@chatIp;
         chatPort = _loc2_.DefaultServer.@chatPort;
         guestGameIp = gameIp;
         guestGamePort = gamePort;
         guestChatIp = chatIp;
         guestChatPort = chatPort;
         var _loc4_:XMLList = _loc2_.ServerList.children();
         g_serverList = new Array();
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            _loc5_ = 0;
         }
         else
         {
            _loc5_ = 0;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length())
         {
            g_serverList.push({
               "id":_loc4_[_loc3_].@id,
               "name":_loc4_[_loc3_].@name,
               "gameIp":_loc4_[_loc3_].@gameIp,
               "gamePort":_loc4_[_loc3_].@gamePort,
               "popularity":_loc4_[_loc3_].@popularity,
               "chatIp":_loc4_[_loc3_].@chatIp,
               "chatPort":_loc4_[_loc3_].@chatPort,
               "byid":_loc4_[_loc3_].@byid,
               "show":_loc5_
            });
            _loc3_++;
         }
         g_serverList.sortOn(["id"],Array.NUMERIC);
         g_loginList = new Array();
         if(_loc2_.LoginServerList != null)
         {
            _loc6_ = _loc2_.LoginServerList.children();
            _loc3_ = 0;
            while(_loc3_ < _loc6_.length())
            {
               g_loginList.push({
                  "Ip":_loc6_[_loc3_].@Ip,
                  "Port":_loc6_[_loc3_].@Port
               });
               _loc3_++;
            }
         }
         g_logServer = new ServerData();
         if(_loc2_.LogServerList != null)
         {
            _loc7_ = _loc2_.LogServerList.children()[0];
            if(Boolean(_loc7_))
            {
               g_logServer.ip = _loc7_.@Ip;
               g_logServer.port = _loc7_.@Port;
            }
            else
            {
               g_logServer.ip = "113.107.161.101";
               g_logServer.port = 5940;
            }
         }
         param1 = null;
      }
      
      public static function updateShowList(param1:Array) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = getServerInfo(param1[_loc2_].id);
            _loc3_.show = 1;
            _loc3_.popularity = param1[_loc2_].popularity;
            _loc2_++;
         }
      }
      
      public static function onGameSvrOnline(param1:int, param2:String, param3:int) : void
      {
         var _loc4_:Object = getServerInfo(param1);
         if(Boolean(_loc4_))
         {
            _loc4_.show = 1;
            _loc4_.popularity = 1;
            _loc4_.gameIp = param2;
            _loc4_.gamePort = param3;
         }
         else
         {
            _loc4_ = {
               "id":param1,
               "gameIp":param2,
               "gamePort":param3,
               "popularity":1,
               "byid":param1,
               "show":1
            };
            serverList.push(_loc4_);
            serverList.sortOn(["id"],Array.NUMERIC);
            updateServerName(Global.g_ResourcesManager.getResXML("propServerName"));
         }
      }
      
      public static function onGameSvrOffline(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < serverList.length)
         {
            if(int(serverList[_loc2_].id) == param1)
            {
               serverList[_loc2_].show = 0;
               break;
            }
            _loc2_++;
         }
      }
   }
}

