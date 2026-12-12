package func.handBook.ui.soulInfo
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import uiComponent.text.F_label;
   
   public class HandBookSoulSecret
   {
      
      private const ITEM_NUM:int = 4;
      
      private var m_content:MovieClip;
      
      private var m_btnReturn:SimpleButton;
      
      private var m_describe:Array;
      
      private var m_data:HandBookCollectData;
      
      public function HandBookSoulSecret(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_describe = [];
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_describe.push(new F_label(m_content["fla_textDescribe" + _loc1_] as TextField));
            _loc1_++;
         }
         m_btnReturn = m_content["fla_btnReturn"] as SimpleButton;
         m_btnReturn.addEventListener("click",onReturn);
      }
      
      private function onReturn(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().changeSecretVisible(false);
      }
      
      public function set data(param1:HandBookCollectData) : void
      {
         m_data = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
         if(param1)
         {
            this.refresh();
         }
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         if(m_data)
         {
            _loc3_ = m_data.soulSecret;
            _loc2_ = int(_loc3_.length);
         }
         _loc1_ = 0;
         while(_loc1_ < _loc2_ && _loc1_ < m_describe.length)
         {
            (m_describe[_loc1_] as F_label).text = _loc3_[_loc1_];
            _loc1_++;
         }
         if(_loc1_ < 4)
         {
            (m_describe[_loc1_] as F_label).text = "小武将，你的独门秘笈是什么？";
            _loc1_++;
         }
         while(_loc1_ < 4)
         {
            (m_describe[_loc1_] as F_label).text = "";
            _loc1_++;
         }
      }
   }
}

