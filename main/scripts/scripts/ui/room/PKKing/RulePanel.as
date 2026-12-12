package ui.room.PKKing
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class RulePanel extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_comeBackBtn:F_button;
      
      public function RulePanel(param1:MovieClip)
      {
         super();
         m_view = param1;
         m_view.visible = false;
         m_comeBackBtn = new F_button(m_view["fla_btnComeBack"]);
         m_comeBackBtn.addEventListener("click",onClosePanel);
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         m_view.visible = false;
      }
      
      public function openRulePanel() : void
      {
         m_view.visible = true;
      }
      
      public function closeRulePanel() : void
      {
         m_view.visible = false;
      }
   }
}

