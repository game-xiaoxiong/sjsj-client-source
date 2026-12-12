package control.load
{
   import Loading.LoadingConf;
   import cfg.constCFG;
   import control.data.DataActionControl;
   import control.load.msg.AbsProxyMsg;
   import control.load.msg.ProxyMsgActivity;
   import control.load.msg.ProxyMsgBitmapData;
   import control.load.msg.ProxyMsgByteArray;
   import control.load.msg.ProxyMsgLocalSound;
   import control.load.msg.ProxyMsgMiniGame;
   import control.load.msg.ProxyMsgModule;
   import control.load.msg.ProxyMsgSound;
   import control.load.msg.ProxyMsgSwf;
   import data.ActionData;
   import data.versionData.Version;
   import flash.utils.Dictionary;
   
   public final class ProxyMsgControl
   {
      
      private static var g_instance:ProxyMsgControl;
      
      private var m_proxyMsgDic:Dictionary;
      
      private var m_proxyActDataDic:Dictionary;
      
      private var m_proxySound:Dictionary;
      
      private var cacheDic:Dictionary;
      
      private var m_reloadRes:Dictionary;
      
      public function ProxyMsgControl()
      {
         super();
         this.m_proxyMsgDic = new Dictionary();
         this.m_proxyActDataDic = new Dictionary();
         this.m_proxySound = new Dictionary();
         this.m_reloadRes = new Dictionary();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.initReloadRes();
      }
      
      public static function getInstance() : ProxyMsgControl
      {
         if(g_instance == null)
         {
            g_instance = new ProxyMsgControl();
         }
         return g_instance;
      }
      
      private function initReloadRes() : void
      {
         var _loc3_:XML = null;
         var _loc1_:XML = LoadingConf.g_resManager.getResXML("reloadResource");
         var _loc2_:XMLList = _loc1_.item;
         for each(_loc3_ in _loc2_)
         {
            this.m_reloadRes["resource/dynamic/" + String(_loc3_.@name)] = _loc3_.@version;
         }
         _loc1_ = LoadingConf.g_resManager.getResXML("reloadSound");
         _loc2_ = _loc1_.item;
         for each(_loc3_ in _loc2_)
         {
            this.m_reloadRes["resource/sound/" + String(_loc3_.@name)] = _loc3_.@version;
         }
      }
      
      private function sendProxyBtdMsg(param1:int, param2:String, param3:Object, param4:IResetResource = null, param5:int = 0, param6:int = 1, param7:String = "") : IProxyMsg
      {
         var _loc8_:IProxyMsg = this.m_proxyMsgDic[param7];
         if(_loc8_ == null)
         {
            _loc8_ = this.getProxyMsg(param6);
            _loc8_.type = param1;
            _loc8_.name = param7;
            _loc8_.fileDir = this.getFileDirByNameAndType(param1,param7);
            _loc8_.url = this.getURLAndVersion(param2,param1);
            _loc8_.param = param3;
            _loc8_.filterColor = param5;
            this.m_proxyMsgDic[param7] = _loc8_;
            if(Boolean(param4))
            {
               _loc8_.pushResetResource(param4);
            }
            ProxyLoadControl.getInstance().addProxyMsg(_loc8_);
         }
         else if(Boolean(param4))
         {
            _loc8_.pushResetResource(param4);
         }
         return _loc8_;
      }
      
      private function getURLAndVersion(param1:String, param2:int) : String
      {
         var _loc3_:String = null;
         if(!LoadingConf.g_releaseVer)
         {
            _loc3_ = param1;
         }
         else if(LoadingConf.g_releaseVer && LoadingConf.g_insideVer)
         {
            _loc3_ = param1 + "?v=" + Math.random();
         }
         else if(Boolean(this.m_reloadRes[param1]))
         {
            if(!this.isMD5Version(param2))
            {
               _loc3_ = param1 + "?v=" + this.m_reloadRes[param1];
            }
         }
         else
         {
            _loc3_ = param1;
         }
         return _loc3_;
      }
      
      private function isMD5Version(param1:int) : Boolean
      {
         switch(param1)
         {
            case constCFG.PROXY_RESOURCE_ACTIVITY:
            case constCFG.PROXY_RESOURCE_NEWSPAPER:
            case constCFG.PROXY_RESOURCE_MINIGAME:
               return true;
            default:
               return false;
         }
      }
      
      public function removeProxyMsg(param1:IProxyMsg) : void
      {
         delete this.m_proxyMsgDic[param1.name];
      }
      
      public function getProxyActionData(param1:int, param2:ActionData) : ActionData
      {
         var _loc3_:ActionData = null;
         var _loc4_:ActionData = null;
         if(this.m_proxyActDataDic[param2] == null)
         {
            _loc3_ = DataActionControl.getInstance().getActionData(constCFG.ACT_PROXY,-1,param1);
            if(param2 == null)
            {
               return null;
            }
            _loc4_ = param2.clone();
            _loc4_.m_cName = _loc3_.m_cName;
            _loc4_.m_width = _loc3_.m_width;
            _loc4_.m_x = _loc3_.m_x;
            _loc4_.m_y = _loc3_.m_y;
            this.m_proxyActDataDic[param2] = _loc4_;
         }
         return this.m_proxyActDataDic[param2];
      }
      
      public function sendProxyMsg(param1:int, param2:String, param3:IResetResource = null, param4:Object = null, param5:int = 0, param6:int = 1) : IProxyMsg
      {
         var _loc7_:String = null;
         param2 = this.getCacheName(param2);
         _loc7_ = this.getURLByNameAndType(param1,param2);
         if(Boolean(_loc7_))
         {
            return this.sendProxyBtdMsg(param1,_loc7_,param4,param3,param5,param6,param2);
         }
         return null;
      }
      
      public function getFileDirByNameAndType(param1:int, param2:String) : String
      {
         var _loc3_:String = null;
         switch(param1)
         {
            case constCFG.PROXY_RESOURCE_UI:
            case constCFG.PROXY_RESOURCE_NPC:
            case constCFG.PROXY_RESOURCE_MAP_BG:
            case constCFG.PROXY_RESOURCE_MAP_ITEM:
            case constCFG.PROXY_RESOURCE_PLAYER:
            case constCFG.PROXY_RESOURCE_PLAYER_OTHER_PART:
            case constCFG.PROXY_RESOURCE_MONSTER:
            case constCFG.PROXY_RESOURCE_SHOOT_ITEM:
            case constCFG.PROXY_RESOURCE_SKILL:
            case constCFG.PROXY_RESOURCE_MAP_EFFECT:
            case constCFG.PROXY_RESOURCE_ICON:
            case constCFG.PROXY_DYNAMIC:
               _loc3_ = "resource/dynamic/" + param2;
               break;
            case constCFG.PROXY_RESOURCE_SOUND:
               _loc3_ = "resource/sound/" + param2 + ".mp3";
               break;
            case constCFG.PROXY_RESOURCE_ACTIVITY:
            case constCFG.PROXY_RESOURCE_NEWSPAPER:
               _loc3_ = "resource/dynamic/" + param2 + ".swf";
               if(!LoadingConf.g_releaseVer)
               {
                  _loc3_ = "resource/dynamic/" + param2 + ".swf";
               }
               else
               {
                  _loc3_ = "resource/moduleRes/" + param2 + "_" + this.m_reloadRes[_loc3_] + ".swf";
               }
               break;
            case constCFG.PROXY_RESOURCE_MODULE:
               _loc3_ = Version.replaceUrl(param2 + ".swf");
               break;
            case constCFG.PROXY_RESOURCE_MINIGAME:
               _loc3_ = "resource/dynamic/" + param2 + ".swf";
               if(!LoadingConf.g_releaseVer)
               {
                  _loc3_ = "resource/dynamic/" + param2 + ".swf";
               }
               else
               {
                  _loc3_ = "resource/moduleRes/" + param2 + "_" + this.m_reloadRes[_loc3_] + ".swf";
               }
               break;
            case constCFG.PROXY_VIDEO:
               _loc3_ = "resource/video/" + param2;
               break;
            case constCFG.PROXY_LOCAL:
               _loc3_ = param2;
               break;
            default:
               _loc3_ = "resource/dynamic/" + param2;
         }
         return _loc3_;
      }
      
      public function getURLByNameAndType(param1:int, param2:String) : String
      {
         var _loc3_:String = null;
         switch(param1)
         {
            case constCFG.PROXY_RESOURCE_UI:
            case constCFG.PROXY_RESOURCE_NPC:
            case constCFG.PROXY_RESOURCE_MAP_BG:
            case constCFG.PROXY_RESOURCE_MAP_ITEM:
            case constCFG.PROXY_RESOURCE_PLAYER:
            case constCFG.PROXY_RESOURCE_PLAYER_OTHER_PART:
            case constCFG.PROXY_RESOURCE_MONSTER:
            case constCFG.PROXY_RESOURCE_SHOOT_ITEM:
            case constCFG.PROXY_RESOURCE_SKILL:
            case constCFG.PROXY_RESOURCE_MAP_EFFECT:
            case constCFG.PROXY_RESOURCE_ICON:
            case constCFG.PROXY_DYNAMIC:
               _loc3_ = "resource/dynamic/" + param2;
               break;
            case constCFG.PROXY_RESOURCE_SOUND:
               _loc3_ = "resource/sound/" + param2 + ".mp3";
               break;
            case constCFG.PROXY_RESOURCE_ACTIVITY:
            case constCFG.PROXY_RESOURCE_NEWSPAPER:
               _loc3_ = "resource/dynamic/" + param2 + ".swf";
               if(!LoadingConf.g_releaseVer)
               {
                  _loc3_ = "resource/dynamic/" + param2 + ".swf";
               }
               else
               {
                  _loc3_ = "resource/moduleRes/" + param2 + "_" + this.m_reloadRes[_loc3_] + ".swf";
               }
               break;
            case constCFG.PROXY_RESOURCE_MODULE:
               _loc3_ = Version.replaceUrl(param2 + ".swf");
               break;
            case constCFG.PROXY_RESOURCE_MINIGAME:
               _loc3_ = "resource/dynamic/" + param2 + ".swf";
               if(!LoadingConf.g_releaseVer)
               {
                  _loc3_ = "resource/dynamic/" + param2 + ".swf";
               }
               else
               {
                  _loc3_ = "resource/moduleRes/" + param2 + "_" + this.m_reloadRes[_loc3_] + ".swf";
               }
               break;
            case constCFG.PROXY_VIDEO:
               _loc3_ = "resource/video/" + param2;
               break;
            case constCFG.PROXY_LOCAL:
               _loc3_ = param2;
               break;
            default:
               _loc3_ = "resource/dynamic/" + param2;
         }
         _loc3_ += Version.getVersionName();
         return Version.replaceVersioinUrl(_loc3_);
      }
      
      public function getDynamicByIndex(param1:String) : String
      {
         var _loc2_:XML = LoadingConf.g_resManager.getResXML("resourceHash");
         var _loc3_:XMLList = _loc2_..file;
         var _loc4_:XML = null;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.@index == param1)
            {
               return _loc4_.@name;
            }
         }
         return "";
      }
      
      public function getCacheName(param1:String) : String
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         var _loc4_:XML = null;
         if(!this.cacheDic)
         {
            _loc2_ = LoadingConf.g_resManager.getResXML("resourceHash");
            if(!_loc2_)
            {
               return param1;
            }
            this.cacheDic = new Dictionary();
            _loc3_ = _loc2_..file;
            for each(_loc4_ in _loc3_)
            {
               _loc6_ = _loc4_.@name;
               _loc5_ = _loc4_.@index;
               if(_loc5_ != "")
               {
                  this.cacheDic[_loc6_] = _loc5_;
               }
            }
            _loc2_ = LoadingConf.g_resManager.getResXML("resourceEmpty");
            _loc3_ = _loc2_..file;
            for each(_loc4_ in _loc3_)
            {
               _loc6_ = _loc4_.@name;
               _loc5_ = _loc4_.@index;
               if(_loc5_ != "")
               {
                  this.cacheDic[_loc6_] = _loc5_;
               }
            }
         }
         if(!this.cacheDic[param1])
         {
            this.cacheDic[param1] = param1;
         }
         return this.cacheDic[param1];
      }
      
      public function getProxyMsg(param1:int) : IProxyMsg
      {
         var _loc2_:IProxyMsg = null;
         switch(param1)
         {
            case AbsProxyMsg.RESOURCE_TYPE_BYTE:
               _loc2_ = new ProxyMsgByteArray();
               break;
            case AbsProxyMsg.RESOURCE_TYPE_BITMAP:
               _loc2_ = new ProxyMsgBitmapData();
               break;
            case AbsProxyMsg.RESOURCE_TYPE_SWF:
               _loc2_ = new ProxyMsgSwf();
               break;
            case AbsProxyMsg.RESOURCE_TYPE_SOUND:
               _loc2_ = new ProxyMsgSound();
               break;
            case AbsProxyMsg.RESOURCE_TYPE_ACTIVITY:
               _loc2_ = new ProxyMsgActivity();
               break;
            case AbsProxyMsg.RESOURCE_TYPE_MODULE:
               _loc2_ = new ProxyMsgModule();
               break;
            case AbsProxyMsg.RESOURCE_TYPE_MINIGAME:
               _loc2_ = new ProxyMsgMiniGame();
               break;
            case AbsProxyMsg.RESOURCE_LOCAL_SOUND:
               _loc2_ = new ProxyMsgLocalSound();
               break;
            default:
               throw Error("没有该远程加载类型");
         }
         return _loc2_;
      }
   }
}

