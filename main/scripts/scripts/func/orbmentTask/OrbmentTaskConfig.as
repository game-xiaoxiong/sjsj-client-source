package func.orbmentTask
{
   import cfg.Global;
   
   public class OrbmentTaskConfig
   {
      
      private static var g_instance:OrbmentTaskConfig;
      
      private var m_orbmentTask:Array;
      
      private var m_checkIsOrbmentTaskArr:Array = [];
      
      public function OrbmentTaskConfig()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentTaskConfig是单例");
         }
      }
      
      public static function getInstance() : OrbmentTaskConfig
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentTaskConfig();
         }
         return g_instance;
      }
      
      private function initSynthArr() : void
      {
         var _loc5_:Object = null;
         var _loc1_:OneOrbmentTask = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentTask");
         this.m_orbmentTask = [];
         for each(_loc5_ in _loc3_)
         {
            if(_loc5_ && !(_loc5_ is String))
            {
               _loc1_ = new OneOrbmentTask(_loc5_);
               m_orbmentTask[_loc1_.id - 1] = _loc1_;
               _loc4_ = 0;
               while(_loc4_ < _loc1_.passArr.length)
               {
                  _loc2_ = int(_loc1_.passArr[_loc4_]);
                  m_checkIsOrbmentTaskArr[_loc2_] = 1;
                  _loc4_++;
               }
            }
         }
      }
      
      public function checkIsOrbmentTask(param1:int) : Boolean
      {
         return m_checkIsOrbmentTaskArr[param1] == 1;
      }
      
      public function getOneOrbmentTask(param1:int) : OneOrbmentTask
      {
         if(!this.m_orbmentTask)
         {
            this.initSynthArr();
         }
         return this.m_orbmentTask[param1 - 1] as OneOrbmentTask;
      }
   }
}

