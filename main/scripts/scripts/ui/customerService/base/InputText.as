package ui.customerService.base
{
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import uiComponent.text.F_limitCharsInput;
   
   public class InputText extends F_limitCharsInput
   {
      
      private var m_hasChinese:Boolean = false;
      
      private var m_length:int;
      
      private var m_wordNumTxt:TextField;
      
      private var regExp:RegExp = /[＠＃＆％－——＝＋》《、？【】()（）‘“”’;:'"<>？、！@#￥%……&*，。０-９ａ-ｚＡ-Ｚa-zA-Z0-9]+/;
      
      public function InputText(param1:TextField)
      {
         super(param1);
      }
      
      override protected function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_text.addEventListener("change",this.onCancalEnter);
      }
      
      private function onCancalEnter(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         m_hasChinese = false;
         while(_loc3_ < m_text.text.length)
         {
            if(m_text.text.charAt(_loc3_) != " ")
            {
               _loc2_ += m_text.text.charAt(_loc3_);
            }
            if(m_text.text.charCodeAt(_loc3_) > 255)
            {
               if(!m_text.text.charAt(_loc3_).match(regExp))
               {
                  m_hasChinese = true;
               }
            }
            _loc3_++;
         }
         m_text.text = _loc2_;
         m_wordNumTxt.text = (150 - this.getLength()).toString();
      }
      
      public function getLength() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < m_text.text.length)
         {
            if(m_text.text.charCodeAt(_loc2_) > 255)
            {
               _loc1_ += 2;
            }
            else
            {
               _loc1_ += 1;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get hasChinese() : Boolean
      {
         return m_hasChinese;
      }
      
      public function set hasChinese(param1:Boolean) : void
      {
         m_hasChinese = param1;
      }
      
      public function get length() : int
      {
         return m_length;
      }
      
      public function set leaveWordTxt(param1:TextField) : void
      {
         this.m_wordNumTxt = param1;
      }
   }
}

