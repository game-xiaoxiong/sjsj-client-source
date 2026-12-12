package func.sportsPrize.closingSpeech
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.blessingWall.BlessingMovingScreen;
   import func.blessingWall.BlessingWallControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   
   public class ClosingSpeech extends WindowPage
   {
      
      private const REWARD_LIST:int = 5;
      
      private var m_movingScreen:BlessingMovingScreen;
      
      private var m_btnAnnounce:SimpleButton;
      
      private var m_txtCount:F_label;
      
      private var m_arr:Array = [5,11,17,23,30];
      
      public function ClosingSpeech(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:F_absGrid = null;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(14);
         m_arr = String(_loc1_["Param1"]).split(",");
         m_movingScreen = new BlessingMovingScreen(m_content["fla_mcWallHolder"]);
         m_btnAnnounce = m_content["fla_btnAnnounce"];
         m_txtCount = new F_label(m_content["fla_txtAnnounceTimes"]);
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc3_ = new F_absGrid(_loc2_,m_content["fla_mcIcon" + (_loc2_ + 1)] as MovieClip);
            _loc3_.addOrUpdateIcon(BlessingWallControl.getInstance().getRewardByDay(m_arr[_loc2_]));
            _loc2_++;
         }
         m_txtCount.visible = false;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            m_movingScreen.startMoving();
         }
         else
         {
            m_movingScreen.stopMoving();
         }
      }
      
      override public function refresh(param1:int) : void
      {
         m_txtCount.text = BlessingWallControl.getInstance().blessingData.getSendBlessNum().toString();
      }
      
      override public function addInit() : void
      {
         m_btnAnnounce.addEventListener("click",onAnnounce);
      }
      
      override public function removeInit() : void
      {
         m_btnAnnounce.removeEventListener("click",onAnnounce);
      }
      
      private function onAnnounce(param1:MouseEvent) : void
      {
         BlessingWallControl.getInstance().openAnnouncePanel();
      }
   }
}

