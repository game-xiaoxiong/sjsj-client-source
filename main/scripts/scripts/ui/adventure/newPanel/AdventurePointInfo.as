package ui.adventure.newPanel
{
   import data.Adventure.AdventureGroup;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class AdventurePointInfo
   {
      
      private var m_content:MovieClip;
      
      private var m_txtPointName:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_pointVec:Vector.<RecommendPointUI>;
      
      private var m_mcCurPoint:MovieClip;
      
      private var m_mcRecommendPoint:MovieClip;
      
      public function AdventurePointInfo(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcCurPoint = m_content["fla_mcCurPoint"];
         m_mcRecommendPoint = m_content["fla_mcRecommend"];
         m_txtPointName = new F_label(m_mcCurPoint["fla_txtPointName"]);
         m_txtProgress = new F_label(m_mcCurPoint["fla_txtPercent"]);
         m_txtPointName.bold = true;
         m_txtProgress.bold = true;
         m_grid = new F_absGrid(0,m_mcCurPoint["fla_grid"]);
         var _loc2_:Array = [106092,107041,103321];
         m_pointVec = new Vector.<RecommendPointUI>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_pointVec.push(new RecommendPointUI(m_mcRecommendPoint["fla_mcRecommend" + _loc1_]));
            m_pointVec[_loc1_ - 1].resetData(_loc2_[_loc1_ - 1]);
            _loc1_++;
         }
      }
      
      public function resetData(param1:AdventureGroup = null) : void
      {
         var _loc2_:PropBaseData = null;
         if(!param1)
         {
            m_mcRecommendPoint.visible = true;
            m_mcCurPoint.visible = false;
            return;
         }
         m_mcRecommendPoint.visible = false;
         m_mcCurPoint.visible = true;
         m_content.y = 425;
         if(param1.getPassReward() != null)
         {
            _loc2_ = param1.getPassReward()[0];
            m_grid.addOrUpdateIcon(_loc2_);
         }
         m_txtPointName.text = param1.groupName;
         if(param1.enabled)
         {
            m_txtProgress.text = param1.progress + "%";
         }
         else
         {
            m_txtProgress.text = "0%";
         }
      }
   }
}

