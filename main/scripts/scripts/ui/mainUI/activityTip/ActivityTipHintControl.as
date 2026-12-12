package ui.mainUI.activityTip
{
   import control.TimeManage;
   import flash.display.MovieClip;
   
   public class ActivityTipHintControl
   {
      
      private static var g_instance:ActivityTipHintControl;
      
      private var m_timeTipArr:Array;
      
      public function ActivityTipHintControl()
      {
         super();
      }
      
      public static function getInstance() : ActivityTipHintControl
      {
         if(!g_instance)
         {
            g_instance = new ActivityTipHintControl();
         }
         return g_instance;
      }
      
      public function pushTimeTip(param1:int, param2:MovieClip) : void
      {
         if(!m_timeTipArr)
         {
            m_timeTipArr = [];
            TimeManage.getInstance().add(1000,refreshTimeTip);
         }
         if(!m_timeTipArr[param1])
         {
            m_timeTipArr[param1] = new ActivityOneTip();
         }
         m_timeTipArr[param1].mcHint = param2;
      }
      
      public function pushActivityItem(param1:int, param2:String, param3:Function, param4:Function) : void
      {
         if(!m_timeTipArr)
         {
            m_timeTipArr = [];
            TimeManage.getInstance().add(1000,refreshTimeTip);
         }
         var _loc6_:ActivityOneTip = m_timeTipArr[param1];
         if(!_loc6_)
         {
            _loc6_ = new ActivityOneTip();
            m_timeTipArr[param1] = _loc6_;
         }
         var _loc5_:ActivityItem = new ActivityItem();
         _loc5_.showMsg = param2;
         _loc5_.checkCallback = param3;
         _loc5_.openCallback = param4;
         _loc6_.pushItem(_loc5_);
      }
      
      private function refreshTimeTip() : void
      {
         for each(var _loc1_:ActivityOneTip in m_timeTipArr)
         {
            _loc1_.checkOnce();
         }
      }
   }
}

