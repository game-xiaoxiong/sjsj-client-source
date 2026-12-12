package func.weddingSnow.ui.snowIsland
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dragonGame.DragonGameController;
   import func.weddingSnow.WeddingSnowControl;
   import func.weddingSnow.data.WeddingIslandData;
   import func.weddingSnow.protocal.WeddingIslandSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class WeddingCatchRedPanel extends CommonWindow
   {
      
      private var m_btnStart:SimpleButton;
      
      private var m_txtLeaveTime:TextField;
      
      public function WeddingCatchRedPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnStart = m_mainView["fla_btnStart"];
         m_txtLeaveTime = m_mainView["fla_txtLeaveTime"];
         m_btnStart.addEventListener("click",onMouseClick);
      }
      
      private function checkCanPlay() : Boolean
      {
         var _loc1_:WeddingIslandData = WeddingSnowControl.getInstance().dataIsland;
         return _loc1_.catchRedLeaveTime > 0;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var requestScore:* = function(param1:int):void
         {
            WeddingIslandSend.request_catch_commit(param1);
         };
         if(!checkCanPlay())
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("没有次数了，请明天再来");
            return;
         }
         DragonGameController.getInstance().openGamePanel(requestScore);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingCatchRed";
         mainViewClass = "WeddingCatchRed_Start_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc1_:WeddingIslandData = WeddingSnowControl.getInstance().dataIsland;
         m_txtLeaveTime.text = _loc1_.catchRedLeaveTime.toString();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

