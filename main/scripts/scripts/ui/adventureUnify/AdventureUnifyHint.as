package ui.adventureUnify
{
   import cfg.Global;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class AdventureUnifyHint extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_txtName:F_label;
      
      public function AdventureUnifyHint()
      {
         super();
         this.hasMask = true;
         this.layer = 9;
      }
      
      override protected function createChildren() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_Unify_TalkWithKing_Mc") as MovieClip;
         m_content.x = 200;
         m_content.y = 50;
         m_content.gotoAndStop(GameData.me.country);
         m_closeBtn = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_closeBtn.addEventListener("click",onClose);
         m_txtName = new F_label(m_content["fla_txtPlayerName"] as TextField);
         m_txtName.text = GameData.me.name;
         addElement(m_content);
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
      }
   }
}

