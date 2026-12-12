package func.anniversary.blessingWall
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.anniversary.AnniversaryModule;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_page;
   import uiComponent.text.F_label;
   
   public class AnniversaryBlessingWallPanel
   {
      
      private static const VOTE_COUNT:int = 3;
      
      private var m_content:MovieClip;
      
      private var m_mcPage:F_page;
      
      private var m_textRoad:F_label;
      
      private var m_evaluateVec:Vector.<AnniversaryOneEvaluate>;
      
      private var m_btnGift:F_button;
      
      private var m_movingScreen:AnniversaryBlessingWallMovingScreen;
      
      public function AnniversaryBlessingWallPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcPage = new F_page(m_content["fla_mcPage"] as MovieClip);
         m_textRoad = new F_label(m_content["fla_textRoad"] as TextField);
         m_btnGift = new F_button(m_content["fla_btnGift"] as SimpleButton);
         m_evaluateVec = new Vector.<AnniversaryOneEvaluate>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_evaluateVec.push(new AnniversaryOneEvaluate(m_content["fla_mcEvaluate" + (_loc1_ + 1)] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_movingScreen = new AnniversaryBlessingWallMovingScreen(m_content["fla_mcWallHolder"] as MovieClip);
         this.m_mcPage.maxPage = 12;
         m_mcPage.addEventListener("change",onChange);
         this.m_content.visible = false;
         m_btnGift.addEventListener("click",onGetReward);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         AnniversaryModule.getInstance().openChooseBlessPanel();
      }
      
      private function onChange(param1:Event) : void
      {
         this.refresh();
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(this.m_content.visible != param1)
         {
            this.m_content.visible = param1;
            if(param1)
            {
               this.m_movingScreen.startMoving();
            }
            else
            {
               this.m_movingScreen.stopMoving();
            }
         }
      }
      
      public function refresh(param1:int = 0) : void
      {
         var _loc3_:int = 0;
         if(param1 != 0 && param1 != 1)
         {
            return;
         }
         var _loc2_:int = int(this.m_mcPage.currentPage);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_evaluateVec[_loc3_].setCurrentMonth(_loc2_);
            _loc3_++;
         }
         this.m_textRoad.htmlText = AnniversaryModule.getInstance().getMonthDescribe(_loc2_);
      }
   }
}

