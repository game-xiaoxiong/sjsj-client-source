package func.kingdom.ghostInvasion.ui
{
   import flash.display.MovieClip;
   import func.tenguCity.data.AchievementConfigData;
   import func.tenguCity.data.AchievementConfigDataItem;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class AwardItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtRange:F_label;
      
      private var m_rewardVec:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      private var m_rangeData:AchievementConfigDataItem;
      
      public function AwardItemUI(param1:MovieClip, param2:int = -1)
      {
         super();
         m_content = param1;
         initName();
         if(param2 != -1)
         {
            m_index = param2;
            updateByRewardId(m_index);
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_txtRange = new F_label(m_content["fla_txtRange"]);
         m_txtRange.bold = true;
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            m_rewardVec.push(new F_absGrid(_loc1_,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function updateByRewardId(param1:int) : void
      {
         m_rangeData = AchievementConfigData.getInstance().getInvasionData_TitleId(m_index);
         setRangeText();
         setProp();
      }
      
      private function setProp() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            m_rewardVec[_loc1_].addOrUpdateIcon(m_rangeData.propVec[_loc1_]);
            _loc1_++;
         }
      }
      
      private function setRangeText() : void
      {
         m_txtRange.text = m_rangeData.startAchieve + "-" + m_rangeData.endAchieve;
         if(m_rangeData.startAchieve >= 3000)
         {
            m_txtRange.text = ">=" + m_rangeData.startAchieve;
         }
         m_txtRange.text = "荣誉： " + m_txtRange.text;
      }
   }
}

