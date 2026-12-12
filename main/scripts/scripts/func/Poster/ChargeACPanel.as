package func.Poster
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.charge.Send;
   import net.protocol.mall.MallSend;
   import ui.base.UIFactory;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class ChargeACPanel extends F_window
   {
      
      public static const RECHARGE_PANEL_BIG:int = 1;
      
      public static const RECHARGE_PANEL_SMALL:int = 2;
      
      private static const ITEM_NUM:int = 5;
      
      private var m_type:int;
      
      private var m_txtDescribe:F_label;
      
      private var m_btnGainGP:F_button;
      
      private var m_mcMonth:MovieClip;
      
      private var m_bitmapAvatar:ResetBitmap;
      
      private var m_btnGetGift:F_button;
      
      private var m_btnGoRecharge:F_button;
      
      private var m_items:Vector.<F_absGrid>;
      
      private var m_movieClips:Vector.<MovieClip>;
      
      private var _len:int;
      
      private var m_mc1:F_itemTip;
      
      public function ChargeACPanel(param1:int)
      {
         m_type = param1;
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         layer = 9;
         m_resourceList = ["FirstRecharge","GPIntroduce_TigerMachine"];
      }
      
      private function initName_Normal() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         m_mcMonth = m_mainView["fla_mcMonth"] as MovieClip;
         m_mcMonth.stop();
         m_btnGetGift = new F_button(m_mainView["fla_btnGetGift"] as SimpleButton);
         m_btnGetGift.enabled = false;
         m_btnGetGift.addEventListener("click",onGetGift);
         m_btnGoRecharge = new F_button(m_mainView["fla_btnGoRecharge"] as SimpleButton);
         m_btnGoRecharge.addEventListener("click",onGoRecharge);
         m_bitmapAvatar = new ResetBitmap();
         (m_mainView["fla_mcHolder"] as MovieClip).addChild(m_bitmapAvatar);
         m_items = new Vector.<F_absGrid>();
         m_movieClips = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = m_mainView["fla_mcIcon" + _loc2_] as MovieClip;
            m_items.push(new F_absGrid(_loc2_,_loc1_["fla_mcIcon"] as MovieClip));
            m_movieClips.push(_loc1_);
            this.pushMovingObject(_loc1_["fla_mcEffect"] as MovieClip);
            _loc2_++;
         }
         m_mc1 = new F_itemTip(m_mainView["fla_mc1"] as MovieClip);
         m_mc1.visible = false;
      }
      
      private function onGetGift(param1:MouseEvent) : void
      {
         if(_len == 4)
         {
            this.hide();
            FirstRechargeControl.getInstance().openTwoPanel();
         }
         else
         {
            Send.sendGetChargeGift(FirstRechargeControl.getInstance().charge_show_tpye);
         }
      }
      
      private function onGoRecharge(param1:MouseEvent) : void
      {
         if(m_type == 1)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_FullFirst]));
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_MiniFirst]));
         }
         AddictionCheck.showPayViewCheck();
         MallSend.sendMallChargeClick(0);
      }
      
      private function onGainGP(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      private function initName_Extra() : void
      {
         m_txtDescribe = new F_label(m_mainView["fla_txtDescribe"] as TextField);
         m_txtDescribe.bold = true;
         m_btnGainGP = new F_button(m_mainView["fla_btnOpenGP"] as SimpleButton);
         m_btnGainGP.addEventListener("click",onGainGP);
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_GPAdv_TigerMachine_Text");
         _loc1_.x = 96;
         _loc1_.y = 357;
         m_mainView.addChild(_loc1_);
      }
      
      override protected function createChildren() : void
      {
         if(m_type == 1)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_FirstRecharge_Mc_Big") as MovieClip;
            m_mainView.x = 300;
            m_mainView.y = 80;
            initName_Extra();
            initName_Normal();
         }
         else
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_FirstRecharge_Mc_Small") as MovieClip;
            m_mainView.x = 211;
            m_mainView.y = 134;
            initName_Normal();
         }
         super.createChildren();
         this.updateActivity();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.updateActivity();
      }
      
      public function updateActivity() : void
      {
         var _loc9_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:PropBaseData = null;
         var _loc3_:SoulAvatarData = null;
         var _loc8_:int = 0;
         var _loc5_:F_absGrid = null;
         var _loc6_:MovieClip = null;
         var _loc10_:PropBaseData = null;
         var _loc7_:int = FirstRechargeControl.getInstance().charge_show_tpye;
         m_mcMonth.gotoAndStop(_loc7_ % 100);
         var _loc1_:ChargeACData = FirstRechargeControl.getInstance().getRewardDataByIndex(_loc7_);
         if(_loc1_)
         {
            _len = _loc1_.rewardArray.length;
            _loc9_ = "即日起至" + int(_loc1_.timeLimit / 100) + "月" + int(_loc1_.timeLimit % 100) + "日，只需充值<font color=\'#6633cc\'>5元或以上金额</font>，即可领取如下奖品：";
            if(_len == 4 && _loc1_.soulIDTwo != null)
            {
               m_mc1.visible = true;
               m_mc1.tipContent = "<font color =\'#FF0000\'>首充奖品三选一:\n</font>\n可在上月票数冠军武魂、票数亚军武魂、每月首充礼包(内含高洗洗魂珠*1、高级魂力自选包*1、品质金丹*1)三个之中选择一个奖励获得。";
               _loc4_ = GameData.g_propList.getProp(_loc1_.soulIDTwo[0][0]);
               _loc2_ = GameData.g_propList.getProp(_loc1_.soulIDTwo[0][1]);
               _loc9_ += "<font color=\'#cc1700\'>绝版" + _loc4_.name + "优+</font>或者<font color=\'#cc1700\'>" + _loc2_.name + "优+</font>或者<font color=\'#cc1700\'>每月首充礼包(内含高洗洗魂珠*1、高级魂力自选包*1、品质金丹*1)</font>三选一、";
            }
            _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc1_.soulID);
            if(m_type == 1)
            {
               m_bitmapAvatar.getBitmapDataByStr(_loc3_.gaineName);
               m_bitmapAvatar.scaleX = -1;
               m_bitmapAvatar.x = -_loc3_.gaineX + 50 + 50;
               m_bitmapAvatar.y = _loc3_.gaineY;
            }
            else
            {
               m_bitmapAvatar.getBitmapDataByStr(_loc3_.bodyName);
               m_bitmapAvatar.x = _loc3_.bodyX;
               m_bitmapAvatar.y = _loc3_.bodyY;
            }
         }
         else
         {
            _loc9_ = "配置不存在";
         }
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            _loc5_ = m_items[_loc8_] as F_absGrid;
            _loc6_ = m_movieClips[_loc8_] as MovieClip;
            if(_loc8_ < _len)
            {
               _loc6_.visible = true;
               if(_len == 4)
               {
                  _loc6_.x = 355 + m_type * 8 + _loc8_ * 52 - _len * 26;
               }
               else
               {
                  _loc6_.x = 330 + m_type * 8 + _loc8_ * 52 - _len * 26;
               }
               _loc10_ = GameData.g_propList.getProp(_loc1_.rewardArray[_loc8_][0]);
               if(_loc10_)
               {
                  _loc10_.curHeapNum = _loc1_.rewardArray[_loc8_][1];
                  _loc9_ += getDescribe(_loc10_);
                  if(_loc8_ == _len - 1)
                  {
                     _loc9_ += "。";
                  }
                  else
                  {
                     _loc9_ += "、";
                  }
               }
               _loc5_.addOrUpdateIcon(_loc10_);
            }
            else
            {
               _loc6_.visible = false;
            }
            _loc8_++;
         }
         if(m_txtDescribe)
         {
            m_txtDescribe.htmlText = _loc9_;
         }
         updateStatus();
      }
      
      private function getDescribe(param1:PropBaseData) : String
      {
         if(param1.ItemKind1 == 1 && param1.ItemKind2 == 16)
         {
            return "<font color=\'#cc1700\'>绝版" + param1.name + "优+</font>（只能在这里获得哦）";
         }
         return "<font color=\'#cc1700\'>" + (param1.curHeapNum > 1 ? param1.name + "X" + param1.curHeapNum : param1.name) + "</font>";
      }
      
      public function updateStatus() : void
      {
         switch(FirstRechargeControl.getInstance().status - 1)
         {
            case 0:
               m_btnGetGift.visible = false;
               m_btnGoRecharge.visible = true;
               break;
            case 1:
               m_btnGetGift.enabled = true;
               m_btnGetGift.visible = true;
               m_btnGoRecharge.visible = false;
               break;
            case 2:
               m_btnGetGift.enabled = false;
               m_btnGetGift.visible = true;
               m_btnGoRecharge.visible = false;
         }
      }
   }
}

