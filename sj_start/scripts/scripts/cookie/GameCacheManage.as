package cookie
{
   import control.TimeManage;
   import flash.external.ExternalInterface;
   
   public class GameCacheManage
   {
      
      private static var m_instance:GameCacheManage;
      
      private var m_saveCD:int = 15;
      
      private var m_canSave:Boolean = true;
      
      private var m_delaySave:Boolean = false;
      
      private var m_saveData:int = 0;
      
      private var m_cookieSOLong:CookieShared;
      
      public function GameCacheManage()
      {
         super();
         if(m_instance)
         {
            throw Error("单例出错");
         }
         this.init();
      }
      
      public static function getInstance() : GameCacheManage
      {
         if(!m_instance)
         {
            m_instance = new GameCacheManage();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_cookieSOLong = new CookieShared("SJ_GameSetStart",30 * 24 * 60 * 60);
      }
      
      public function saveLong() : void
      {
         if(this.m_canSave)
         {
            this.m_canSave = false;
            if(this.m_cookieSOLong.put("CacheDataLong",CacheData.getInstance().getLongObject()) == false)
            {
               this.m_delaySave = true;
               if(ExternalInterface.available)
               {
                  ExternalInterface.call("BehaviacSjsj","fail");
               }
            }
            TimeManage.getInstance().add(1000,this.onCDCompletedLong);
            if(ExternalInterface.available)
            {
               ExternalInterface.call("BehaviacSjsj","success");
            }
         }
         else
         {
            this.m_delaySave = true;
         }
      }
      
      private function onCDCompletedLong() : void
      {
         this.m_canSave = true;
         if(this.m_delaySave)
         {
            this.m_delaySave = false;
            this.saveLong();
         }
         TimeManage.getInstance().remove(this.onCDCompletedLong);
      }
      
      public function readDataLong() : Object
      {
         var _loc1_:Object = null;
         _loc1_ = this.m_cookieSOLong.get("CacheDataLong");
         if(!_loc1_)
         {
            _loc1_ = new Object();
         }
         return _loc1_;
      }
   }
}

