package func.hell.hellMission
{
   import control.load.ResetBitmap;
   import data.PackRewardConfigDataItem;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMap.data.HellMapLevelConfigData;
   import func.hell.hellMap.data.HellMapLevelConfigDataItem;
   import ui.commonComponent.CommonWindow;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class HellMissionHall extends CommonWindow
   {
      
      private const GRID_COUNT:int = 3;
      
      private var m_mcCamp:MovieClip;
      
      private var m_txtTalk:F_label;
      
      private var m_reputationBar:F_progressBar;
      
      private var m_btnShowAll:F_button;
      
      private var m_btnGet:F_button;
      
      private var m_gridList:Array;
      
      private var m_mcFinish:MovieClip;
      
      private var m_txtLevel:F_label;
      
      private var m_soulBitmap:ResetBitmap;
      
      private var m_curSoul:int;
      
      public function HellMissionHall(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcCamp = m_mainView["fla_mcCamp"] as MovieClip;
         m_mcCamp.stop();
         m_txtTalk = new F_label(m_mainView["fla_txtDescribe"] as TextField);
         m_reputationBar = new F_progressBar(m_mainView["fla_mcExpBar"] as MovieClip);
         m_btnShowAll = new F_button(m_mainView["fla_btnShowAll"] as SimpleButton);
         m_btnGet = new F_button(m_mainView["fla_btnGet"] as SimpleButton);
         m_gridList = [];
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gridList.push(new F_absGrid(_loc1_,m_mainView["fla_mcReward" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_mcFinish = m_mainView["fla_mcFinish"];
         m_mcFinish.visible = false;
         m_btnGet.addEventListener("click",onGet);
         m_btnShowAll.addEventListener("click",onShowAll);
         m_txtLevel = new F_label(m_mainView["fla_txtPrice"]);
         m_txtLevel.text = "";
         m_soulBitmap = new ResetBitmap();
         this.m_mainView.addChildAt(m_soulBitmap,0);
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         HellMapControl.getInstance().tryGetDailyReward();
      }
      
      private function onShowAll(param1:MouseEvent) : void
      {
         HellMapControl.getInstance().onOpenFeatsReward();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellMissionRes";
         mainViewClass = "SJ_HellMission_Hall";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateWhenMainDataChange();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc7_:PackRewardConfigDataItem = null;
         var _loc6_:int = 0;
         var _loc9_:F_absGrid = null;
         var _loc3_:String = null;
         super.updateWhenMainDataChange();
         var _loc2_:HellMapData = HellMapControl.getInstance().funcData;
         if(_loc2_.isReady == false)
         {
            return;
         }
         var _loc4_:int = HellMapControl.getInstance().funcData.camp;
         var _loc10_:int = HellMapControl.getInstance().funcData.getReputationReward;
         var _loc5_:int = HellMapControl.getInstance().funcData.reputation;
         if(_loc5_ == 1)
         {
            m_btnGet.visible = false;
         }
         else
         {
            m_btnGet.visible = true;
         }
         if(_loc10_ == 1)
         {
            m_mcFinish.visible = true;
         }
         else
         {
            m_mcFinish.visible = false;
         }
         m_mcCamp.gotoAndStop(_loc4_);
         if(_loc4_ == 1)
         {
            m_txtTalk.text = "夜空中最明亮的星，请指引我前行。";
         }
         else
         {
            m_txtTalk.text = "守卫我最珍惜的。";
         }
         var _loc8_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItemByReputation(_loc5_);
         m_reputationBar.maxValue = _loc8_.reputationEnd;
         m_reputationBar.nowValue = _loc5_;
         m_txtLevel.text = _loc8_.titleName;
         if(_loc8_.packItemVec[_loc4_ - 1])
         {
            _loc7_ = _loc8_.packItemVec[_loc4_ - 1];
            _loc6_ = 0;
            while(_loc6_ < 3)
            {
               _loc9_ = m_gridList[_loc6_];
               if(_loc6_ < _loc7_.rawList.length)
               {
                  _loc9_.addOrUpdateIcon(_loc7_.rawList[_loc6_]);
                  _loc9_.visible = true;
               }
               else
               {
                  _loc9_.visible = false;
                  _loc9_.addOrUpdateIcon(null);
               }
               _loc6_++;
            }
         }
         var _loc1_:int = int(HellMapControl.SoulIdArr[_loc2_.camp - 1][0]);
         if(_loc1_ != m_curSoul)
         {
            m_curSoul = _loc1_;
            switch(_loc2_.camp - 1)
            {
               case 0:
                  _loc3_ = "SJ_HellMission_Avatar_Camp2";
                  m_soulBitmap.x = -31;
                  m_soulBitmap.y = 11;
                  break;
               case 1:
                  _loc3_ = "SJ_HellMission_Avatar_Camp1";
                  m_soulBitmap.x = 37;
                  m_soulBitmap.y = 30;
            }
            m_soulBitmap.getBitmapDataByStr(_loc3_);
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

