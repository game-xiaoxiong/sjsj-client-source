package ui.vip
{
   import cfg.Global;
   import data.GameData;
   import data.vip.VipEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class GPContinuePanel extends CommonSubUI
   {
      
      private var m_txtMyname:TextField;
      
      private var m_btnContinue:SimpleButton;
      
      public function GPContinuePanel(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtMyname = m_content["fla_textPlayerName"];
         m_btnContinue = m_content["fla_btnRenew"];
         m_btnContinue.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         m_parentPanel.hide();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_txtMyname.text = GameData.me.name;
      }
   }
}

