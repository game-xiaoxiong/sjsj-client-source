package debuge.GMCommand.ui
{
   import cfg.Global;
   import debuge.DebugeClient;
   import debuge.GMCommand.Control.CommandModule;
   import debuge.GMCommand.data.CommandConfigData;
   import debuge.GMCommand.data.CommandConfigDataItem;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.system.System;
   import flash.text.TextField;
   import net.protocol.chat.Send;
   import ui.commonComponent.CommonMcButton;
   import ui.prompt.PromptControl;
   
   public class CommandIO
   {
      
      private var m_content:MovieClip;
      
      private var m_txtInput:TextField;
      
      private var m_txtOutput:TextField;
      
      private var m_txtSearch:TextField;
      
      private var m_btnRun:CommonMcButton;
      
      private var m_btnClear:CommonMcButton;
      
      private var m_btnCopy:CommonMcButton;
      
      private var m_mcBtnRun:MovieClip;
      
      public function CommandIO(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_txtInput = m_content["fla_txtInput"];
         m_txtInput.text = "";
         m_txtInput.multiline = true;
         m_txtInput.wordWrap = true;
         m_txtInput.addEventListener("keyDown",onInputKeyDown);
         m_txtInput.addEventListener("keyUp",onInputKeyUp);
         m_txtOutput = m_content["fla_txtOutput"];
         m_txtOutput.text = "神将 GM命令控制台 v1.0 \nbug或优化请提单至liangyujing@4399.net\nctrl + enter 可快速执行命令\n------------------------------------";
         m_txtSearch = m_content["fla_txtSearch"];
         m_txtSearch.text = "输入搜索内容...";
         m_txtSearch.addEventListener("change",onTextInput);
         m_txtSearch.addEventListener("focusIn",onTextFocusIn);
         m_txtSearch.addEventListener("focusOut",onTextFocusOut);
         m_btnRun = new CommonMcButton(m_content["fla_btnRun"]);
         m_btnRun.label = "执行";
         m_btnRun.addEventListener("click",onRunClick);
         m_btnClear = new CommonMcButton(m_content["fla_btnClear"]);
         m_btnClear.label = "清除";
         m_btnCopy = new CommonMcButton(m_content["fla_btnCopy"]);
         m_btnCopy.label = "复制";
         m_btnCopy.addEventListener("click",onCopyClick);
         m_btnClear.addEventListener("click",onClearClick);
         Global.g_LocalEvents.addEventListener("RECIVE_TEXT_MSG",onReciveTextMsg);
      }
      
      protected function onTextFocusOut(param1:FocusEvent) : void
      {
         m_txtSearch.removeEventListener("change",onTextInput);
         if(m_txtSearch.text == "")
         {
            m_txtSearch.text = "输入搜索内容...";
         }
         m_txtSearch.addEventListener("change",onTextInput);
      }
      
      private function onTextFocusIn(param1:FocusEvent) : void
      {
         m_txtSearch.removeEventListener("change",onTextInput);
         if(m_txtSearch.text == "输入搜索内容..." || m_txtSearch.text == "")
         {
            m_txtSearch.text = "";
         }
         else
         {
            onTextInput();
         }
         m_txtSearch.addEventListener("change",onTextInput);
      }
      
      private function onTextInput(param1:Event = null) : void
      {
         var _loc2_:Vector.<CommandConfigDataItem> = CommandConfigData.getInstance().getSearchResult(m_txtSearch.text);
         CommandModule.getInstance().updateCommandItems(_loc2_);
         CommandModule.getInstance().setTypeText("搜索结果");
      }
      
      protected function onCopyClick(param1:MouseEvent) : void
      {
         copyOutput();
      }
      
      private function copyOutput() : void
      {
         System.setClipboard(m_txtOutput.text);
         PromptControl.getInstance().debugText("复制成功");
      }
      
      protected function onClearClick(param1:MouseEvent) : void
      {
         m_txtOutput.text = "";
      }
      
      protected function onInputKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      protected function onInputKeyUp(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
         switch(int(param1.keyCode) - 9)
         {
            case 0:
               autoComplete();
               break;
            case 4:
               if(param1.ctrlKey)
               {
                  readyToSendCmd();
               }
               break;
            case 18:
         }
      }
      
      public function setInputText(param1:String) : void
      {
         m_txtInput.text = param1;
      }
      
      private function autoComplete() : void
      {
      }
      
      private function onReciveTextMsg(param1:LocalEvent) : void
      {
         m_txtOutput.appendText("\n" + param1.Parameter);
      }
      
      private function readyToSendCmd() : void
      {
         var _loc2_:Array = null;
         m_txtOutput.text = "";
         var _loc1_:String = m_txtInput.text;
         if(_loc1_.length > 2 && _loc1_.charAt(0) == "@" && (_loc1_.charAt(1) < "0" || _loc1_.charAt(1) > "9"))
         {
            Send.sendGMCommand(_loc1_);
         }
         else if(_loc1_.length > 2 && _loc1_.charAt(0) == "$" && (_loc1_.charAt(1) < "0" || _loc1_.charAt(1) > "9"))
         {
            _loc2_ = _loc1_.split(" ");
            if(_loc2_.length == 0)
            {
               return;
            }
            DebugeClient.exeCmd(_loc2_);
         }
         checkRequestProtocal(_loc1_);
      }
      
      private function checkRequestProtocal(param1:String) : void
      {
      }
      
      protected function onRunClick(param1:Event) : void
      {
         readyToSendCmd();
      }
      
      public function setOutputText(param1:String) : void
      {
         m_txtOutput.text = param1;
      }
   }
}

