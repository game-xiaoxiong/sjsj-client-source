package func.catchAGhost.ui
{
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class MixPanel extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_btnGo1:F_button;
      
      private var m_btnGo2:F_button;
      
      private var m_btnMix:F_button;
      
      private var m_gridComb1:F_absGrid;
      
      private var m_gridComb2:F_absGrid;
      
      private var m_pd1:int = 0;
      
      private var m_pd2:int = 0;
      
      private var m_pd3:int = 0;
      
      private var m_gridSlake:F_absGrid;
      
      public function MixPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_gridComb1 = new F_absGrid(0,m_content["fla_gridComb1"]);
         m_gridComb1.addOrUpdateIconByPropId(30206);
         m_gridComb2 = new F_absGrid(0,m_content["fla_gridComb2"]);
         m_gridComb2.addOrUpdateIconByPropId(30205);
         m_gridSlake = new F_absGrid(0,m_content["fla_gridSlavecomb"]);
         m_gridSlake.addOrUpdateIconByPropId(30207);
         m_btnMix = new F_button(m_content["fla_btnMix"] as SimpleButton);
         m_btnMix.addEventListener("click",onBtnMixClicked);
         m_btnGo1 = new F_button(m_content["fla_btnGo1"] as SimpleButton);
         m_btnGo1.addEventListener("click",onBtnGoClicked1);
         m_btnGo2 = new F_button(m_content["fla_btnGo2"] as SimpleButton);
         m_btnGo2.addEventListener("click",onBtnGoClicked2);
      }
      
      public function update() : void
      {
         if(CacheData.getInstance().getCache("NEWSTORY_SIMAZHAO_FirstPageEND") != 2)
         {
            NewStoryModule.getInstance().startStory(300721);
            CacheData.getInstance().setCache("NEWSTORY_SIMAZHAO_FirstPageEND",2);
         }
         var _loc1_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         m_pd1 = _loc1_.getAvatarNum(30206);
         m_gridComb1.setForceIconText(this.m_pd1 + "/70");
         m_pd2 = _loc1_.getAvatarNum(30205);
         m_gridComb2.setForceIconText(this.m_pd2 + "/105");
         m_pd3 = _loc1_.getAvatarNum(30207);
         m_gridSlake.setForceIconText(this.m_pd3 + "/1");
      }
      
      private function onBtnMixClicked(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().requestgetSlake();
      }
      
      private function onBtnGoClicked1(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(180412);
         CatchAGhostControl.getInstance().closeBombPanel();
      }
      
      private function onBtnGoClicked2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(180402);
         CatchAGhostControl.getInstance().closeBombPanel();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
   }
}

