package ui.soul.soulInfo.weaponSoul
{
   import cfg.Global;
   import control.DelayManage;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.soul.InscriptionPercentXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.godWeapon.GodWeaponControl;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.SoulControl;
   import ui.soul.SoulGodWeaponPanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class InscriptionPanel extends F_displayPlugin
   {
      
      private static const INSCRIPTION_OPEN_COST:int = 1000;
      
      private var m_kMainView:MovieClip;
      
      private var m_kMovieMgr:UIComponent;
      
      private var m_btnClose:SimpleButton;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcLevelLow:MovieClip;
      
      private var m_mcCost:MovieClip;
      
      private var m_txtCost:F_label;
      
      private var m_txtHave:F_label;
      
      private var m_mcNation:MovieClip;
      
      private var m_mcExplain:MovieClip;
      
      private var m_vecNation:Vector.<MovieClip>;
      
      private var m_vecNationTips:Vector.<F_itemTip>;
      
      private var m_vecLock:Vector.<MovieClip>;
      
      private var m_vecLockTips:Vector.<F_itemTip>;
      
      private var m_vecLight:Vector.<MovieClip>;
      
      private var m_vecLightTips:Vector.<F_itemTip>;
      
      private var m_mcBG:MovieClip;
      
      private var m_btnUnlcok:SimpleButton;
      
      private var m_btnAddHole:SimpleButton;
      
      private var m_txtMax:F_label;
      
      private var m_bRollHole:Boolean;
      
      private var m_bDelay:Boolean;
      
      private var m_iLock:int;
      
      private var m_bLock:Boolean;
      
      public function InscriptionPanel(param1:MovieClip, param2:UIComponent, param3:SoulGodWeaponPanel)
      {
         super(param1);
         m_kMainView = param1;
         m_kMovieMgr = param2;
         InitData();
         InitUI();
         RegisterEvetn();
      }
      
      private function InitData() : void
      {
         m_bRollHole = false;
         m_bDelay = false;
         m_bLock = false;
         m_iLock = 0;
      }
      
      private function InitUI() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         m_btnClose = m_kMainView["fla_btnClose"];
         m_mcLock = m_kMainView["fla_mcLock"];
         m_mcLevelLow = m_kMainView["fla_mcLevelLow"];
         m_mcCost = m_kMainView["fla_mcCost"];
         m_txtCost = new F_label(m_mcCost["fla_textCost"]);
         m_txtHave = new F_label(m_mcCost["fla_textHave"]);
         m_btnUnlcok = m_kMainView["fla_btnUnlock"];
         m_btnAddHole = m_kMainView["fla_mcAddHole"];
         m_txtMax = new F_label(m_kMainView["fla_txtMax"]);
         m_mcBG = m_kMainView["fla_mcBG"];
         m_mcBG.gotoAndStop(0);
         m_mcNation = m_kMainView["fla_mcNationMain"];
         m_mcExplain = m_kMainView["fla_mcAddHoleExplain"];
         m_mcNation.gotoAndStop(0);
         m_vecNation = new Vector.<MovieClip>();
         m_vecNation.push(m_kMainView["fla_mcNation1"]);
         m_vecNation.push(m_kMainView["fla_mcNation2"]);
         m_vecNation.push(m_kMainView["fla_mcNation3"]);
         m_vecNation.push(m_kMainView["fla_mcNation4"]);
         m_vecNation.push(m_kMainView["fla_mcNation5"]);
         m_vecNation.push(m_kMainView["fla_mcNation6"]);
         m_vecNationTips = new Vector.<F_itemTip>();
         m_vecNationTips.push(new F_itemTip(m_kMainView["fla_mcNation1"]));
         m_vecNationTips.push(new F_itemTip(m_kMainView["fla_mcNation2"]));
         m_vecNationTips.push(new F_itemTip(m_kMainView["fla_mcNation3"]));
         m_vecNationTips.push(new F_itemTip(m_kMainView["fla_mcNation4"]));
         m_vecNationTips.push(new F_itemTip(m_kMainView["fla_mcNation5"]));
         m_vecNationTips.push(new F_itemTip(m_kMainView["fla_mcNation6"]));
         m_vecLock = new Vector.<MovieClip>();
         m_vecLock.push(m_kMainView["fla_mcLock1"]);
         m_vecLock.push(m_kMainView["fla_mcLock2"]);
         m_vecLock.push(m_kMainView["fla_mcLock3"]);
         m_vecLock.push(m_kMainView["fla_mcLock4"]);
         m_vecLock.push(m_kMainView["fla_mcLock5"]);
         m_vecLock.push(m_kMainView["fla_mcLock6"]);
         m_vecLockTips = new Vector.<F_itemTip>();
         m_vecLockTips.push(new F_itemTip(m_kMainView["fla_mcLock1"]));
         m_vecLockTips.push(new F_itemTip(m_kMainView["fla_mcLock2"]));
         m_vecLockTips.push(new F_itemTip(m_kMainView["fla_mcLock3"]));
         m_vecLockTips.push(new F_itemTip(m_kMainView["fla_mcLock4"]));
         m_vecLockTips.push(new F_itemTip(m_kMainView["fla_mcLock5"]));
         m_vecLockTips.push(new F_itemTip(m_kMainView["fla_mcLock6"]));
         m_vecLight = new Vector.<MovieClip>();
         m_vecLight.push(m_kMainView["fla_mcLight1"]);
         m_vecLight.push(m_kMainView["fla_mcLight2"]);
         m_vecLight.push(m_kMainView["fla_mcLight3"]);
         m_vecLight.push(m_kMainView["fla_mcLight4"]);
         m_vecLight.push(m_kMainView["fla_mcLight5"]);
         m_vecLight.push(m_kMainView["fla_mcLight6"]);
         m_vecLightTips = new Vector.<F_itemTip>();
         m_vecLightTips.push(new F_itemTip(m_kMainView["fla_mcLight1"]));
         m_vecLightTips.push(new F_itemTip(m_kMainView["fla_mcLight2"]));
         m_vecLightTips.push(new F_itemTip(m_kMainView["fla_mcLight3"]));
         m_vecLightTips.push(new F_itemTip(m_kMainView["fla_mcLight4"]));
         m_vecLightTips.push(new F_itemTip(m_kMainView["fla_mcLight5"]));
         m_vecLightTips.push(new F_itemTip(m_kMainView["fla_mcLight6"]));
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         _loc2_ = 0;
         while(_loc2_ < m_vecLightTips.length)
         {
            _loc3_ = [_loc2_ + 1];
            m_vecLightTips[_loc2_].tipContent = GodWeaponControl.getInstance().getInscriptionTips(_loc1_.ball,_loc3_);
            m_vecNationTips[_loc2_].tipContent = "敌国铭文\n附加属性:无";
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_vecNation.length)
         {
            m_vecNation[_loc2_].gotoAndStop(5);
            m_kMovieMgr.pushMovingObject(m_vecLight[_loc2_]);
            _loc2_++;
         }
      }
      
      public function Update() : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc7_:Array = null;
         var _loc3_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc1_:int = int(_loc3_.ball.soulBallLv);
         var _loc6_:int = int(_loc3_.ball.inscriptionNum);
         var _loc4_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc3_.itemId);
         if(_loc6_ == 0)
         {
            m_mcLock.visible = true;
            m_btnUnlcok.visible = true;
            if(_loc1_ < 50)
            {
               m_mcLevelLow.visible = true;
               m_mcCost.visible = false;
               m_btnUnlcok.filters = ColorTool.FILTER_GREY_COLOR;
               m_btnUnlcok.mouseEnabled = false;
            }
            else
            {
               m_mcLevelLow.visible = false;
               m_mcCost.visible = true;
               m_btnUnlcok.filters = [];
               m_btnUnlcok.mouseEnabled = true;
            }
            m_mcNation.visible = false;
            m_mcExplain.visible = false;
            m_btnAddHole.visible = false;
            m_txtMax.visible = false;
         }
         else
         {
            m_mcLock.visible = false;
            m_btnUnlcok.visible = false;
            m_mcLevelLow.visible = false;
            m_mcCost.visible = true;
            m_mcNation.visible = true;
            m_mcNation.gotoAndStop(_loc4_.country);
            m_mcExplain.visible = true;
            m_btnAddHole.visible = true;
            _loc2_ = true;
            _loc5_ = 1;
            while(_loc5_ <= m_vecNation.length)
            {
               if(_loc3_.ball.getInscriptionHole(_loc5_) != _loc4_.country)
               {
                  _loc2_ = false;
                  break;
               }
               _loc5_++;
            }
            if(_loc2_)
            {
               m_btnAddHole.visible = false;
               m_txtMax.visible = true;
            }
            else
            {
               m_btnAddHole.filters = [];
               m_btnAddHole.mouseEnabled = true;
               m_txtMax.visible = false;
            }
            _loc5_ = 0;
            while(_loc5_ < m_vecLightTips.length)
            {
               _loc7_ = [_loc5_ + 1];
               if(_loc3_.ball.getInscriptionHole(_loc5_ + 1) == _loc4_.country)
               {
                  m_vecLockTips[_loc5_].tipContent = GodWeaponControl.getInstance().getInscriptionTips(_loc3_.ball,_loc7_);
               }
               else
               {
                  m_vecLockTips[_loc5_].tipContent = "敌国铭文\n附加属性:无";
               }
               _loc5_++;
            }
         }
         m_mcBG.gotoAndStop(_loc4_.country);
         disAllLock();
         UpdateHole();
         UpdateCost();
      }
      
      private function UpdateHole() : void
      {
         var _loc4_:int = 0;
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc5_:int = int(_loc1_.ball.inscriptionNum);
         var _loc2_:int = 0;
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_.itemId);
         _loc4_ = 0;
         while(_loc4_ < m_vecNation.length)
         {
            if(_loc5_ == 0)
            {
               m_vecNation[_loc4_].visible = false;
               m_vecLight[_loc4_].visible = false;
            }
            else
            {
               _loc2_ = int(_loc1_.ball.getInscriptionHole(_loc4_ + 1));
               if(_loc2_ == 0)
               {
                  _loc2_ = 5;
               }
               m_vecNation[_loc4_].visible = true;
               m_vecNation[_loc4_].gotoAndStop(_loc2_);
               if(_loc2_ == _loc3_.country)
               {
                  m_vecLight[_loc4_].visible = true;
                  m_vecLight[_loc4_].gotoAndStop(_loc2_);
               }
               else
               {
                  m_vecLight[_loc4_].visible = false;
               }
            }
            _loc4_++;
         }
      }
      
      private function UpdateCost() : void
      {
         m_txtHave.text = String(MoneyControl.getInstance().copper);
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc1_.ball.inscriptionNum != 6)
         {
            m_txtCost.text = "1000";
            return;
         }
         var _loc2_:InscriptionPercentXmlData = SoulModel.getInstance().getInscriptionPercent().getValue(m_iLock);
         if(_loc2_)
         {
            m_txtCost.text = String(_loc2_.costCoin);
         }
      }
      
      private function disAllLock() : void
      {
         if(m_bLock)
         {
            m_bLock = false;
            return;
         }
         for each(var _loc1_:MovieClip in m_vecLock)
         {
            _loc1_.visible = false;
         }
         m_iLock = 0;
      }
      
      private function AddLock(param1:int) : void
      {
         if(param1 < 1 || param1 > m_vecLock.length || m_bRollHole)
         {
            return;
         }
         m_vecLock[param1 - 1].visible = true;
         m_iLock = m_iLock + 1;
      }
      
      private function DelLock(param1:int) : void
      {
         if(param1 < 1 || param1 > m_vecLock.length || m_bRollHole)
         {
            return;
         }
         m_vecLock[param1 - 1].visible = false;
         m_iLock = m_iLock - 1;
      }
      
      private function AddHole() : Boolean
      {
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc3_:int = 0;
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc4_:int = int(_loc1_.ball.inscriptionNum);
         var _loc2_:InscriptionPercentXmlData = SoulModel.getInstance().getInscriptionPercent().getValue(m_iLock);
         var _loc7_:String = "";
         if(MoneyControl.getInstance().copper < _loc2_.costCoin)
         {
            _loc7_ = "铜币不足!";
            _loc5_ = new PromptMsgCanCallBack(_loc7_,"系统提示",4);
            _loc5_.noLabel = "确认";
            _loc5_.yesLabel = "商城逛逛";
            _loc5_.yesCallBack = OpenMall;
            PromptWindowControl.getInstance().prompt(_loc5_);
            return false;
         }
         var _loc6_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < m_vecLock.length)
         {
            if(m_vecLock[_loc3_].visible == false)
            {
               _loc6_.push(_loc3_ + 1);
            }
            _loc3_++;
         }
         if(_loc6_.length == 0)
         {
            _loc7_ = "全部锁住了!";
            _loc5_ = new PromptMsgCanCallBack(_loc7_,"系统提示",3);
            _loc5_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc5_);
            return false;
         }
         Send.sendInscriptionAddHole(_loc1_.slotId,_loc6_);
         return true;
      }
      
      private function OpenMall() : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
      }
      
      private function RegisterEvetn() : void
      {
         var _loc4_:MovieClip = null;
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         m_btnClose.addEventListener("click",OnBtnCloseClicked);
         m_btnUnlcok.addEventListener("click",OnBtnUnlockClicked);
         m_btnAddHole.addEventListener("click",OnBtnAddHole1Clicked);
         Global.g_LocalEvents.addEventListener("INSCRIPTION_ROLL_RESULT",OnRollResult);
         Global.g_LocalEvents.addEventListener("INSCRIPTION_ROLL_STOP",OnRollStop);
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_vecNation.length)
         {
            _loc4_ = m_vecNation[_loc3_];
            _loc4_["hole"] = _loc3_ + 1;
            _loc4_.mouseEnabled = true;
            _loc4_.addEventListener("click",OnNationClicked);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_vecLight.length)
         {
            _loc2_ = m_vecLight[_loc3_];
            _loc2_["hole"] = _loc3_ + 1;
            _loc2_.mouseEnabled = true;
            _loc2_.addEventListener("click",OnLightClicked);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_vecLock.length)
         {
            _loc1_ = m_vecLock[_loc3_];
            _loc1_["hole"] = _loc3_ + 1;
            _loc1_.mouseEnabled = true;
            _loc1_.addEventListener("click",OnLockClicked);
            _loc3_++;
         }
      }
      
      private function OnBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
         SoulControl.getInstance().updateSoulPanel();
      }
      
      private function OnBtnUnlockClicked(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         Send.sendInscriptionOpen(_loc2_.slotId);
      }
      
      private function OnBtnAddHole1Clicked(param1:MouseEvent) : void
      {
         if(!AddHole())
         {
            return;
         }
         StartRoll();
         m_bLock = true;
         m_btnAddHole.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnAddHole.mouseEnabled = false;
      }
      
      private function OnNationClicked(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         AddLock(_loc2_["hole"]);
         UpdateCost();
      }
      
      private function OnLightClicked(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         AddLock(_loc2_.parent["hole"]);
         UpdateCost();
      }
      
      private function OnLockClicked(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         DelLock(_loc2_["hole"]);
         UpdateCost();
      }
      
      private function StartRoll() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc3_:int = int(_loc1_.ball.inscriptionNum);
         m_bRollHole = true;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(m_vecLock[_loc2_].visible == false && m_vecNation[_loc2_].visible == true)
            {
               m_vecNation[_loc2_].gotoAndPlay(_loc1_.ball.getInscriptionHole(_loc2_ + 1));
            }
            _loc2_++;
         }
      }
      
      private function OnRollResult(param1:Event) : void
      {
         if(m_bDelay)
         {
            return;
         }
         if(!m_bRollHole)
         {
            SoulControl.getInstance().updateSoulPanel();
            return;
         }
         DelayManage.getInstance().doDelay(2000,onCompleteRollHole);
         m_bDelay = true;
      }
      
      private function OnRollStop(param1:Event) : void
      {
         m_bDelay = false;
         m_bRollHole = false;
         SoulControl.getInstance().updateSoulPanel();
      }
      
      private function onCompleteRollHole() : void
      {
         m_bDelay = false;
         m_bRollHole = false;
         UpdateHole();
         DelayManage.getInstance().doDelay(1000,onAddHoleOpen);
         SoulControl.getInstance().inscriptionOK();
      }
      
      private function onAddHoleOpen() : void
      {
         SoulControl.getInstance().updateSoulPanel();
      }
   }
}

