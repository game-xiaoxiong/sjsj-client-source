package ui.newReward
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class RewardHintPanel extends F_window
   {
      
      private var m_btnOk:F_button;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_mcArrow:MovieClip;
      
      private var m_textRewardItemName:F_label;
      
      private var m_textDescribe:F_label;
      
      public function RewardHintPanel()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_AdventureRewardHint_mc") as MovieClip;
         super();
         this.hasMask = true;
         this.layer = 9;
         initName();
      }
      
      private function initName() : void
      {
         m_btnOk = new F_button(m_mainView["fla_btnOk"] as SimpleButton);
         m_mcGrid = new F_absGrid(0,m_mainView["fla_mcGrid"] as MovieClip);
         m_textDescribe = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_mcArrow = m_mainView["fla_mcArrow"] as MovieClip;
         m_textRewardItemName = new F_label(m_mainView["fla_textRewardItemName"] as TextField);
         m_btnOk.addEventListener("click",onConfirm);
      }
      
      public function setItem(param1:PropBaseData, param2:String) : void
      {
         m_mcGrid.addOrUpdateIcon(param1);
         m_textRewardItemName.text = param1.name;
         this.m_textDescribe.text = param2;
      }
      
      override public function show() : void
      {
         this.x = 383;
         this.y = 170;
         super.show();
         this.m_mcArrow.gotoAndPlay(1);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_mcArrow.gotoAndStop(1);
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         this.hide();
      }
   }
}

