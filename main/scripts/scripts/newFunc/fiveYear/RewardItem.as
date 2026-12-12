package newFunc.fiveYear
{
   import flash.display.MovieClip;
   
   public class RewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcState:MovieClip;
      
      public function RewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcState = m_content["fla_mcGiftState"];
         m_mcState.gotoAndStop(1);
      }
      
      public function update() : void
      {
         m_mcState.gotoAndStop(1);
         var _loc1_:Array = FiveYearControl.getInstance().m_lotteryRewardList;
         if(_loc1_.length > 0 && _loc1_[m_index - 1] != null)
         {
            if(_loc1_[m_index - 1] == 1)
            {
               m_mcState.gotoAndStop(2);
            }
            if(_loc1_[m_index - 1] == 2)
            {
               m_mcState.gotoAndStop(3);
            }
         }
      }
      
      public function isShow(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

