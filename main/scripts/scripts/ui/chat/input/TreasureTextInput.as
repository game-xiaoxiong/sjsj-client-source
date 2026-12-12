package ui.chat.input
{
   import cfg.Global;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.system.IME;
   import flash.text.TextField;
   
   public class TreasureTextInput extends Sprite
   {
      
      private const goodsLeft:String = "<";
      
      private const goodsRight:String = ">";
      
      private const PLACEHOLDER:String = "﹒";
      
      private const DEFULT_INPUT_STR:String = "请输入地址…";
      
      public var m_text:TextField;
      
      protected var m_maxBit:int;
      
      private var m_faceNum:int = 1;
      
      protected var m_inputColor:uint = 10040064;
      
      protected var m_tipColor:uint = 10040064;
      
      public function TreasureTextInput(param1:int, param2:int)
      {
         super();
         tabEnabled = false;
         tabChildren = false;
         this.init(param1,param2);
      }
      
      private function init(param1:int, param2:int) : void
      {
         this.m_text = new TextField();
         this.m_text.width = param1;
         this.m_text.height = param2;
         this.m_text.type = "input";
         this.m_text.restrict = "^﹒<>";
         this.m_text.wordWrap = true;
         this.m_text.alwaysShowSelection = true;
         this.resDefault();
         addChild(this.m_text);
         this.m_text.addEventListener("keyDown",this.bubbleStopHandler);
         this.m_text.addEventListener("focusIn",this.onFocusInHandler);
         this.m_text.addEventListener("focusOut",this.onFocusOutHandler);
      }
      
      public function addFace(param1:int) : void
      {
         var _loc3_:String = null;
         if(this.m_text.text.length >= this.m_maxBit)
         {
            Global.g_Stage.focus = this.m_text;
            return;
         }
         if(this.m_text.text == "请输入地址…")
         {
            this.m_text.text = "";
         }
         var _loc2_:int = this.m_text.caretIndex;
         if(param1 < 10)
         {
            _loc3_ = "#NJK0" + param1;
         }
         else
         {
            _loc3_ = "#NJK" + param1;
         }
         var _loc4_:int = this.m_maxBit - this.m_text.text.length;
         if(_loc4_ < 3)
         {
            _loc3_ = _loc3_.substr(0,_loc4_);
         }
         this.m_text.replaceText(_loc2_,_loc2_,_loc3_);
         this.m_text.setSelection(_loc2_ + _loc3_.length,_loc2_ + _loc3_.length);
         this.m_faceNum++;
         Global.g_Stage.focus = this.m_text;
      }
      
      private function bubbleStopHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 13 && param1.keyCode != 27)
         {
            param1.stopPropagation();
         }
      }
      
      private function onFocusInHandler(param1:FocusEvent) : void
      {
         if(this.m_text.text == "请输入地址…")
         {
            this.clearBeforeWriteMsg();
         }
         this.m_text.textColor = m_inputColor;
         IME.enabled = true;
      }
      
      private function onFocusOutHandler(param1:FocusEvent) : void
      {
         if(Global.g_Stage.focus == this.m_text)
         {
            Global.g_Stage.focus = null;
         }
         IME.enabled = false;
         if(this.m_text.text == "")
         {
            this.resDefault();
         }
      }
      
      public function clearBeforeWriteMsg() : void
      {
         this.m_text.text = "";
         this.m_text.textColor = m_inputColor;
         this.m_text.setSelection(0,0);
         this.clearData();
      }
      
      public function sendOver() : void
      {
         this.resDefault();
         this.m_text.scrollH = 0;
         IME.enabled = false;
         this.clearData();
      }
      
      public function resDefault() : void
      {
         this.m_text.text = "请输入地址…";
         this.m_text.textColor = m_tipColor;
      }
      
      public function get faceNum() : int
      {
         this.checkFace();
         return m_faceNum;
      }
      
      private function checkFace() : void
      {
         m_faceNum = 0;
         var _loc1_:String = this.m_text.text;
         while(_loc1_.search(/#NJK1[0-6]/) != -1)
         {
            _loc1_ = _loc1_.replace(/#NJK1[0-6]/,"*");
            m_faceNum = m_faceNum + 1;
         }
         while(_loc1_.search(/#NJK0[1-9]/) != -1)
         {
            _loc1_ = _loc1_.replace(/#NJK0[1-9]/,"*");
            m_faceNum = m_faceNum + 1;
         }
      }
      
      protected function onCheckMsgLength() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = "";
         while(_loc2_ < this.m_text.text.length)
         {
            if(this.m_text.text.charCodeAt(_loc2_) > 255)
            {
               _loc1_ += 2;
            }
            else
            {
               _loc1_ += 1;
            }
            if(_loc1_ <= this.m_maxBit)
            {
               _loc3_ += this.m_text.text.charAt(_loc2_);
            }
            _loc2_++;
         }
         this.m_text.text = _loc3_;
         if(this.m_text.caretIndex == this.m_text.length)
         {
            this.m_text.setSelection(0,0);
            this.m_text.setSelection(this.m_text.length,this.m_text.length);
         }
      }
      
      protected function clearData() : void
      {
         this.m_faceNum = 0;
      }
   }
}

