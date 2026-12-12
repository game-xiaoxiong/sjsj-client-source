package ui.godSelected.panel
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.godSelected.Send;
   import ui.godSelected.GodSelectedControl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   import utils.CommonUtils;
   
   public class CharmsPanel extends F_window
   {
      
      private var m_btnGet:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_btnHasGet:F_button;
      
      public function CharmsPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_layer = 8;
         m_resourceList = ["CharmsUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("WeaponGhost_CharmsUI_Main") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         addEvent();
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeEvent();
      }
      
      private function initPanel() : void
      {
         m_btnGet = new F_button(m_mainView["fla_btnGet"]);
         m_btnGo = new F_button(m_mainView["fla_btnGo"]);
         m_btnHasGet = new F_button(m_mainView["fla_btnHasGet"]);
         m_btnHasGet.enabled = false;
         addEvent();
      }
      
      private function addEvent() : void
      {
         m_btnGet.addEventListener("click",onClick);
         m_btnGo.addEventListener("click",onClickGo);
      }
      
      private function removeEvent() : void
      {
         m_btnGet.removeEventListener("click",onClick);
         m_btnGo.removeEventListener("click",onClickGo);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         Send.requestUnequipSpiritEWARD();
      }
      
      private function onClickGo(param1:MouseEvent) : void
      {
         this.hide();
         SoulControl.getInstance().switchTab(3);
      }
      
      public function updateData() : void
      {
         if(m_btnGo == null)
         {
            return;
         }
         var _loc1_:int = GodSelectedControl.getInstance().charmState;
         if(_loc1_ == 0)
         {
            m_btnGet.visible = true;
            m_btnHasGet.visible = false;
         }
         else
         {
            m_btnGet.visible = false;
            m_btnHasGet.visible = true;
         }
      }
   }
}

