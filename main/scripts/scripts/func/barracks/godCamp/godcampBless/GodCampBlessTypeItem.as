package func.barracks.godCamp.godcampBless
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import func.barracks.godCamp.ui.GodCampFuncBtn;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.DisplayObjectUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class GodCampBlessTypeItem extends CommonSubUI
   {
      
      private static const TITLE_ARR:Array = ["","兵营","远航","校场","卧龙塔","秣马厉兵","兵贵神速"];
      
      private var m_txtEnergy:F_label;
      
      private var m_btnCharge:GodCampFuncBtn;
      
      private var m_btnCharged:SimpleButton;
      
      private var m_btnLevelUp:GodCampFuncBtn;
      
      private var m_btnFull:SimpleButton;
      
      private var m_mcBlessType:MovieClip;
      
      private var m_btnPray:GodCampFuncBtn;
      
      private var m_mcPrayed:MovieClip;
      
      private var m_mcBuffEffect:MovieClip;
      
      private var m_buffEffectTip:F_itemTip;
      
      private var m_mcLevelUpAnimation:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_contentItemTip:F_itemTip;
      
      private var m_levelUpTip:F_itemTip;
      
      private var m_txtLevel:F_label;
      
      private var m_mcLevelProgress:MovieClip;
      
      public function GodCampBlessTypeItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtLevel = new F_label(m_content["fla_txtLevel"]);
         m_txtLevel.bold = true;
         m_levelUpTip = new F_itemTip(m_content["fla_btnLevelUp"]);
         m_txtEnergy = new F_label(m_content["fla_txtEnergy"]);
         m_btnCharge = new GodCampFuncBtn(m_content["fla_btnCharge"],21,m_parentPanel);
         m_btnCharged = m_content["fla_btnCharged"];
         m_btnCharged.enabled = false;
         m_btnFull = m_content["fla_btnFull"];
         m_btnFull.enabled = false;
         m_mcLevelProgress = m_content["fla_mcLevel"];
         m_mcLevelProgress.stop();
         m_mcLevelProgress.visible = false;
         m_mcProgress = m_content["fla_mcProgress"];
         m_mcProgress.stop();
         m_btnLevelUp = new GodCampFuncBtn(m_content["fla_btnLevelUp"],101,m_parentPanel);
         m_btnPray = new GodCampFuncBtn(m_content["fla_btnPray"],53,m_parentPanel);
         m_mcBlessType = m_content["fla_mcBuildingBmp"];
         m_contentItemTip = new F_itemTip(m_mcBlessType);
         m_mcLevelUpAnimation = m_content["fla_mcShining"];
         m_mcPrayed = m_content["fla_mcPrayed"];
         m_mcBuffEffect = m_content["fla_mcBuffEffect"];
         m_mcBuffEffect.visible = false;
         m_mcBuffEffect.mouseChildren = false;
         m_mcBuffEffect.mouseEnabled = false;
         m_mcBuffEffect.stop();
         m_buffEffectTip = new F_itemTip(m_mcBuffEffect);
         m_buffEffectTip.tipContent = "昨天祈祷得到了";
         m_mcLevelUpAnimation.mouseChildren = false;
         m_mcLevelUpAnimation.mouseEnabled = false;
         pushMovingObject(m_mcLevelUpAnimation);
         m_btnLevelUp.updateParamArr(m_uiIndex);
         m_btnCharge.updateParamArr(m_uiIndex);
         m_btnPray.updateParamArr(m_uiIndex);
         pushMovingObject(m_mcLevelUpAnimation);
         pushMovingObject(m_mcBuffEffect);
      }
      
      override public function abs_update() : void
      {
         var _loc5_:int = 0;
         super.abs_update();
         m_btnCharge.visible = false;
         m_btnCharged.visible = false;
         m_btnFull.visible = false;
         m_btnLevelUp.visible = false;
         m_btnPray.visible = false;
         m_mcPrayed.visible = false;
         m_mcProgress.visible = false;
         m_mcLevelProgress.visible = false;
         m_mcLevelUpAnimation.visible = false;
         m_txtEnergy.visible = false;
         var _loc3_:GodCampBlessDataControl = GodCampBlessDataControl.getInstance();
         m_levelUpTip.tipContent = _loc3_.getLevelUpDescHtml(m_uiIndex);
         m_mcBlessType.gotoAndStop(m_uiIndex);
         var _loc2_:int = int(_loc3_.blessEnergyArr[m_uiIndex]);
         var _loc1_:int = GodCampBlessConfigData.getInstance().getItem(m_uiIndex,1).needPower;
         var _loc4_:GodCampBlessDataControl = GodCampBlessDataControl.getInstance();
         if(_loc4_.checkEnergyEnough(m_uiIndex) == false)
         {
            m_mcProgress.visible = true;
            if(_loc4_.checkIsCharged(m_uiIndex))
            {
               m_btnCharged.visible = true;
            }
            else
            {
               m_btnCharge.visible = true;
            }
            DisplayObjectUtils.stopMovieClip(m_mcLevelUpAnimation);
            m_mcProgress.gotoAndStop(Math.floor(100 * (_loc2_ / _loc1_)));
            m_txtEnergy.visible = true;
            m_txtEnergy.text = _loc2_ + "/" + _loc1_ + "能量";
         }
         else
         {
            m_mcLevelProgress.visible = true;
            _loc5_ = _loc4_.blessLevelArr[m_uiIndex] % 5 != 0 ? _loc4_.blessLevelArr[m_uiIndex] % 5 : 5;
            m_mcLevelProgress.gotoAndStop(50 * (_loc5_ / 5));
            if(_loc4_.checkIsPrayed(m_uiIndex))
            {
               m_mcPrayed.visible = true;
            }
            else
            {
               m_btnPray.visible = true;
            }
            if(_loc4_.blessLevelArr[m_uiIndex] >= 10)
            {
               m_btnFull.visible = true;
            }
            else
            {
               m_btnLevelUp.visible = true;
               if(_loc4_.checkCanLevelUp(m_uiIndex))
               {
                  m_mcLevelUpAnimation.visible = true;
                  DisplayObjectUtils.playMovieClip(m_mcLevelUpAnimation);
               }
               else
               {
                  m_mcLevelUpAnimation.visible = false;
                  DisplayObjectUtils.stopMovieClip(m_mcLevelUpAnimation);
               }
            }
         }
         m_txtLevel.text = _loc4_.blessLevelArr[m_uiIndex] >= 1 ? "Lv." + _loc4_.blessLevelArr[m_uiIndex] : "";
         if(_loc4_.checkHaveBuff(m_uiIndex))
         {
            m_mcBuffEffect.visible = true;
            m_mcBuffEffect.play();
         }
         else
         {
            m_mcBuffEffect.visible = false;
            m_mcBuffEffect.stop();
         }
         updateTipContent(_loc4_);
      }
      
      private function updateTipContent(param1:GodCampBlessDataControl) : void
      {
         var _loc8_:String = "";
         var _loc2_:String = "";
         var _loc5_:String = "";
         var _loc6_:int = int(param1.blessLevelArr[m_uiIndex]);
         var _loc9_:int = _loc6_ + 1;
         var _loc7_:GodCampBlessConfigDataItem = GodCampBlessConfigData.getInstance().getItem(m_uiIndex,_loc6_);
         var _loc4_:GodCampBlessConfigDataItem = GodCampBlessConfigData.getInstance().getItem(m_uiIndex,_loc9_);
         if(param1.checkEnergyEnough(m_uiIndex) == false)
         {
            _loc8_ = StringUtil.format("{0}祝福\n未开启\n\n",TITLE_ARR[m_uiIndex]);
         }
         else
         {
            _loc8_ = StringUtil.format("{0}祝福\nLv.{1}\n\n",TITLE_ARR[m_uiIndex],param1.blessLevelArr[m_uiIndex].toString());
         }
         if(_loc7_)
         {
            _loc2_ = StringUtil.format("{0}\n\n",_loc7_.effectDesc);
         }
         else
         {
            _loc2_ = "";
         }
         if(_loc4_)
         {
            _loc5_ = StringUtil.format("下一等级：\n{0}",_loc4_.effectDesc);
         }
         else
         {
            _loc5_ = "已满级";
         }
         var _loc3_:String = StringUtil.format("<font color=\'#ffcc00\' size=\'15\'>{0}</font><font color=\'#ffffff\' size=\'13\'>{1}</font><font color=\'#ff0000\' size=\'13\'>{2}</font>",_loc8_,_loc2_,_loc5_);
         m_contentItemTip.tipContent = _loc3_;
      }
   }
}

