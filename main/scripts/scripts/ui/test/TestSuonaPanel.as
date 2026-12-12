package ui.test
{
   import control.HintTextControl;
   import data.HintTextData;
   import data.propData.ChatGoods;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.chat.Send;
   import ui.base.NewTitleWindows;
   import ui.prompt.PromptControl;
   
   public class TestSuonaPanel extends NewTitleWindows
   {
      
      private var m_content:MovieClip;
      
      private var m_txtGameTextId:TextField;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_txtGameTextContent:TextField;
      
      private var m_btnSend:SimpleButton;
      
      private var m_textContentArr:Array;
      
      private var m_gameTextId:int;
      
      private var m_contentCount:int;
      
      public function TestSuonaPanel(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         this.setActualSize(this.m_content.width + 100,this.m_content.height + 150);
         this.x = 150;
         this.y = 50;
         this.addElement(this.m_content);
         this.getName();
         this.addAllEventListener();
         this.onConfirm(null);
      }
      
      private function getName() : void
      {
         this.m_txtGameTextId = this.m_content.fla_txtGameTextId as TextField;
         m_txtGameTextId.restrict = "0-9";
         m_txtGameTextId.text = "624";
         m_txtGameTextContent = this.m_content.fla_txtGameTextContent;
         this.m_btnConfirm = this.m_content.fla_btnConfirm as SimpleButton;
         this.m_btnSend = this.m_content.fla_btnSend as SimpleButton;
         m_textContentArr = [new TextContentItem(this.m_content.fla_mcTextContent1,1),new TextContentItem(this.m_content.fla_mcTextContent2,2),new TextContentItem(this.m_content.fla_mcTextContent3,3),new TextContentItem(this.m_content.fla_mcTextContent4,4)];
         (this.m_content.fla_txtConfirmBtnTxt as TextField).mouseEnabled = false;
         (this.m_content.fla_txtSendBtnTxt as TextField).mouseEnabled = false;
      }
      
      private function addAllEventListener() : void
      {
         this.m_btnConfirm.addEventListener("click",onConfirm);
         this.m_btnSend.addEventListener("click",onSend);
         this.addEventListener("keyDown",toStopKeyDown);
      }
      
      private function toStopKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _loc2_:HintTextData = null;
         var _loc3_:int = int(this.m_txtGameTextId.text);
         if(_loc3_ == 0)
         {
            this.m_txtGameTextContent.text = "输入的ID为0";
            this.m_gameTextId = 0;
            this.resetTxtInfo();
            return;
         }
         _loc2_ = HintTextControl.getInstance().getHintTextById(int(this.m_txtGameTextId.text));
         if(!_loc2_ || _loc2_.text == "")
         {
            this.m_txtGameTextContent.text = "没有找到GameText[" + _loc3_ + "]";
            m_gameTextId = 0;
            this.resetTxtInfo();
            return;
         }
         m_gameTextId = _loc3_;
         this.m_txtGameTextContent.text = _loc2_.text;
         this.resetTxtInfo();
      }
      
      public function onSend(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ChatGoods = new ChatGoods();
         if(this.m_gameTextId == 0)
         {
            PromptControl.getInstance().autoDestroyText("GameText的ID不正确");
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < this.m_contentCount)
         {
            if(!(m_textContentArr[_loc3_] as TextContentItem).OK)
            {
               PromptControl.getInstance().autoDestroyText("第" + (_loc3_ + 1) + "个参数还没有搞定啊");
               return;
            }
            (m_textContentArr[_loc3_] as TextContentItem).addToChatGoods(_loc2_);
            _loc3_++;
         }
         Send.sendTextMsgItems(9,this.m_gameTextId,_loc2_);
      }
      
      private function resetTxtInfo() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = this.m_txtGameTextContent.text;
         var _loc3_:int = 0;
         m_contentCount = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            (m_textContentArr[_loc3_] as TextContentItem).enable = false;
            _loc1_ = "$" + (_loc3_ + 1);
            if(_loc2_.indexOf(_loc1_) != -1)
            {
               (m_textContentArr[_loc3_] as TextContentItem).enable = true;
               m_contentCount = m_contentCount + 1;
            }
            _loc3_++;
         }
      }
      
      public function get content() : MovieClip
      {
         return this.m_content;
      }
   }
}

