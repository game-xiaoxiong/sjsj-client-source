package func.anniversary.handBookTask
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   public class AnniversaryHandBookTaskPanel
   {
      
      private static const TASK_COUNT:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_taskVec:Vector.<AnniversaryOneHandBookTask>;
      
      private var m_control:AnniversaryHandBookControl;
      
      private var m_btnPuzzleReward:SimpleButton;
      
      public function AnniversaryHandBookTaskPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:AnniversaryOneHandBookTask = null;
         m_control = AnniversaryHandBookControl.getInstance();
         m_taskVec = new Vector.<AnniversaryOneHandBookTask>();
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            _loc2_ = new AnniversaryOneHandBookTask(m_content["fla_HandBookTask" + (_loc1_ + 1)]);
            _loc2_.setData(m_control.getTaskDataByIndex(_loc1_));
            m_taskVec.push(_loc2_);
            _loc1_++;
         }
         m_btnPuzzleReward = m_content["fla_btnPuzzleReward"] as SimpleButton;
         m_btnPuzzleReward.addEventListener("click",onPuzzleReward);
      }
      
      private function onPuzzleReward(param1:MouseEvent) : void
      {
         AnniversaryHandBookControl.getInstance().openPuzzleRewardPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function refresh(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            m_taskVec[_loc2_].resetData(m_control.getTaskDataByIndex(_loc2_));
            _loc2_++;
         }
      }
   }
}

