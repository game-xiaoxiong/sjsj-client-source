package debug
{
   import Loading.LoadingConf;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class DebugTime
   {
      
      private static var g_instance:DebugTime;
      
      private var m_timeDic:Dictionary;
      
      public function DebugTime()
      {
         super();
         this.m_timeDic = new Dictionary();
      }
      
      public static function getInstance() : DebugTime
      {
         if(!g_instance)
         {
            g_instance = new DebugTime();
         }
         return g_instance;
      }
      
      public function startTest(param1:String) : void
      {
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            this.m_timeDic[param1] = getTimer();
         }
      }
      
      public function showTime(param1:String, param2:Boolean = false, param3:int = 0) : int
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            if(!this.m_timeDic[param1])
            {
               throw new Error(param1 + "的debug时间未设置");
            }
            _loc4_ = getTimer();
            _loc5_ = _loc4_ - this.m_timeDic[param1];
            if(param2 && _loc5_ > param3)
            {
            }
            return _loc5_;
         }
         return 0;
      }
   }
}

