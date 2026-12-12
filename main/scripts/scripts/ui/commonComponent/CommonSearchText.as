package ui.commonComponent
{
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.text.TextField;
   
   public class CommonSearchText
   {
      
      private var m_content:TextField;
      
      private var m_strDefault:String = "搜索...";
      
      private var m_updateCallback:Function;
      
      public function CommonSearchText(param1:TextField, param2:String)
      {
         super();
         m_content = param1;
         m_strDefault = param2;
         m_content.text = m_strDefault;
         m_content.addEventListener("change",onTextInput);
         m_content.addEventListener("focusIn",onTextFocusIn);
         m_content.addEventListener("focusOut",onTextFocusOut);
      }
      
      public function set strDefault(param1:String) : void
      {
         m_strDefault = param1;
      }
      
      public function set updateCallback(param1:Function) : void
      {
         m_updateCallback = param1;
      }
      
      protected function onTextFocusOut(param1:FocusEvent) : void
      {
         m_content.removeEventListener("change",onTextInput);
         if(m_content.text == "")
         {
            m_content.text = m_strDefault;
         }
         m_content.addEventListener("change",onTextInput);
      }
      
      protected function onTextFocusIn(param1:FocusEvent) : void
      {
         m_content.removeEventListener("change",onTextInput);
         if(m_content.text == m_strDefault || m_content.text == "")
         {
            m_content.text = "";
         }
         else
         {
            onTextInput();
         }
         m_content.addEventListener("change",onTextInput);
      }
      
      public function getContentStr() : String
      {
         if(m_content.text == m_strDefault)
         {
            return "";
         }
         return m_content.text;
      }
      
      protected function onTextInput(param1:Event = null) : void
      {
         var _loc2_:String = m_content.text;
         if(_loc2_ != m_strDefault)
         {
            m_updateCallback(_loc2_);
         }
      }
   }
}

