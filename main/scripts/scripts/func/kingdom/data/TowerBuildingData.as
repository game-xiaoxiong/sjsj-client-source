package func.kingdom.data
{
   import flash.utils.Dictionary;
   
   public class TowerBuildingData extends AbsBuildingData
   {
      
      private var m_arrowNum:int;
      
      private var m_reportId:int;
      
      private var m_rewardedTime:int;
      
      private var m_defenseResult:int;
      
      private var m_durationReduction:int;
      
      private var m_arrowReduction:int;
      
      private var m_soulExpDic:Dictionary;
      
      public function TowerBuildingData()
      {
         super();
         this.m_buildingId = 7;
      }
      
      public function set defenseResult(param1:int) : void
      {
         m_defenseResult = param1;
      }
      
      public function get soulExpDic() : Dictionary
      {
         return m_soulExpDic;
      }
      
      public function get arrowReduction() : int
      {
         return m_arrowReduction;
      }
      
      public function get durationReduction() : int
      {
         return m_durationReduction;
      }
      
      public function get defenseResult() : int
      {
         return m_defenseResult;
      }
      
      public function get rewardedTime() : int
      {
         return m_rewardedTime;
      }
      
      public function get reportId() : int
      {
         return m_reportId;
      }
      
      public function get arrowNum() : int
      {
         return m_arrowNum;
      }
      
      public function get maxArrow() : int
      {
         return level * 100;
      }
      
      public function receiveTowerData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Dictionary, param7:int) : void
      {
         m_arrowNum = param1;
         m_reportId = param2;
         m_rewardedTime = param3;
         m_defenseResult = param4;
         m_durationReduction = param5;
         m_soulExpDic = param6;
         m_arrowReduction = param7;
      }
   }
}

