package newFunc.beastWordMap
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   
   public class BeastTipPanel extends Sprite
   {
      
      private var m_mainView:MovieClip;
      
      private var m_mainViewTip:MovieClip;
      
      private var m_mcBeastInfo:MovieClip;
      
      public var m_btnExit:F_button;
      
      public var m_btnBeastTip:F_button;
      
      public var openTip:Boolean = false;
      
      public function BeastTipPanel()
      {
         super();
         initBeastTip();
         initNormal();
      }
      
      private function initNormal() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_FollowView_Beast") as MovieClip;
         m_mainView.x = 216;
         m_mainView.y = 130;
         this.addChild(m_mainView);
         m_mainView.visible = openTip;
         m_mcBeastInfo = m_mainView["fla_mcBeastInfo"] as MovieClip;
         m_btnExit = new F_button(m_mainView["fla_btnExit"]);
         m_btnExit.addEventListener("click",onLeaveBtnClick);
      }
      
      private function initBeastTip() : void
      {
         m_mainViewTip = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_FollowView_BeastTip") as MovieClip;
         m_mainViewTip.x = 710;
         m_mainViewTip.y = 0;
         this.addChild(m_mainViewTip);
         m_btnBeastTip = new F_button(m_mainViewTip["fla_btnBeastTip"]);
         m_btnBeastTip.addEventListener("click",onBtnClick);
      }
      
      private function onLeaveBtnClick(param1:MouseEvent) : void
      {
         openTip = false;
         m_mainView.visible = openTip;
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         if(!m_mainView)
         {
            initNormal();
         }
         openTip = !openTip;
         m_mainView.visible = openTip;
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_mcBeastInfo.gotoAndStop(BeastWorldControl.getInstance().tipPanelPage);
      }
   }
}

