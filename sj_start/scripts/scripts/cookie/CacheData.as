package cookie
{
   import flash.events.EventDispatcher;
   
   public class CacheData extends EventDispatcher
   {
      
      private static var m_instance:CacheData;
      
      private static const SelectServerEff:String = "SelectServerStart";
      
      private var m_dataLong:Object;
      
      public function CacheData()
      {
         super();
         this.init();
      }
      
      public static function getInstance() : CacheData
      {
         if(!m_instance)
         {
            m_instance = new CacheData();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_dataLong = GameCacheManage.getInstance().readDataLong();
      }
      
      public function getLongObject() : Object
      {
         return this.m_dataLong;
      }
      
      public function get SelectServerEffState() : Boolean
      {
         if(this.m_dataLong[SelectServerEff])
         {
            return Boolean(this.m_dataLong[SelectServerEff]);
         }
         return false;
      }
      
      public function set SelectServerEffState(param1:Boolean) : void
      {
         this.m_dataLong[SelectServerEff] = param1;
         GameCacheManage.getInstance().saveLong();
      }
   }
}

