package ui.soul.godSelected
{
   import animation.ITween;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.propData.WeaponInfo;
   import data.soul.SoulModel;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.godvalley.GodValleyController;
   import ui.godSelected.GodSelectedControl;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class GodSelectedSoulInfo implements ITween
   {
      
      private const HOLE_OPEN_LEVEL:Array = [60,70,80,90,100];
      
      private var m_content:MovieClip;
      
      private var m_curShowSoul:int;
      
      private var m_shape:Shape;
      
      private var m_weaponGhostHole:Vector.<WeaponGhostHole>;
      
      private var m_weaponType:ResetBitmap;
      
      private var m_weaponBackground:ResetBitmap;
      
      private var m_weaponName:F_label;
      
      private var m_txtOldAttrList:Vector.<TextField>;
      
      private var m_txtOldNameList:Vector.<TextField>;
      
      private var m_txtNewAttrList:Vector.<TextField>;
      
      private var m_txtAttrList:Vector.<TextField>;
      
      private var m_mcToList:Vector.<MovieClip>;
      
      private var m_txtOldName:TextField;
      
      private var m_txtOldScore:TextField;
      
      private var m_txtNewScore:TextField;
      
      private var m_txtTotalScore:TextField;
      
      private var m_txtUpZhanLi:TextField;
      
      private var m_mcTo:MovieClip;
      
      private var m_txtOldScoreBaseX:Number;
      
      private var m_txtOldAttrBaseXList:Array;
      
      private var m_txtArrive:TextField;
      
      private var m_tip:F_itemTip;
      
      private var m_mcTip:MovieClip;
      
      private var m_btnGo:F_button;
      
      private var m_tabBar:F_tabBar;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_weaponBag:WeaponGhostBag;
      
      private var m_attrSelectIndex:int;
      
      private const TAB_NAMES:Array = [0,"All",2,3,4,5];
      
      private const ATTR_NAMES:Array = ["攻击","命中","暴击","气血","防御","坚韧"];
      
      private var m_specIdList:Array = [];
      
      public function GodSelectedSoulInfo(param1:MovieClip, param2:WeaponGhostBag = null)
      {
         super();
         m_content = param1;
         m_weaponBag = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:int = 0;
         var _loc3_:WeaponGhostHole = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:TextField = null;
         var _loc7_:TextField = null;
         var _loc9_:TextField = null;
         var _loc10_:TextField = null;
         var _loc8_:MovieClip = m_content["fla_mcWeaponHolder"] as MovieClip;
         m_shape = new Shape();
         m_shape.filters = [new GlowFilter(16734976,1,5,5,1.28,1)];
         _loc8_.addChildAt(m_shape,1);
         _loc8_.addEventListener("mouseUp",onMouseUp);
         m_weaponGhostHole = new Vector.<WeaponGhostHole>();
         _loc4_ = 1;
         while(_loc4_ <= HOLE_OPEN_LEVEL.length)
         {
            _loc3_ = new WeaponGhostHole(_loc8_["fla_mcHole" + _loc4_] as MovieClip,_loc4_);
            m_weaponGhostHole.push(_loc3_);
            _loc4_++;
         }
         m_weaponName = new F_label(m_content["fla_txtWeaponName"] as TextField);
         m_weaponType = new ResetBitmap();
         m_weaponType.x = -280;
         m_weaponType.y = 25;
         m_content.addChild(m_weaponType);
         m_weaponBackground = new ResetBitmap();
         _loc8_.addChildAt(m_weaponBackground,1);
         m_btnGo = new F_button(_loc8_["fla_btnGo"]);
         m_btnGo.visible = false;
         m_tabBar = new F_tabBar();
         _loc5_ = 1;
         while(_loc5_ <= 5)
         {
            m_tabBar.pushSimpleBtn(m_content["fla_btnItem" + _loc5_] as SimpleButton);
            _loc5_++;
         }
         m_tabBar.selectIndex = 1;
         m_tabBar.addEventListener("itemClick",onSwitchTab);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc6_ = 1;
         while(_loc6_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_content["fla_checkBox" + _loc6_] as MovieClip);
            _loc6_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_tip = new F_itemTip(m_content["Fla_btnTip"]);
         m_mcTip = m_content["fla_mcTip"];
         m_mcTip.visible = false;
         m_content["Fla_btnTip"].addEventListener("mouseOver",onTipOver);
         m_content["Fla_btnTip"].addEventListener("mouseOut",onTipOut);
         m_txtOldAttrList = new Vector.<TextField>();
         m_txtOldNameList = new Vector.<TextField>();
         m_txtNewAttrList = new Vector.<TextField>();
         m_txtAttrList = new Vector.<TextField>();
         m_mcToList = new Vector.<MovieClip>();
         m_txtOldAttrBaseXList = [];
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            _loc2_ = m_mcTip["fla_txtItem" + _loc1_]["fla_txtOldName"];
            _loc7_ = m_mcTip["fla_txtItem" + _loc1_]["fla_txtOldAttr"];
            _loc9_ = m_mcTip["fla_txtItem" + _loc1_]["fla_txtNewAttr"];
            _loc10_ = m_content["fla_txtAttr" + _loc1_];
            _loc2_.text = ATTR_NAMES[_loc1_ - 1];
            _loc7_.text = "0";
            _loc9_.text = "0";
            _loc10_.text = "0";
            m_txtOldNameList.push(_loc2_);
            m_txtOldAttrList.push(_loc7_);
            m_txtOldAttrBaseXList.push(_loc7_.x);
            m_txtNewAttrList.push(_loc9_);
            m_txtAttrList.push(_loc10_);
            m_mcToList.push(m_mcTip["fla_txtItem" + _loc1_]["fla_mcTo"]);
            _loc1_++;
         }
         m_txtOldName = m_mcTip["fla_txtItem0"]["fla_txtOldName"];
         m_txtOldName.text = "评分";
         m_txtOldScore = m_mcTip["fla_txtItem0"]["fla_txtOldAttr"];
         m_txtOldScore.text = "0";
         m_txtNewScore = m_mcTip["fla_txtItem0"]["fla_txtNewAttr"];
         m_txtNewScore.text = "0";
         m_mcTo = m_mcTip["fla_txtItem0"]["fla_mcTo"] as MovieClip;
         m_txtTotalScore = m_content["fla_txtQiHunScore"];
         m_txtTotalScore.text = "0";
         m_txtUpZhanLi = m_content["fla_txtUpPowerScore"];
         m_txtUpZhanLi.text = "0";
         m_txtArrive = m_content["fla_txtArrive"];
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onIntro(param1:MouseEvent) : void
      {
         GodSelectedControl.getInstance().openIntroduction(2);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         SoulControl.getInstance().closePanel();
         GodValleyController.instance.onOpenGodValley();
      }
      
      public function refreshCurSoul() : void
      {
         var _loc2_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         var _loc1_:int = GodSelectedControl.getInstance().getQiHunScoreTotalBySoulProp(_loc2_);
         SoulAttrCalculater.getInstance().calcAttr(_loc2_);
         this.refreshHole(_loc2_);
         this.refreshWeapon(_loc2_);
         m_txtTotalScore.text = String(_loc1_);
         m_txtArrive.text = GodSelectedControl.getInstance().effectScore;
         m_txtUpZhanLi.text = SoulAttrCalculater.getInstance().combatQuHun;
         refreshScoreTip(_loc1_);
      }
      
      private function refreshScoreTip(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Object = GodSelectedControl.getInstance().getQiHunScoreStageData(param1);
         var _loc5_:Array = _loc2_ && _loc2_.oldAttr ? _loc2_.oldAttr : [0,0,0,0,0,0];
         var _loc3_:Array = _loc2_ && _loc2_.newAttr ? _loc2_.newAttr : [0,0,0,0,0,0];
         var _loc4_:Boolean = _loc2_ && _loc2_.isMax;
         if(isNaN(m_txtOldScoreBaseX))
         {
            m_txtOldScoreBaseX = m_txtOldScore.x;
         }
         if(m_txtOldAttrBaseXList == null)
         {
            m_txtOldAttrBaseXList = [];
         }
         if(m_txtOldAttrBaseXList.length != m_txtOldAttrList.length)
         {
            m_txtOldAttrBaseXList = [];
            _loc6_ = 0;
            while(_loc6_ < m_txtOldAttrList.length)
            {
               m_txtOldAttrBaseXList.push(m_txtOldAttrList[_loc6_].x);
               _loc6_++;
            }
         }
         m_txtOldName.text = _loc4_ ? "评分已达到最高" : "评分";
         m_txtOldScore.text = _loc2_ ? _loc2_.oldScore : param1;
         m_txtOldScore.visible = !_loc4_;
         m_txtNewScore.text = _loc2_ ? _loc2_.newScore : param1;
         m_txtNewScore.visible = !_loc4_;
         m_mcTo.visible = !_loc4_;
         m_txtOldName.x = m_txtOldScoreBaseX + (_loc4_ ? -27 : -45);
         _loc6_ = 0;
         while(_loc6_ < m_txtOldAttrList.length)
         {
            m_txtOldAttrList[_loc6_].text = int(_loc5_[_loc6_]);
            m_txtNewAttrList[_loc6_].text = int(_loc3_[_loc6_]);
            m_txtAttrList[_loc6_].text = int(_loc5_[_loc6_]);
            m_txtOldAttrList[_loc6_].x = Number(m_txtOldAttrBaseXList[_loc6_]) + (_loc4_ ? 42 : 0);
            m_txtOldNameList[_loc6_].x = Number(m_txtOldAttrBaseXList[_loc6_]) + (_loc4_ ? -7 : -45);
            m_txtNewAttrList[_loc6_].visible = !_loc4_;
            m_mcToList[_loc6_].visible = !_loc4_;
            _loc6_++;
         }
      }
      
      private function refreshWeapon(param1:PropBaseData) : void
      {
         if(m_curShowSoul == param1.itemId)
         {
            return;
         }
         m_curShowSoul = param1.itemId;
         var _loc2_:WeaponInfo = GameData.g_weaponGhostList.getInfo(m_curShowSoul);
         if(!_loc2_)
         {
            PromptControl.getInstance().debugText("武器没有配置");
            return;
         }
         m_weaponName.text = _loc2_.name;
         m_weaponBackground.getBitmapDataByStr(_loc2_.background);
         m_weaponBackground.x = _loc2_.backgroundPos[0];
         m_weaponBackground.y = _loc2_.backgroundPos[1];
         m_weaponType.getBitmapDataByStr(_loc2_.type);
         this.refreshHolePosition(_loc2_.holePosition);
         this.refreshLine(_loc2_.lines);
      }
      
      private function refreshHolePosition(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WeaponGhostHole = null;
         var _loc4_:Array = null;
         _loc3_ = 0;
         while(_loc3_ < HOLE_OPEN_LEVEL.length)
         {
            _loc2_ = m_weaponGhostHole[_loc3_];
            _loc4_ = param1[_loc3_];
            if(_loc4_)
            {
               _loc2_.x = _loc4_[0];
               _loc2_.y = _loc4_[1];
            }
            else
            {
               _loc2_.x = 0;
               _loc2_.y = 0;
            }
            _loc3_++;
         }
      }
      
      private function refreshLine(param1:Array) : void
      {
         var _loc4_:WeaponGhostHole = null;
         var _loc2_:WeaponGhostHole = null;
         var _loc3_:int = 0;
         m_shape.graphics.clear();
         if(!param1)
         {
            return;
         }
         m_shape.graphics.lineStyle(2,16709224,1);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = m_weaponGhostHole[int(param1[_loc3_][0]) - 1];
            _loc2_ = m_weaponGhostHole[int(param1[_loc3_][1]) - 1];
            if(_loc4_ && _loc2_)
            {
               m_shape.graphics.moveTo(_loc4_.x,_loc4_.y);
               m_shape.graphics.lineTo(_loc2_.x,_loc2_.y);
            }
            _loc3_++;
         }
      }
      
      private function refreshHole(param1:PropBaseData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:WeaponGhostHole = null;
         var _loc5_:WeaponGhostData = null;
         var _loc2_:Array = null;
         _loc4_ = 0;
         while(_loc4_ < HOLE_OPEN_LEVEL.length)
         {
            _loc3_ = m_weaponGhostHole[_loc4_];
            if(param1.soulBallLv >= int(HOLE_OPEN_LEVEL[_loc4_]))
            {
               _loc3_.isLock = false;
               _loc2_ = param1.weaponGhost[_loc4_ + 1];
               if(_loc2_)
               {
                  _loc3_.setAttrType(0);
                  _loc5_ = GameData.g_weaponGhostList.getProp(_loc2_[0]);
                  if(_loc5_)
                  {
                     _loc5_.soulId = _loc2_[1];
                     _loc5_.level = _loc2_[2];
                     _loc5_.actId++;
                     _loc5_.father = 1;
                     _loc3_.ghostName = "<b>" + TypeSetting.nameQuality(_loc5_.name,_loc5_.quality) + "</b>";
                     _loc3_.ghostLevel = "<b>" + TypeSetting.nameQuality("Lv." + _loc5_.level,_loc5_.quality) + "</b>";
                     _loc3_.isShowLevelUp(true);
                  }
                  else
                  {
                     _loc3_.ghostLevel = "";
                     _loc3_.ghostName = "";
                     _loc3_.isShowLevelUp(false);
                  }
                  _loc3_.grid.addOrUpdateIcon(_loc5_,6,true);
               }
               else
               {
                  _loc3_.setAttrType(GodSelectedControl.getInstance().getQiHunHoleAttrBySoulId(param1.itemId,_loc4_ + 1));
                  _loc3_.ghostLevel = "";
                  _loc3_.ghostName = "";
                  _loc3_.isShowLevelUp(false);
                  _loc3_.grid.addOrUpdateIcon(null,6,true);
               }
            }
            else
            {
               _loc3_.setAttrType(GodSelectedControl.getInstance().getQiHunHoleAttrBySoulId(param1.itemId,_loc4_ + 1));
               _loc3_.isLock = true;
               _loc3_.ghostLevel = "";
               _loc3_.ghostName = HOLE_OPEN_LEVEL[_loc4_] + "级解锁";
               _loc3_.isShowLevelUp(false);
               _loc3_.grid.addOrUpdateIcon(null,6,true);
            }
            _loc4_++;
         }
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         if(m_weaponBag)
         {
            m_weaponBag.setTabIndex(m_tabBar.selectIndex);
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_attrSelectIndex == _loc2_)
         {
            m_checkboxGroup.cleanSelected();
            m_attrSelectIndex = 0;
            m_specIdList = [];
         }
         else
         {
            m_attrSelectIndex = _loc2_;
            m_specIdList = _loc2_ > 0 ? [_loc2_] : [];
         }
         if(m_weaponBag)
         {
            m_weaponBag.setAttrFilter(m_specIdList);
         }
      }
      
      private function onTipOver(param1:MouseEvent) : void
      {
         if(m_mcTip)
         {
            m_mcTip.visible = true;
         }
      }
      
      private function onTipOut(param1:MouseEvent) : void
      {
         if(m_mcTip)
         {
            m_mcTip.visible = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:WeaponGhostHole in m_weaponGhostHole)
         {
            _loc2_.grid.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

