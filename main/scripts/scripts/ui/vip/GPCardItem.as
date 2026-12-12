package ui.vip
{
   import cfg.Global;
   import control.gp.GPControl;
   import data.ButtonLogCfg;
   import data.gp.OneGPCardData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class GPCardItem
   {
      
      private static const iconArr:Array = ["Fla_Icon_GPMonthCard","Fla_Icon_GPSeasonCard","Fla_Icon_GPHalfyearCard","Fla_Icon_GPYearCard"];
      
      private var m_content:MovieClip;
      
      private var m_mcGPCardIcon:MovieClip;
      
      private var m_btnGPCardBuy:F_button;
      
      private var m_textGPCardLevelUpSpeed:F_label;
      
      private var m_textGPCardPrice:F_label;
      
      private var m_textGPCardSendEnergy:F_label;
      
      private var m_mcGPCardHotMark:MovieClip;
      
      private var m_mcCardTypeMark:MovieClip;
      
      private var m_icon:Bitmap;
      
      private var m_type:int;
      
      private var m_place:int;
      
      public function GPCardItem(param1:MovieClip, param2:int, param3:int = 0)
      {
         super();
         m_content = param1;
         if(param2 > 4 || param2 < 1)
         {
            throw new Error("GP卡购买项目的种类不正确");
         }
         this.m_type = param2;
         this.m_place = param3;
         initName();
      }
      
      private function initName() : void
      {
         m_mcGPCardIcon = m_content["fla_mcGPCardIcon"] as MovieClip;
         m_btnGPCardBuy = new F_button(m_content["fla_btnGPCardBuy"] as SimpleButton);
         m_textGPCardLevelUpSpeed = new F_label(m_content["fla_textGPCardLevelUpSpeed"] as TextField);
         m_textGPCardPrice = new F_label(m_content["fla_textGPCardPrice"] as TextField);
         m_textGPCardSendEnergy = new F_label(m_content["fla_textGPCardSendEnergy"] as TextField);
         m_mcGPCardHotMark = m_content["fla_mcGPCardHotMark"] as MovieClip;
         m_mcCardTypeMark = m_content["fla_mcCardTypeMark"] as MovieClip;
         m_mcCardTypeMark.gotoAndStop(this.m_type);
         m_icon = new Bitmap(Global.g_ResourcesManager.getResForBitmap(iconArr[this.m_type - 1]));
         this.m_mcGPCardIcon.addChild(m_icon);
         this.m_btnGPCardBuy.addEventListener("click",onClickBuy);
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.GainGP_FastBuy]));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("CLICK_BUY",this.m_type));
      }
      
      public function setData(param1:OneGPCardData) : void
      {
         var _loc2_:* = 0;
         var _loc4_:int = 0;
         var _loc3_:String = "";
         if(param1 == null)
         {
            throw new Error("设置购买GP卡的项目的data为空");
         }
         if(param1.index != this.m_type)
         {
            throw new Error("卡片Data的种类与项目种类不符合");
         }
         if(param1.index == 4)
         {
            m_textGPCardLevelUpSpeed.text = "升级速度15点/天";
         }
         else
         {
            m_textGPCardLevelUpSpeed.text = "升级速度10点/天";
         }
         if(param1.index == 2)
         {
            if(m_mcGPCardHotMark)
            {
               m_mcGPCardHotMark.visible = true;
            }
         }
         else if(m_mcGPCardHotMark)
         {
            m_mcGPCardHotMark.visible = false;
         }
         m_textGPCardPrice.text = "价格;" + param1.gold.toString() + "元宝";
         if(param1.power > 0)
         {
            _loc3_ = "赠" + param1.power + "点电能";
         }
         var _loc5_:int = GPControl.getInstance().myGPData.vipPower;
         if(GPControl.getInstance().myGPData.vipLevel == 0)
         {
            _loc5_ = 0;
         }
         var _loc6_:int = param1.power + _loc5_;
         _loc4_ = 12;
         while(_loc4_ > 0)
         {
            if(GPControl.getInstance().getGPLevelData(_loc4_).power <= _loc6_)
            {
               _loc2_ = _loc4_;
               break;
            }
            _loc4_--;
         }
         if(_loc2_ > GPControl.getInstance().myGPData.vipLevel)
         {
            if(param1.power > 0)
            {
               _loc3_ += " 马上升到GP" + _loc2_;
            }
         }
         m_textGPCardSendEnergy.text = _loc3_;
      }
   }
}

