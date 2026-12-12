package ui.adventure
{
   import data.Adventure.AdventureData;
   import flash.display.SimpleButton;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import wx.core.IDataRenderer;
   import wx.core.ISelectable;
   
   public class AdventureHellBtn extends F_displayPlugin implements ISelectable, IDataRenderer
   {
      
      private var m_btn:F_button;
      
      private var m_data:AdventureData;
      
      public function AdventureHellBtn(param1:SimpleButton)
      {
         super(param1);
         m_btn = new F_button(param1);
      }
      
      public function get selected() : Boolean
      {
         return m_btn.selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_btn.selected = param1;
      }
      
      public function set data(param1:Object) : void
      {
         m_data = param1 as AdventureData;
         if(!m_data)
         {
            m_btn.visible = false;
            return;
         }
         m_btn.visible = true;
         m_btn.enabled = true;
         m_btn.appGrey(!m_data.enabled,false);
      }
      
      public function get data() : Object
      {
         return m_data;
      }
   }
}

