package control.catchCat
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import net.protocol.catchCat.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class CatchCatSendQuestionPanel extends F_window
   {
      
      private var m_mcConfirm:F_button;
      
      private var m_textQuestionContent:TextField;
      
      private var m_hasChanged:Boolean;
      
      public function CatchCatSendQuestionPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["CatchCat"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         m_textQuestionContent.text = "请在此写下你的谜题，不超过100个字。";
         m_hasChanged = false;
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_CatchCatSendQuestion_Mc") as MovieClip;
         m_mcConfirm = new F_button(m_mainView["fla_mcConfirm"] as SimpleButton);
         m_textQuestionContent = m_mainView["fla_textQuestionContent"] as TextField;
         m_textQuestionContent.maxChars = 100;
         m_textQuestionContent.text = "请在此写下你的谜题，不超过100个字。";
         m_mcConfirm.addEventListener("click",onConfirm);
         m_textQuestionContent.addEventListener("focusIn",onFocusIn);
         m_textQuestionContent.addEventListener("textInput",onInput);
         this.addEventListener("keyDown",onKeyDown);
         super.createChildren();
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.m_hasChanged)
         {
            _loc2_ = this.m_textQuestionContent.text;
            if(_loc2_.length < 6)
            {
               PromptControl.getInstance().autoDestroyText("字数太少了，请吧问题说详细一些。");
               return;
            }
            if(_loc2_.indexOf("谜题") == -1 && _loc2_.indexOf("謎題") == -1)
            {
               PromptControl.getInstance().autoDestroyText("题目格式不符合要求，请按照要求输入。");
               return;
            }
            if(_loc2_.indexOf("謎底") == -1 && _loc2_.indexOf("谜底") == -1)
            {
               PromptControl.getInstance().autoDestroyText("题目格式不符合要求，请按照要求输入。");
               return;
            }
            Send.sendSuggest(this.m_textQuestionContent.text);
         }
         this.windowClose();
      }
      
      private function onFocusIn(param1:FocusEvent) : void
      {
         if(!m_hasChanged)
         {
            m_textQuestionContent.text = "";
         }
      }
      
      private function onInput(param1:TextEvent) : void
      {
         m_hasChanged = true;
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
   }
}

