package debuge.DebugView
{
   import cfg.Global;
   import debuge.DebugeClient;
   import event.LocalEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import net.protocol.chat.Send;
   import ui.base.XyTextArea;
   import ui.base.XyTextButton;
   import wx.component.Panel;
   
   public class DebugViewScript extends Panel
   {
      
      private static var s_inputHistoryPos:int = 0;
      
      private static var s_inputHistory:Array = [];
      
      private const MAX_HISTORY_INPUT:int = 200;
      
      private var m_textArea:XyTextArea;
      
      private var m_textAreaOut:XyTextArea;
      
      private var m_btnOK:XyTextButton;
      
      private var m_btnClear:XyTextButton;
      
      public function DebugViewScript()
      {
         super();
         m_textAreaOut = new XyTextArea();
         m_textAreaOut.fontColor = 0;
         m_textAreaOut.editable = true;
         m_textAreaOut.selectable = true;
         m_textAreaOut.setActualSize(200,90);
         addChild(m_textAreaOut);
         m_textArea = new XyTextArea();
         m_textArea.fontColor = 0;
         m_textArea.editable = true;
         m_textArea.y = 91;
         m_textArea.setActualSize(200,90);
         addChild(m_textArea);
         m_textArea.addEventListener("keyUp",onInputKeyUp);
         m_btnOK = new XyTextButton();
         m_btnOK.labelText = "执行";
         m_btnOK.x = 60;
         m_btnOK.y = 180;
         m_btnOK.addEventListener("click",onBtnOKClick);
         addChild(m_btnOK);
         m_btnClear = new XyTextButton();
         m_btnClear.labelText = "清空";
         m_btnClear.x = 140;
         m_btnClear.y = 180;
         m_btnClear.addEventListener("click",onBtnClear);
         addChild(m_btnClear);
         Global.g_LocalEvents.addEventListener("RECIVE_TEXT_MSG",onReciveTextMsg);
      }
      
      private function onReciveTextMsg(param1:LocalEvent) : void
      {
         m_textAreaOut.text = m_textAreaOut.text + param1.Parameter + "\n----------------------\n";
      }
      
      private function onBtnOKClick(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:String = m_textArea.text;
         if(_loc2_.length > 2 && _loc2_.charAt(0) == "@" && (_loc2_.charAt(1) < "0" || _loc2_.charAt(1) > "9"))
         {
            if(s_inputHistory.length > 200)
            {
               s_inputHistory.slice(0,50);
            }
            if(_loc2_.length > 0)
            {
               s_inputHistory.push(_loc2_);
               s_inputHistoryPos = s_inputHistory.length;
            }
            Send.sendGMCommand(_loc2_);
         }
         else if(_loc2_.length > 2 && _loc2_.charAt(0) == "$" && (_loc2_.charAt(1) < "0" || _loc2_.charAt(1) > "9"))
         {
            _loc3_ = _loc2_.split(" ");
            if(_loc3_.length == 0)
            {
               return;
            }
            DebugeClient.exeCmd(_loc3_);
         }
      }
      
      private function onInputKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 33)
         {
            advanceInputHistory(-1);
         }
         else if(param1.keyCode == 34)
         {
            advanceInputHistory(1);
         }
      }
      
      private function advanceInputHistory(param1:int) : void
      {
         if(s_inputHistory.length == 0)
         {
            return;
         }
         var _loc3_:int = int(s_inputHistory.length);
         if(param1 >= 0 && s_inputHistoryPos + param1 >= _loc3_)
         {
            m_textArea.text = "";
            s_inputHistoryPos = _loc3_;
            return;
         }
         s_inputHistoryPos += param1;
         if(s_inputHistoryPos > _loc3_)
         {
            s_inputHistoryPos = _loc3_;
         }
         else if(s_inputHistoryPos < 0)
         {
            s_inputHistoryPos = 0;
         }
         m_textArea.text = s_inputHistory[s_inputHistoryPos];
         var _loc2_:int = int(m_textArea.text.length);
      }
      
      private function onBtnClear(param1:MouseEvent) : void
      {
         m_textAreaOut.text = "";
      }
   }
}

