package debuge.newstoryediter
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.system.System;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class NewStoryShowXML
   {
      
      private var m_mcView:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_showlabel:TextField;
      
      private var m_btnExc:F_button;
      
      private var m_strContent:String;
      
      public function NewStoryShowXML(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_btnClose = new F_button(m_mcView["fla_btnClose"]);
         m_btnClose.addEventListener("click",onClose);
         m_showlabel = m_mcView["fla_txtShowXML"];
         m_btnExc = new F_button(m_mcView["fla_btnCopy"]);
         m_btnExc.addEventListener("click",onToExc);
      }
      
      public function showOrHide(param1:Boolean) : void
      {
         m_mcView.visible = param1;
      }
      
      public function updateXMLContent(param1:String) : void
      {
         showOrHide(true);
         m_showlabel.htmlText = param1;
         m_showlabel.height = m_showlabel.textHeight;
         m_strContent = param1;
         m_mcView["fla_mcGB"].height = m_showlabel.height + 40;
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         showOrHide(false);
      }
      
      private function onToExc(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc4_:Array = m_strContent.split(/\n/);
         var _loc5_:String = "";
         for each(var _loc3_:String in _loc4_)
         {
            _loc2_ = _loc3_.split(/=/);
            if(_loc2_.length > 1)
            {
               _loc5_ += String(_loc2_[1]) + "\t";
            }
            else
            {
               _loc5_ += "\t";
            }
         }
         System.setClipboard(_loc5_);
         PromptControl.getInstance().debugText("复制成功，可以粘贴到wps表格中了哦");
      }
   }
}

