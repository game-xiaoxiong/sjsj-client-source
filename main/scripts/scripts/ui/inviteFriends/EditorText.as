package ui.inviteFriends
{
   import common.MaskWord;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.text.TextField;
   import uiComponent.text.F_limitLengthInput;
   
   public class EditorText extends F_limitLengthInput
   {
      
      private var m_view:TextField;
      
      private var maskWord:MaskWord;
      
      private var str:String;
      
      public function EditorText(param1:TextField)
      {
         super(param1);
         m_view = param1;
         maskWord = new MaskWord();
         m_view.addEventListener("focusOut",onSaveText);
         m_view.addEventListener("change",onChangeText);
      }
      
      private function onChangeText(param1:Event) : void
      {
         str = maskWord.KeyWord(m_view.text);
         str = str.replace("*","");
         m_view.htmlText = "<font color=\'#0000FF\'>" + str + "</font>";
      }
      
      private function onSaveText(param1:FocusEvent) : void
      {
         m_view.htmlText = "<font color=\'#000000\'>" + m_view.text + "</font>";
         editorOrNot(false);
      }
      
      public function editorOrNot(param1:Boolean) : void
      {
         m_view.mouseEnabled = param1;
         m_view.selectable = param1;
      }
   }
}

