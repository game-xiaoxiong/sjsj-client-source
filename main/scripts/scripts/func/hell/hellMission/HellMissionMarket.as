package func.hell.hellMission
{
   import animation.ITween;
   import control.TweenControl;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMission.page.market.HellMissionMarketItemList;
   import ui.commonComponent.CommonWindow;
   
   public class HellMissionMarket extends CommonWindow implements ITween
   {
      
      private var m_soulBitmap:ResetBitmap;
      
      private var m_nationsReputation:HellMissionMarketItemList;
      
      private var m_curSoul:int;
      
      public function HellMissionMarket(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_nationsReputation = new HellMissionMarketItemList(m_mainView);
         m_soulBitmap = new ResetBitmap();
         m_mainView.addChildAt(m_soulBitmap,0);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellMissionRes";
         mainViewClass = "SJ_HellMission_Market";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateWhenMainDataChange();
      }
      
      public function updateIcon(param1:int) : void
      {
         if(m_nationsReputation)
         {
            m_nationsReputation.updateIcon(param1);
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc1_:HellMapData = HellMapControl.getInstance().funcData;
         if(_loc1_.isReady == false)
         {
            return;
         }
         if(m_nationsReputation)
         {
            m_nationsReputation.refresh();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
         TweenControl.getInstance().addTween(this);
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
         TweenControl.getInstance().removeTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         updateIcon(param1);
      }
   }
}

