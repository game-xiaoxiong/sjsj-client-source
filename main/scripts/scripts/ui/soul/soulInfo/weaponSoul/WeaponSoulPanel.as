package ui.soul.soulInfo.weaponSoul
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soul.WeaponSoulXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.soul.Send;
   import newFunc.ActivityCallback;
   import newFunc.ActivitySend;
   import newFunc.mentalMethod.MentslMethodGuideControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.SoulControl;
   import ui.soul.SoulGodWeaponPanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DisplayObjectUtils;
   import wx.core.UIComponent;
   
   public class WeaponSoulPanel extends F_displayPlugin
   {
      
      private const WEAPON_SOUL_SCALE:Array = [0.5,0.8,1];
      
      private var m_kMainView:MovieClip;
      
      private var m_kMovieMgr:UIComponent;
      
      private var m_kParent:SoulGodWeaponPanel;
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnUnLock:SimpleButton;
      
      private var m_btnLevelUp:SimpleButton;
      
      private var m_mcSoulLevel:MovieClip;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcWeaponSoul:MovieClip;
      
      private var m_vecCostTxt:Vector.<F_label>;
      
      private var m_vecHaveTxt:Vector.<F_label>;
      
      private var m_parent:UIComponent;
      
      private var m_alert:Boolean;
      
      private var m_unlock:Boolean;
      
      private var m_mentalMethodPanel:SoulMentalMethodPanel;
      
      public function WeaponSoulPanel(param1:MovieClip, param2:UIComponent, param3:SoulGodWeaponPanel)
      {
         m_parent = param2;
         super(param1);
         m_kMainView = param1;
         m_kMovieMgr = param2;
         m_kParent = param3;
         InitUI();
         RegisterEvetn();
      }
      
      private function InitUI() : void
      {
         m_btnClose = m_kMainView["fla_btnClose"];
         m_btnUnLock = m_kMainView["fla_btnUnLock"];
         m_btnLevelUp = m_kMainView["fla_btnLevelUp"];
         m_mcSoulLevel = m_kMainView["fla_mcWeaponSoulLevel"];
         m_mcSoulLevel.gotoAndStop(0);
         m_mcLock = m_kMainView["fla_mcLock"];
         m_mcWeaponSoul = m_kMainView["fla_mcWeaponSoul"];
         m_vecCostTxt = new Vector.<F_label>();
         m_vecHaveTxt = new Vector.<F_label>();
         m_vecCostTxt.push(new F_label(m_kMainView["fla_textCost1"]));
         m_vecCostTxt.push(new F_label(m_kMainView["fla_textCost2"]));
         m_vecHaveTxt.push(new F_label(m_kMainView["fla_textHave1"]));
         m_vecHaveTxt.push(new F_label(m_kMainView["fla_textHave2"]));
         m_mentalMethodPanel = new SoulMentalMethodPanel(m_kMainView["fla_mcMentalMethod"]);
      }
      
      private function RegisterEvetn() : void
      {
         m_btnClose.addEventListener("click",OnBtnCloseClicked);
         m_btnUnLock.addEventListener("click",OnBtnUnlockClicked);
         m_btnLevelUp.addEventListener("click",OnBtnLevelUpClicked);
         m_btnLevelUp.addEventListener("mouseOver",OnBtnLevelUpOver);
         m_btnLevelUp.addEventListener("mouseOut",OnBtnLevelUpOut);
         m_btnUnLock.addEventListener("mouseOver",OnBtnLevelUpOver);
         m_btnUnLock.addEventListener("mouseOut",OnBtnLevelUpOut);
      }
      
      public function Update() : void
      {
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc1_:int = int(_loc2_.ball.weaponSoulLevel);
         if(_loc1_ <= 0)
         {
            m_mcSoulLevel.visible = false;
            m_mcLock.visible = true;
            m_btnUnLock.visible = true;
            m_btnLevelUp.visible = false;
            m_unlock = true;
         }
         else
         {
            _loc5_ = ActivityCallback.typeGuideList;
            if(_loc5_)
            {
               if(_loc5_[0] == 0 && m_unlock)
               {
                  if(!MentslMethodGuideControl.isInGuide && !MentslMethodGuideControl.hasShowGuide)
                  {
                     MentslMethodGuideControl.hasShowGuide = true;
                     MentslMethodGuideControl.getInstance().showGuide(2);
                     ActivitySend.requestTypeGuide(0,1);
                     Global.g_LocalEvents.addEventListener("Orbment_Guide_End",onGuideEnd);
                     Global.g_Stage.addEventListener("click",onClickPanel);
                  }
               }
            }
            m_mcSoulLevel.visible = true;
            m_mcSoulLevel.gotoAndStop(_loc1_);
            _loc3_ = 1;
            if(_loc1_ > 4 && _loc1_ < 10)
            {
               _loc3_ = 2;
            }
            else if(_loc1_ == 10)
            {
               _loc3_ = 3;
            }
            m_mcLock.visible = false;
            m_btnUnLock.visible = false;
            m_btnLevelUp.visible = true;
         }
         var _loc4_:Number = soulScale();
         m_mcWeaponSoul.scaleX = _loc4_;
         m_mcWeaponSoul.scaleY = _loc4_;
         m_mcWeaponSoul.gotoAndStop(_loc2_.ball.weaponSoulType);
         UpdateCost(_loc1_);
         m_mentalMethodPanel.update();
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         Global.g_Stage.removeEventListener("click",onClickPanel);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function UpdateCost(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc3_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc2_:WeaponSoulXmlData = SoulModel.getInstance().getWeaponSoul().getValue(param1);
         var _loc7_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc3_.itemId);
         if(!_loc2_)
         {
            return;
         }
         m_vecCostTxt[0].visible = false;
         m_vecCostTxt[1].visible = false;
         m_vecHaveTxt[0].visible = false;
         m_vecHaveTxt[1].visible = false;
         var _loc8_:Array = _loc2_.getCost(_loc3_.ball.weaponSoulType);
         if(!_loc8_ || _loc8_.length <= 0)
         {
            m_btnLevelUp.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnLevelUp.mouseEnabled = false;
            return;
         }
         m_btnLevelUp.mouseEnabled = true;
         m_btnLevelUp.filters = [];
         var _loc9_:int = 0;
         for each(var _loc4_:Array in _loc8_)
         {
            _loc5_ = int(_loc4_[0]);
            _loc10_ = int(_loc4_[1]);
            _loc6_ = GameData.g_propList.getProp(_loc5_);
            m_vecCostTxt[_loc9_].visible = true;
            m_vecHaveTxt[_loc9_].visible = true;
            m_vecCostTxt[_loc9_].text = _loc6_.name + "x" + _loc10_;
            m_vecHaveTxt[_loc9_].text = String(DataBackpackControl.getInstance().getCountBySubType(_loc6_.id));
            if(++_loc9_ >= m_vecCostTxt.length)
            {
               break;
            }
         }
      }
      
      private function soulScale() : Number
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc1_:int = int(_loc2_.ball.weaponSoulLevel);
         var _loc3_:Number = 0.5;
         if(_loc1_ < 5)
         {
            _loc3_ = Number(WEAPON_SOUL_SCALE[0]);
         }
         else if(_loc1_ >= 10)
         {
            _loc3_ = Number(WEAPON_SOUL_SCALE[2]);
         }
         else
         {
            _loc3_ = Number(WEAPON_SOUL_SCALE[1]);
         }
         return _loc3_;
      }
      
      private function OnBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
         SoulControl.getInstance().updateSoulPanel();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(m_mcWeaponSoul)
         {
            if(visible == false)
            {
               DisplayObjectUtils.stopMovieClip(m_mcWeaponSoul);
            }
            else
            {
               DisplayObjectUtils.playMovieClip(m_mcWeaponSoul);
               Update();
            }
         }
      }
      
      private function OnBtnUnlockClicked(param1:MouseEvent) : void
      {
         SoulLevelUp();
      }
      
      private function OnBtnLevelUpClicked(param1:MouseEvent) : void
      {
         SoulLevelUp();
      }
      
      private function OnBtnLevelUpOver(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc6_:int = int(_loc2_.ball.weaponSoulLevel);
         var _loc5_:Array = [];
         var _loc7_:Array = [];
         _loc4_ = 0;
         while(_loc4_ <= 7)
         {
            _loc5_[_loc4_] = 0;
            _loc7_[_loc4_] = 0;
            _loc4_++;
         }
         SoulAttrCalculater.getInstance().getWeaponSoulAttr(_loc2_.ball.soulBallLv,_loc6_,_loc5_);
         SoulAttrCalculater.getInstance().getWeaponSoulAttr(_loc2_.ball.soulBallLv,_loc6_ + 1,_loc7_);
         _loc3_ = 0;
         while(_loc3_ <= 7)
         {
            var _loc8_:int = _loc3_;
            var _loc9_:Number = _loc7_[_loc8_] - _loc5_[_loc3_];
            _loc7_[_loc8_] = _loc9_;
            _loc3_++;
         }
         m_kParent.setAttrAdd(_loc7_);
      }
      
      private function OnBtnLevelUpOut(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc2_ = 0;
         while(_loc2_ <= 7)
         {
            _loc3_[_loc2_] = 0;
            _loc2_++;
         }
         m_kParent.setAttrAdd(_loc3_);
      }
      
      private function SoulLevelUp() : void
      {
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:PropBaseData = null;
         var _loc13_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc14_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         _loc6_ = null;
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc10_:int = int(_loc2_.ball.weaponSoulLevel);
         var _loc1_:WeaponSoulXmlData = SoulModel.getInstance().getWeaponSoul().getValue(_loc10_);
         var _loc5_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc2_.itemId);
         if(!_loc1_)
         {
            return;
         }
         var _loc11_:String = "是否确定消耗 <font color=\'#ff0000\'>";
         var _loc7_:int = 0;
         for each(var _loc3_:Array in _loc1_.getCost(_loc2_.ball.weaponSoulType))
         {
            _loc4_ = int(_loc3_[0]);
            _loc8_ = int(_loc3_[1]);
            _loc12_ = GameData.g_propList.getProp(_loc4_);
            _loc13_ = DataBackpackControl.getInstance().getCountBySubType(_loc12_.id);
            _loc9_ = GameData.g_propList.getProp(_loc3_[0]);
            if(_loc7_ > 0)
            {
               _loc11_ += " 和 " + _loc9_.name + "X" + _loc8_;
            }
            else
            {
               _loc11_ += _loc9_.name + "X" + _loc8_;
            }
            if(_loc13_ < _loc8_)
            {
               _loc14_ = "材料不足,需要" + _loc9_.name;
               _loc6_ = new PromptMsgCanCallBack(_loc14_,"系统提示",4);
               _loc9_.curHeapNum = _loc8_ - _loc13_;
               _loc6_.pustProp(_loc9_);
               _loc6_.yesLabel = "商城购买";
               _loc6_.noLabel = "确认";
               _loc6_.yesCallBack = openMall;
               PromptWindowControl.getInstance().prompt(_loc6_);
               return;
            }
            _loc7_++;
         }
         if(!m_alert)
         {
            _loc11_ += "</font> 进阶器灵呢？";
            _loc6_ = new PromptMsgCanCallBack(_loc11_,"提示",4);
            _loc6_.yesLabel = "确定";
            _loc6_.yesCallBack = weaponSoulLevelUp;
            _loc6_.noLabel = "取消";
            _loc6_.checkLabel = "本次登录不再提示";
            _loc6_.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_loc6_);
         }
         else
         {
            weaponSoulLevelUp();
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      private function weaponSoulLevelUp() : void
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         Send.sendWeaponSoulLevelUp(_loc1_.slotId);
      }
      
      private function openMall() : void
      {
         MallMainViewControl.getInstance().openToTab(2,4);
      }
   }
}

