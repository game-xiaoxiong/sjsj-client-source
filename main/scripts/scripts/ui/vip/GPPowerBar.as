package ui.vip
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.gp.GPLevelData;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class GPPowerBar
   {
      
      private var m_content:MovieClip;
      
      private var m_mcPowerBar:MovieClip;
      
      private var m_mcPowerFilter:MovieClip;
      
      private var m_totalLength:int;
      
      private var m_totalPower:int;
      
      private var m_powerArr:Array;
      
      private var m_mcEnergyMark:MovieClip;
      
      private var m_textNowEnergy:F_label;
      
      private var m_origionX:int;
      
      private var m_txtNextEnergy:F_label;
      
      private var m_btnGetMoreEnergy:F_button;
      
      public function GPPowerBar(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_powerArr = [];
         initName();
         m_totalLength = m_mcPowerFilter.width;
         this.initPower();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         m_mcPowerBar = m_content["fla_mcPowerBar"] as MovieClip;
         m_mcPowerFilter = m_content["fla_mcPowerBar"]["fla_mcPowerFilter"] as MovieClip;
         var _loc1_:ResetBitmap = new ResetBitmap(GPControl.getInstance().getGPIcon(12));
         _loc1_.x = -5;
         m_mcEnergyMark = m_content["fla_mcEnergyMark"] as MovieClip;
         m_textNowEnergy = new F_label(m_content["fla_mcEnergyMark"]["fla_textNowEnergy"] as TextField);
         m_origionX = m_mcEnergyMark.x;
         m_txtNextEnergy = new F_label(m_content["fla_txtNextEnergy"] as TextField);
         m_btnGetMoreEnergy = new F_button(m_content["fla_btnGetMoreEnergy"] as SimpleButton);
         this.m_btnGetMoreEnergy.addEventListener("click",onClickAddEnergy);
      }
      
      private function getPowerLength(param1:int) : int
      {
         return int(m_totalLength / m_totalPower * param1);
      }
      
      private function initPower() : void
      {
         var _loc1_:int = 0;
         var _loc2_:GPLevelData = null;
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            _loc2_ = GPControl.getInstance().getGPLevelData(_loc1_ + 1);
            m_powerArr[_loc1_] = _loc2_.power;
            _loc1_++;
         }
         this.m_totalPower = m_powerArr[12 - 1];
      }
      
      private function resetPosition() : void
      {
         var _loc1_:int = GPControl.getInstance().myGPData.vipLevel + 1;
         var _loc2_:int = int(m_powerArr[_loc1_ - 1]);
      }
      
      public function setPower(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1 >= this.m_totalPower)
         {
            this.m_mcPowerFilter.width = this.m_totalLength;
         }
         else if(GPControl.getInstance().myGPData.vipLevel == 0)
         {
            this.m_mcPowerFilter.width = 0;
         }
         else
         {
            _loc2_ = int(GPControl.getInstance().getGPLevelData(GPControl.getInstance().myGPData.vipLevel).power);
            this.m_mcPowerFilter.width = param1 * 1 * this.m_totalLength / this.m_totalPower;
         }
         if(this.m_mcPowerFilter.width < 100)
         {
            m_mcEnergyMark.x = m_origionX + this.m_mcPowerFilter.width + 15;
         }
         else
         {
            m_mcEnergyMark.x = m_origionX + this.m_mcPowerFilter.width - 15;
         }
         m_textNowEnergy.text = param1.toString();
         this.resetPosition();
      }
      
      public function setNextPower(param1:int) : void
      {
         if(GPControl.getInstance().myGPData.vipLevel >= 12)
         {
            this.m_txtNextEnergy.htmlText = "<font color=\'#ff0000\' size=\'14\'>已经达到最高级</font>";
         }
         else if(GPControl.getInstance().myGPData.vipStatus == 3)
         {
            this.m_txtNextEnergy.htmlText = "<font color=\'#ff0000\' size=\'14\'>正在GP体验</font>";
         }
         else
         {
            this.m_txtNextEnergy.htmlText = "<font color=\'#000000\' size=\'14\'>距离下一级还需" + param1 + "电能</font>";
         }
         this.resetPosition();
      }
      
      private function onClickAddEnergy(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_QUICK_LEVEL_UP"));
      }
   }
}

