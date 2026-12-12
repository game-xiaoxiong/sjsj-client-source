package ui.commonComponent
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class CommonCheckBox extends EventDispatcher
   {
      
      private var m_content:MovieClip;
      
      private var m_mcGou:MovieClip;
      
      private var m_isSelected:Boolean;
      
      public function CommonCheckBox(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_mcGou = m_content["fla_mcGou"];
         m_isSelected = false;
         m_mcGou.visible = false;
         m_content.buttonMode = true;
         m_content.addEventListener("click",onMouseClick);
      }
      
      public function set enable(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.addEventListener("click",onMouseClick);
         }
         else
         {
            m_isSelected = false;
            m_mcGou.visible = false;
            m_content.removeEventListener("click",onMouseClick);
         }
      }
      
      public function get isSelected() : Boolean
      {
         return m_isSelected;
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         m_mcGou.visible = !m_mcGou.visible;
         m_isSelected = m_mcGou.visible;
         dispatchEvent(param1);
      }
      
      public function select() : void
      {
         if(m_isSelected)
         {
            return;
         }
         m_isSelected = true;
         m_mcGou.visible = true;
      }
      
      public function unSelect() : void
      {
         m_isSelected = false;
         m_mcGou.visible = false;
      }
   }
}

