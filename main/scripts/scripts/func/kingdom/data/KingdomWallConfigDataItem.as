package func.kingdom.data
{
   import utils.StringUtil;
   
   public class KingdomWallConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_level:int;
      
      private var m_fixedSoldierNum:Array;
      
      private var m_fightSoldierNum:int;
      
      private var m_durationPer10:int;
      
      public function KingdomWallConfigDataItem(param1:*)
      {
         super();
         m_id = int(param1["ID"]);
         int(param1["Level"]); //unpopped
         m_fixedSoldierNum = StringUtil.extractStringToIntArray(param1["SoldiersLimit"]);
         m_fightSoldierNum = int(param1["FightSoldierCnt"]);
         m_durationPer10 = int(param1["Stone2Durability"]);
      }
      
      public function get durationPer10() : int
      {
         return m_durationPer10;
      }
      
      public function get fightSoldierNum() : int
      {
         return m_fightSoldierNum;
      }
      
      public function get fixedSoldierNum() : Array
      {
         return m_fixedSoldierNum;
      }
      
      public function get level() : int
      {
         return m_level;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

