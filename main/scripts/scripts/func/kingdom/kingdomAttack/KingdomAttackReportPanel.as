package func.kingdom.kingdomAttack
{
   import flash.display.MovieClip;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonWindow;
   
   public class KingdomAttackReportPanel extends CommonWindow
   {
      
      private var m_pageControl:CommonPageControl;
      
      private var m_reportItemVec:Vector.<KingdomAttackReportItem>;
      
      private var m_wallData:WallBuildingData;
      
      public function KingdomAttackReportPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_pageControl = new CommonPageControl(m_mainView,this,0);
         m_reportItemVec = new Vector.<KingdomAttackReportItem>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_reportItemVec.push(new KingdomAttackReportItem(m_mainView["fla_mcReportItem" + _loc1_],this,_loc1_));
            m_pageControl.pushPageItem(m_reportItemVec[_loc1_ - 1]);
            _loc1_++;
         }
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomAttack";
         mainViewClass = "KingdomAttack_Mc_Report";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_pageControl.dataLength = m_wallData.reportArr.length;
         m_pageControl.abs_update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_pageControl.dataLength = m_wallData.reportArr.length;
         m_pageControl.abs_update();
      }
   }
}

