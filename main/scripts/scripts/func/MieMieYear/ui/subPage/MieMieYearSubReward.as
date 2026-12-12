package func.MieMieYear.ui.subPage
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGameNationRewardConfigData;
   import func.sportGameThird.data.SportGameNationRewardConfigDataItem;
   import func.sportGameThird.data.SportSubNationData;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class MieMieYearSubReward extends CommonSubUI
   {
      
      private var m_vecNation:Vector.<MovieClip>;
      
      private var m_vecReward1:Vector.<F_absGrid>;
      
      private var m_vecReward2:Vector.<F_absGrid>;
      
      private var m_vecReward3:Vector.<F_absGrid>;
      
      private var m_vecReward4:Vector.<F_absGrid>;
      
      private var m_vecGetReward:Vector.<SimpleButton>;
      
      public function MieMieYearSubReward(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_vecNation = new Vector.<MovieClip>();
         m_vecGetReward = new Vector.<SimpleButton>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_vecNation.push(m_content["fla_mcNation" + _loc1_]);
            m_vecNation[_loc1_ - 1].stop();
            m_vecGetReward.push(m_content["fla_btnGetReward" + _loc1_]);
            _loc1_++;
         }
         m_vecReward1 = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_vecReward1.push(new F_absGrid(10 + _loc1_,m_content["fla_mcReward1" + _loc1_]));
            _loc1_++;
         }
         _loc1_ = 2;
         while(_loc1_ <= 4)
         {
            this["m_vecReward" + _loc1_] = new Vector.<F_absGrid>();
            _loc2_ = 1;
            while(_loc2_ <= 4)
            {
               this["m_vecReward" + _loc1_].push(new F_absGrid(_loc1_ * 10 + _loc2_,m_content["fla_mcReward" + _loc1_ + _loc2_]));
               _loc2_++;
            }
            _loc1_++;
         }
         RegisterEvent();
      }
      
      public function RegisterEvent() : void
      {
         for each(var _loc1_:SimpleButton in m_vecGetReward)
         {
            _loc1_.addEventListener("click",OnBtnGetRewardClicked);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "MieMieYearSub_5";
         m_className = "MieMieYearSub_5_Mc";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         Update();
      }
      
      public function Update() : void
      {
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:Vector.<F_absGrid> = undefined;
         var _loc3_:SportGameNationRewardConfigDataItem = null;
         var _loc5_:Vector.<PropBaseData> = undefined;
         var _loc7_:int = 0;
         var _loc6_:Array = SportGameThirdControl.getInstance().dataNation.firstStepNationVec;
         var _loc1_:int = int(GameData.me.country);
         for each(var _loc2_:SportSubNationData in _loc6_)
         {
            _loc8_ = _loc2_.rank;
            _loc4_ = _loc2_.nationId;
            m_vecNation[_loc8_ - 1].gotoAndStop(_loc4_);
            if(_loc4_ == _loc1_)
            {
               if(SportGameThirdControl.getInstance().dataNation.isNationRewarded == 0)
               {
                  m_vecGetReward[_loc8_ - 1].filters = [];
                  m_vecGetReward[_loc8_ - 1].mouseEnabled = true;
                  if(_loc8_ == 1)
                  {
                     m_vecReward1[GameData.me.sex].setSelectEffect();
                  }
               }
               else
               {
                  m_vecGetReward[_loc8_ - 1].filters = ColorTool.FILTER_GREY_COLOR;
                  m_vecGetReward[_loc8_ - 1].mouseEnabled = false;
               }
            }
            else
            {
               m_vecGetReward[_loc8_ - 1].visible = false;
            }
            _loc9_ = this["m_vecReward" + _loc8_];
            _loc3_ = SportGameNationRewardConfigData.getInstance().getRankReward(_loc8_);
            if(_loc8_ == 1)
            {
               _loc5_ = _loc3_.Female;
               _loc9_[0].addOrUpdateIcon(_loc5_[0]);
               _loc5_ = _loc3_.Male;
               _loc9_[1].addOrUpdateIcon(_loc5_[0]);
            }
            else
            {
               _loc7_ = 0;
               while(_loc7_ < _loc9_.length)
               {
                  _loc9_[_loc7_].addOrUpdateIcon(_loc3_.Female[_loc7_]);
                  _loc7_++;
               }
            }
         }
      }
      
      private function OnBtnGetRewardClicked(param1:MouseEvent) : void
      {
      }
   }
}

