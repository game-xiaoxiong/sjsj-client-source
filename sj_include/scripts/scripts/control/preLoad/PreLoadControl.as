package control.preLoad
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import control.load.ProxyLoadControl;
   import data.GameData;
   
   public class PreLoadControl implements IResetResource
   {
      
      private static var g_instance:PreLoadControl;
      
      private var m_resourceList:Array;
      
      public function PreLoadControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("PreLoadControl是单例");
         }
      }
      
      public static function getInstance() : PreLoadControl
      {
         if(!g_instance)
         {
            g_instance = new PreLoadControl();
         }
         return g_instance;
      }
      
      private function readXml() : void
      {
         var _loc3_:Object = null;
         if(Boolean(this.m_resourceList))
         {
            return;
         }
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("preLoad");
         var _loc2_:int = 1;
         this.m_resourceList = [];
         for each(_loc3_ in _loc1_)
         {
            if(!(_loc3_ is String))
            {
               this.m_resourceList.push(_loc3_);
            }
         }
      }
      
      public function startLoadNext() : void
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!GameData.me)
         {
            return;
         }
         if(staticCFG.isStopPreload)
         {
            return;
         }
         if(!this.m_resourceList)
         {
            this.readXml();
         }
         if(this.m_resourceList.length <= 0)
         {
            return;
         }
         if(staticCFG.currentFightArea == staticCFG.NULL_MODE)
         {
            while(this.m_resourceList.length > 0)
            {
               _loc1_ = this.m_resourceList.shift();
               _loc2_ = _loc1_["resource"];
               _loc3_ = int(_loc1_["level"]);
               _loc4_ = int(_loc1_["type"]);
               if(GameData.me.maxSoulLevel > _loc3_ && _loc3_ != 0)
               {
                  continue;
               }
               switch(_loc4_)
               {
                  case 0:
                     Global.g_ResourcesManager.loadingBitmap(_loc2_,this);
                     return;
                  case 1:
                     Global.g_ResourcesManager.loadingSwf(_loc2_,this);
                     return;
               }
            }
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(this.m_resourceList.length == 0)
         {
            Global.g_promptControl.debugText("预加载：已经加载完所有额外资源");
         }
         if(Boolean(param1))
         {
         }
         if(this.m_resourceList.length > 0)
         {
            ProxyLoadControl.getInstance().addPreLoadTimer();
         }
      }
   }
}

