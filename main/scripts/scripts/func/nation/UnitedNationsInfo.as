package func.nation
{
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.TowerBuildingData;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.ui.KingdomLevelProgress;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class UnitedNationsInfo extends CommonSubUI
   {
      
      protected var m_type:int;
      
      private var m_mcIcon:MovieClip;
      
      private var m_textLevel:F_label;
      
      private var m_btnLevelUp:F_button;
      
      private var m_mcLevelUp:MovieClip;
      
      private var m_mcShining:MovieClip;
      
      private var m_levelUpTip:F_itemTip;
      
      private var m_preIconLevel:int = -1;
      
      private var m_mainView:MovieClip;
      
      private var m_txtWallDuration:TextField;
      
      private var m_txtSoul:TextField;
      
      private var m_txtSoldier:TextField;
      
      private var m_txtArrow:TextField;
      
      private var m_nationIcon:MovieClip;
      
      private var m_needProgressItem:KingdomLevelProgress;
      
      public function UnitedNationsInfo(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_type = 1;
         m_mainView = m_content as MovieClip;
         m_mcIcon = m_mainView["fla_mcIcon"] as MovieClip;
         m_textLevel = new F_label(m_mainView["fla_textLevel"] as TextField);
         m_textLevel.bold = true;
         m_mcLevelUp = m_mainView["fla_mcLevelUp"];
         m_mcShining = m_mcLevelUp["fla_mcShining"];
         m_mcShining.stop();
         m_mcShining.visible = false;
         m_mcShining.mouseEnabled = false;
         m_mcShining.mouseChildren = false;
         this.pushMovingObject(m_mcShining);
         m_levelUpTip = new F_itemTip(m_mcLevelUp);
         m_btnLevelUp = new F_button(m_mcLevelUp["fla_btnLevelUp"] as SimpleButton);
         m_btnLevelUp.addEventListener("click",onClickLevelUp);
         m_nationIcon = m_content["fla_mcIconNation"];
         m_needProgressItem = new KingdomLevelProgress(m_content["fla_mcNeedProgress"],m_parentPanel,1);
         m_txtWallDuration = m_mainView["fla_txtDuration"];
         m_txtSoldier = m_mainView["fla_txtSoilderCount"];
         m_txtSoul = m_mainView["fla_txtSoul"];
         m_txtArrow = m_mainView["fla_txtArrowNum"];
      }
      
      private function onClickLevelUp(param1:MouseEvent) : void
      {
         if(KingdomModule.getInstance().requestLevelUp(this.m_type))
         {
            m_parentPanel.hide();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         super.abs_update();
         var _loc1_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(this.m_type);
         if(this.m_mcIcon)
         {
            if(m_preIconLevel != _loc1_.iconLevel)
            {
               m_preIconLevel = _loc1_.iconLevel;
               this.m_mcIcon.gotoAndStop(m_preIconLevel);
            }
         }
         this.m_textLevel.text = "Lv." + _loc1_.level;
         var _loc7_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(this.m_type,_loc1_.level);
         var _loc2_:String = "";
         if(!_loc7_ || _loc7_.length == 0)
         {
            _loc2_ += "已满级";
         }
         else
         {
            _loc2_ += "<p>下一等级:" + (_loc1_.level + 1) + "</p>";
            if(this.m_type != 1 && this.m_type != 101)
            {
               _loc8_ = KingdomDataControl.getInstance().getBuildingLevel(1);
               if(_loc8_ >= _loc1_.level + 1)
               {
                  _loc2_ += "<p>需要主城" + (_loc1_.level + 1) + "级</p>";
               }
               else
               {
                  _loc2_ += "<p><font color=\'#ff0000\'>需要主城" + (_loc1_.level + 1) + "级</font></p>";
               }
            }
            _loc2_ += "<p>升级消耗:</p>";
            if(_loc7_[34] > 0)
            {
               _loc5_ = KingdomDataControl.getInstance().getResNumByType(34);
               if(_loc5_ >= _loc7_[34])
               {
                  _loc2_ += "<p>肉块:" + _loc7_[34] + "</p>";
               }
               else
               {
                  _loc2_ += "<p><font color=\'#ff0000\'>肉块:" + _loc7_[34] + "</font></p>";
               }
            }
            if(_loc7_[33] > 0)
            {
               _loc3_ = KingdomDataControl.getInstance().getResNumByType(33);
               if(_loc3_ >= _loc7_[33])
               {
                  _loc2_ += "<p>石料:" + _loc7_[33] + "</p>";
               }
               else
               {
                  _loc2_ += "<p><font color=\'#ff0000\'>石料:" + _loc7_[33] + "</font></p>";
               }
            }
            if(_loc7_[30049] > 0)
            {
               _loc10_ = KingdomDataControl.getInstance().getResNumByType(30049);
               if(_loc10_ >= _loc7_[30049])
               {
                  _loc2_ += "<p>好友捐赠石料:" + _loc7_[30049] + "</p>";
               }
               else
               {
                  _loc2_ += "<p><font color=\'#ff0000\'>好友捐赠石料:" + _loc7_[30049] + "</font></p>";
               }
            }
         }
         m_levelUpTip.tipContent = _loc2_;
         var _loc11_:int = KingdomDataControl.getInstance().checkCanLevelUp(this.m_type);
         if(_loc11_ == 0)
         {
            m_mcShining.visible = true;
            m_mcShining.play();
         }
         else
         {
            m_mcShining.visible = false;
            m_mcShining.stop();
         }
         m_nationIcon.gotoAndStop(GameData.me.country);
         m_needProgressItem.abs_update();
         var _loc6_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc12_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         m_txtArrow.text = _loc12_.arrowNum.toString();
         m_txtWallDuration.text = _loc6_.duration.toString() + "%";
         _loc9_ = 0;
         while(_loc9_ < _loc6_.haveSoldierArr.length)
         {
            _loc4_ += _loc6_.haveSoldierArr[_loc9_];
            _loc9_++;
         }
         m_txtSoldier.text = _loc4_.toString();
         m_txtSoul.text = _loc6_.curSoul == null ? "无" : _loc6_.curSoul.name;
      }
   }
}

