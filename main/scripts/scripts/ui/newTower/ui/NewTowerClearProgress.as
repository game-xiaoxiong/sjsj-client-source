package ui.newTower.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerConfigData;
   import ui.newTower.data.NewTowerData;
   import ui.newTower.protocal.NewTowerSend;
   import utils.DisplayObjectUtils;
   
   public class NewTowerClearProgress extends CommonWindow
   {
      
      private var m_selectArr:Array;
      
      public function NewTowerClearProgress(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get selectArr() : Array
      {
         return m_selectArr;
      }
      
      public function set selectArr(param1:Array) : void
      {
         m_selectArr = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.addEventListener("enterFrame",onEnterFrame);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            this.hide();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTower";
         mainViewClass = "NewTower_ClearProgress_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Vector.<PropBaseData> = undefined;
         var _loc2_:int = 0;
         var _loc6_:PropBaseData = null;
         super.updateWhenHide();
         var _loc1_:NewTowerData = NewTowerControl.getInstance().funcData;
         DisplayObjectUtils.stopMovieClip(m_mainView);
         NewTowerSend.requestClearGp(m_selectArr);
         _loc3_ = 0;
         while(_loc3_ < m_selectArr.length)
         {
            _loc4_ = m_selectArr[_loc3_] * 10;
            _loc5_ = NewTowerConfigData.getInstance().getLayerDataItem(_loc4_).bigRewardVec;
            _loc2_ = _loc1_.isGetSoul == 0 ? 1 : 0;
            _loc6_ = GameData.g_propList.getProp(_loc5_[_loc2_].itemId);
            _loc6_.curHeapNum = _loc5_[_loc2_].curHeapNum;
            RewardBubbleControl.getInstance().addBubble(_loc6_.itemId,_loc6_.curHeapNum,new Point(556,342));
            _loc3_++;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         DisplayObjectUtils.playMovieClip(m_mainView);
      }
   }
}

