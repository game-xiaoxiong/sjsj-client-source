package func.mission.missionGuide
{
   import flash.events.Event;
   import module.ModuleWithProgressBar;
   
   public class MissionGuideControl extends ModuleWithProgressBar
   {
      
      private static var g_instance:MissionGuideControl;
      
      private var m_guideArr:Array;
      
      public function MissionGuideControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentGuideControl 是单例");
         }
         initData();
      }
      
      public static function getInstance() : MissionGuideControl
      {
         if(!g_instance)
         {
            g_instance = new MissionGuideControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         this.m_barType = 2;
         m_guideArr = [];
      }
      
      public function showGuide(param1:int) : void
      {
         if(!this.m_guideArr[param1])
         {
            this.m_guideArr[param1] = new OneMissionGuide(param1);
            (this.m_guideArr[param1] as OneMissionGuide).addEventListener("complete",onComplete);
            if(!this.m_isComplete)
            {
               if(!this.m_isLoading)
               {
                  this.startLoading();
               }
            }
            else
            {
               (this.m_guideArr[param1] as OneMissionGuide).showGuide(param1);
            }
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:int = (param1.target as OneMissionGuide).guideIndex;
         trace("任务指引",_loc2_,"结束");
      }
      
      private function startGuide() : void
      {
         var _loc1_:int = 0;
         for(var _loc2_:String in this.m_guideArr)
         {
            _loc1_ = int(_loc2_);
            if(m_guideArr[_loc1_])
            {
               (this.m_guideArr[_loc1_] as OneMissionGuide).showGuide(_loc1_);
            }
         }
      }
      
      private function startLoading() : void
      {
         this.loadSwf("DialogPanel",true);
         trace("开始加载新手指引美术资源");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         startGuide();
      }
   }
}

