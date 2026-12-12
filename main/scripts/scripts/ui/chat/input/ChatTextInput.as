package ui.chat.input
{
   import cfg.*;
   import data.*;
   import data.propData.*;
   import flash.events.*;
   import flash.geom.Rectangle;
   import flash.system.*;
   import ui.chat.*;
   
   public final class ChatTextInput extends AbsInputChat
   {
      
      public static var goodsReplaceStr:String = "[呵呵AhZ519uTK]";
      
      public var m_goodsArr:Array = [];
      
      public var m_text_trans:String;
      
      public function ChatTextInput(param1:int, param2:int)
      {
         super(param1,param2);
         m_text.addEventListener("change",this.listener);
      }
      
      private function listener(param1:Event) : void
      {
         var _loc2_:Array = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc4_:Rectangle = this.m_text.getCharBoundaries(this.m_text.text.length - 1);
         if(_loc4_ && _loc4_.x + _loc4_.width > this.m_text.width)
         {
            _loc5_ = this.m_text.text.charAt(this.m_text.text.length - 1);
            _loc3_ = this.m_text.text.substr(0,this.m_text.text.length - 2) + "\n" + _loc5_;
            this.m_text.text = _loc3_;
         }
         if(m_text.text.charAt(0) == "/" && m_text.text != "/")
         {
            _loc2_ = m_text.text.split(" ");
            m_text.maxChars = 58 + _loc2_[0].length + 1;
         }
         else
         {
            m_text.maxChars = m_maxBit;
         }
         IME.enabled = true;
      }
      
      public function sendGoodsMsg(param1:PropBaseData) : void
      {
         var _loc2_:String = null;
         if(m_text.text.length >= m_maxBit)
         {
            Global.g_Stage.focus = m_text;
            return;
         }
         if(m_text.text == "请输入聊天内容…")
         {
            m_text.text = "";
         }
         if(param1.type == 1)
         {
            _loc2_ = "[" + param1.name + "]";
            this.m_goodsArr.push(param1.name + "," + param1.index + "," + param1.bagType);
         }
         else
         {
            _loc2_ = "[" + param1.name + "]";
            this.m_goodsArr.push(param1.name + "," + param1.index + "," + 0 + "," + param1.itemId + "," + param1.index + "," + param1.bagType);
         }
         var _loc3_:int = m_text.caretIndex;
         var _loc4_:String = m_text.text.substr(0,_loc3_);
         var _loc5_:String = m_text.text.substr(_loc3_);
         m_text.text = _loc4_ + _loc2_ + _loc5_;
         m_text.setSelection(m_text.length - _loc5_.length,m_text.length - _loc5_.length);
         Global.g_Stage.focus = m_text;
      }
      
      public function setPrivateStr(param1:String) : void
      {
         clearBeforeWriteMsg();
         m_text.appendText("/" + param1 + " ");
         m_text.setSelection(m_text.length,m_text.length);
         Global.g_Stage.focus = m_text;
         IME.enabled = true;
      }
      
      public function setStr(param1:String) : void
      {
         m_text.appendText(param1 + " ");
         m_text.setSelection(m_text.length,m_text.length);
         Global.g_Stage.focus = m_text;
         IME.enabled = true;
      }
      
      public function setMaxChars(param1:int) : void
      {
         if(param1 == 9)
         {
            m_maxBit = 58;
         }
         else
         {
            m_maxBit = 58;
         }
         m_text.maxChars = m_maxBit;
      }
      
      public function getChatMsgData() : DataChatMsg
      {
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         var _loc3_:DataChatMsg = new DataChatMsg();
         if(m_text.text.length > m_text.maxChars)
         {
            _loc3_.msgStr = m_text.text.slice(0,m_text.maxChars);
         }
         else
         {
            _loc3_.msgStr = m_text.text;
         }
         _loc3_.goodsArr.length = 0;
         m_text_trans = _loc3_.msgStr;
         while(_loc1_ < this.m_goodsArr.length)
         {
            _loc2_ = this.m_goodsArr[_loc1_].split(/,/);
            if(_loc3_.goodsArr.length < 4)
            {
               if(_loc3_.msgStr.indexOf("[" + _loc2_[0] + "]") > -1)
               {
                  _loc3_.goodsArr.push(_loc2_);
                  _loc3_.goodsTempArr.push("[" + _loc2_[0] + "AhZ5" + _loc2_[1] + "9uTK" + "]");
                  m_text_trans = m_text_trans.replace("[" + _loc2_[0] + "]",goodsReplaceStr);
               }
            }
            _loc1_++;
         }
         _loc3_.msgStr = m_text_trans;
         return _loc3_;
      }
   }
}

