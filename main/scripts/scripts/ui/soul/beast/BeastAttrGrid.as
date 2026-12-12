package ui.soul.beast
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class BeastAttrGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtHp:F_label;
      
      private var m_txtAtk:F_label;
      
      private var m_txtDef:F_label;
      
      public function BeastAttrGrid(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtHp = new F_label(m_content["fla_txtHp"]);
         m_txtAtk = new F_label(m_content["fla_txtAtk"]);
         m_txtDef = new F_label(m_content["fla_txtDef"]);
      }
      
      public function setData(param1:Array) : void
      {
         if(param1.length > 3)
         {
            m_txtHp.htmlText = param1[0] + "<font color=\'#00cc33\'>+" + param1[3] + "</font>";
         }
         else
         {
            m_txtHp.text = param1[0];
         }
         m_txtAtk.text = param1[1];
         m_txtDef.text = param1[2];
      }
   }
}

