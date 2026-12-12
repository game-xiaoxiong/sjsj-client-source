package ui.vip
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class GPInformPanel extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_btnShowMyRight:F_button;
      
      private var m_textLastTime:F_label;
      
      private var m_textLevelUpSpeed:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_mcGPLevel:MovieClip;
      
      private var m_mcGPLevelUpTitle:MovieClip;
      
      private var m_mcToNextLevelTime:MovieClip;
      
      private var m_textNextLevelTime:F_label;
      
      private var m_mcNextLevelHolder:MovieClip;
      
      private var m_mcGPRechargeSuccess:MovieClip;
      
      private var m_tipCount:MovieClip;
      
      private var m_myLevelIcon:ResetBitmap;
      
      private var m_nextLevelIcon:ResetBitmap;
      
      public function GPInformPanel()
      {
         super();
         initName();
         this.addChild(this.m_content);
         this.hasMask = true;
         this.layer = 9;
         this.state = 1;
         this.x = 489;
         this.y = 305;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_GPInformPanel") as MovieClip;
         m_btnShowMyRight = new F_button(m_content["fla_btnShowMyRight"] as SimpleButton);
         m_textLastTime = new F_label(m_content["fla_textLastTime"] as TextField);
         m_textLevelUpSpeed = new F_label(m_content["fla_textLevelUpSpeed"] as TextField);
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_mcGPLevel = m_content["fla_mcGPLevel"] as MovieClip;
         m_mcGPLevelUpTitle = m_content["fla_mcGPLevelUpTitle"] as MovieClip;
         m_mcToNextLevelTime = m_content["fla_mcToNextLevelTime"] as MovieClip;
         m_textNextLevelTime = new F_label(m_content["fla_mcToNextLevelTime"]["fla_textNextLevelTime"] as TextField);
         m_mcNextLevelHolder = m_content["fla_mcToNextLevelTime"]["fla_mcNextLevelHolder"] as MovieClip;
         m_tipCount = m_content["fla_mcHasReward"];
         pushMovingObject(m_tipCount);
         m_mcGPRechargeSuccess = m_content["fla_mcGPRechargeSuccess"] as MovieClip;
         m_myLevelIcon = new ResetBitmap();
         m_nextLevelIcon = new ResetBitmap();
         this.m_mcGPLevel.addChild(m_myLevelIcon);
         this.m_mcNextLevelHolder.addChild(m_nextLevelIcon);
         this.m_btnShowMyRight.addEventListener("click",onShowMyRight);
         this.m_btnConfirm.addEventListener("click",onConfirm);
         m_btnConfirm.visible = true;
      }
      
      private function onShowMyRight(param1:MouseEvent) : void
      {
         this.hide();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_SHOW_MY_RIGHT"));
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function set state(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               this.m_mcGPLevelUpTitle.visible = true;
               this.m_mcGPRechargeSuccess.visible = false;
               break;
            case 1:
               this.m_mcGPLevelUpTitle.visible = false;
               this.m_mcGPRechargeSuccess.visible = true;
         }
      }
      
      public function reset() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = GPControl.getInstance().myGPData.vipLevel;
         var _loc5_:int = 10;
         if(GPControl.getInstance().myGPData.hasYearCard)
         {
            _loc5_ = 15;
         }
         var _loc4_:int = GPControl.getInstance().myGPData.vipStatus;
         if(_loc4_ == 3)
         {
            this.m_textLevelUpSpeed.text = "0点电能/天";
         }
         else
         {
            this.m_textLevelUpSpeed.text = _loc5_ + "点电能/天";
         }
         this.m_textLastTime.text = GPControl.getInstance().myGPData.vipDays + "天";
         m_myLevelIcon.getBitmapDataByStr(GPControl.getInstance().getMyGPIcon());
         if(_loc3_ == 12 || _loc4_ == 3)
         {
            this.m_mcToNextLevelTime.visible = false;
         }
         else
         {
            this.m_mcToNextLevelTime.visible = true;
            _loc2_ = GPControl.getInstance().getGPLevelData(_loc3_ + 1).power - GPControl.getInstance().myGPData.vipPower;
            _loc1_ = (_loc2_ - 1) / _loc5_ + 1;
            this.m_textNextLevelTime.text = _loc1_.toString();
            this.m_nextLevelIcon.getBitmapDataByStr(GPControl.getInstance().getGPIcon(_loc3_ + 1));
         }
         if(!GPControl.getInstance().myGPData.hasGetDayReward || !GPControl.getInstance().myGPData.hasGetWeekReward)
         {
            m_tipCount.visible = true;
         }
         else
         {
            m_tipCount.visible = false;
         }
      }
   }
}

