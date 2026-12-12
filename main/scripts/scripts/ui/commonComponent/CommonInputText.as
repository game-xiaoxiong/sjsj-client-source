package ui.commonComponent
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class CommonInputText extends CommonSubUI
   {
      
      private var m_txt:TextField;
      
      private var m_focusOutStr:String = "请输入...";
      
      private var m_focusInColor:uint = 1048575;
      
      private var m_focusOutColor:uint = 13421772;
      
      private var m_maxChar:int = 6;
      
      private var m_onEnterCallBack:Function;
      
      private var m_updateCallback:Function;
      
      private var m_restrict:String = "^<>.";
      
      public function CommonInputText(param1:TextField, param2:UIComponent, param3:int, param4:String = "请输入...")
      {
         m_content = new MovieClip();
         m_txt = param1;
         m_focusOutStr = param4;
         super(m_content,param2,param3);
      }
      
      public function get updateCallback() : Function
      {
         return m_updateCallback;
      }
      
      public function set updateCallback(param1:Function) : void
      {
         m_updateCallback = param1;
      }
      
      public function get restrict() : String
      {
         return m_restrict;
      }
      
      public function set restrict(param1:String) : void
      {
         m_restrict = param1;
         if(m_txt)
         {
            m_txt.restrict = m_restrict;
         }
      }
      
      public function set focusOutColor(param1:uint) : void
      {
         m_focusOutColor = param1;
      }
      
      public function set focusInColor(param1:uint) : void
      {
         m_focusInColor = param1;
      }
      
      public function set bold(param1:Object) : void
      {
         var _loc2_:TextFormat = m_txt.defaultTextFormat;
         _loc2_.bold = param1;
         m_txt.defaultTextFormat = _loc2_;
      }
      
      public function get txt() : TextField
      {
         return m_txt;
      }
      
      public function get onEnterCallBack() : Function
      {
         return m_onEnterCallBack;
      }
      
      public function set onEnterCallBack(param1:Function) : void
      {
         m_onEnterCallBack = param1;
      }
      
      public function setText(param1:String) : void
      {
         m_txt.text = param1;
      }
      
      public function get maxChar() : int
      {
         return m_maxChar;
      }
      
      public function set maxChar(param1:int) : void
      {
         m_maxChar = param1;
         m_txt.maxChars = m_maxChar;
      }
      
      private function bubbleStopHandler(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
         if(param1.keyCode == 13)
         {
            if(m_onEnterCallBack != null)
            {
               m_onEnterCallBack();
            }
         }
      }
      
      protected function onTextFocusOut(param1:FocusEvent) : void
      {
         m_txt.removeEventListener("change",onTextInput);
         if(m_txt.text == "")
         {
            m_txt.text = m_focusOutStr;
            m_txt.textColor = m_focusOutColor;
         }
         m_txt.addEventListener("change",onTextInput);
      }
      
      protected function onTextFocusIn(param1:FocusEvent) : void
      {
         m_txt.removeEventListener("change",onTextInput);
         m_txt.textColor = m_focusInColor;
         if(m_txt.text == m_focusOutStr || m_txt.text == "")
         {
            m_txt.text = "";
         }
         else
         {
            onTextInput();
         }
         m_content.addEventListener("change",onTextInput);
      }
      
      public function getContentStr() : String
      {
         if(m_txt.text == m_focusOutStr)
         {
            return "";
         }
         return m_txt.text;
      }
      
      protected function onTextInput(param1:Event = null) : void
      {
         var _loc2_:String = m_txt.text;
         if(_loc2_ != m_focusOutStr && m_updateCallback != null)
         {
            m_updateCallback(_loc2_);
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txt.addEventListener("change",onTextInput);
         m_txt.addEventListener("focusIn",onTextFocusIn);
         m_txt.addEventListener("focusOut",onTextFocusOut);
         m_txt.addEventListener("keyDown",this.bubbleStopHandler);
         m_txt.restrict = m_restrict;
         m_txt.textColor = 13421772;
         m_txt.text = m_focusOutStr;
         SWFUtils.replaceDisplayObject(m_txt,m_content);
         m_txt.x = 0;
         m_txt.y = 0;
         m_content.addChild(m_txt);
         m_txt.type = "input";
         m_txt.maxChars = m_maxChar;
      }
      
      public function getFocus() : void
      {
         Global.g_Stage.focus = m_txt;
      }
   }
}

