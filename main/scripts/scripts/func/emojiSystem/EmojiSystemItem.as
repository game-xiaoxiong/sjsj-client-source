package func.emojiSystem
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class EmojiSystemItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcTage:MovieClip;
      
      private var m_mcPlace:MovieClip;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_data:EmojiSystemData;
      
      private var m_mcEmoji:MovieClip;
      
      private var m_mcSelected:MovieClip;
      
      private var m_mcTime:F_label;
      
      private var index:int;
      
      public function EmojiSystemItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcTage = m_content["fla_mcTage"];
         index = m_mcTage.parent.getChildIndex(m_mcTage);
         m_mcTage.gotoAndStop(1);
         m_mcPlace = m_content["fla_mcPlace"];
         m_mcSelected = m_content["fla_mcSelected"];
         m_mcSelected.visible = false;
         m_btnBuy = m_content["fla_btnBuy"] as SimpleButton;
         m_btnBuy.addEventListener("click",OnBuy);
         m_mcTime = new F_label(m_content["fla_mcTime"] as TextField);
      }
      
      private function OnBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_data.MallId);
         ShopControl.getInstance().checkAndOpenBuyWindow(_loc2_);
      }
      
      private function OnOverSelected(param1:MouseEvent) : void
      {
         m_mcSelected.visible = true;
      }
      
      private function OnOutSelected(param1:MouseEvent) : void
      {
         m_mcSelected.visible = false;
      }
      
      public function OnSelected(param1:MouseEvent) : void
      {
         if(EmojiSystemControl.Selected == true)
         {
            EmojiSystemControl.getInstance().clickChange(m_data.Id);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你未选择设置按键");
         }
      }
      
      public function upDate(param1:EmojiSystemData) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         m_content.visible = true;
         if(m_data.own != 4)
         {
            m_content.addEventListener("click",OnSelected);
            m_content.addEventListener("mouseOver",OnOverSelected);
            m_content.addEventListener("mouseOut",OnOutSelected);
         }
         else
         {
            if(m_content.hasEventListener("click"))
            {
               m_content.removeEventListener("click",OnSelected);
            }
            if(m_content.hasEventListener("mouseOver"))
            {
               m_content.removeEventListener("mouseOver",OnOverSelected);
            }
            if(m_content.hasEventListener("mouseOut"))
            {
               m_content.removeEventListener("mouseOut",OnOutSelected);
            }
         }
         m_mcTage.gotoAndStop(5 - m_data.own);
         if(m_data.Type == 3 && m_data.MallId && (m_data.own == 4 || m_data.own == 2))
         {
            m_btnBuy.visible = true;
         }
         else
         {
            m_btnBuy.visible = false;
         }
         var _loc3_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc2_:int = m_data.times - _loc3_;
         if(m_data.timeMark == 1 && param1.times != 0)
         {
            m_mcTime.visible = true;
            m_mcTime.text = RemainingTimeStr(_loc2_);
         }
         else
         {
            m_mcTime.visible = false;
         }
         if(this.m_mcEmoji && this.m_mcEmoji.parent)
         {
            this.m_mcEmoji.parent.removeChild(this.m_mcEmoji);
            this.m_mcEmoji = null;
         }
         m_mcEmoji = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + m_data.Id) as MovieClip;
         m_mcEmoji.x = m_mcTage.x + 10;
         m_mcEmoji.y = m_mcTage.y + 10;
         m_content.addChildAt(m_mcEmoji,index - 1);
      }
      
      private function RemainingTimeStr(param1:int) : String
      {
         var _loc3_:int = param1 / 86400;
         var _loc4_:int = param1 % 86400 / 3600;
         var _loc2_:String = "";
         if(_loc3_ > 0)
         {
            _loc2_ = _loc3_ + "天" + _loc4_ + "时";
         }
         else if(_loc4_ > 0)
         {
            _loc2_ = _loc4_ + "时";
         }
         return _loc2_;
      }
   }
}

