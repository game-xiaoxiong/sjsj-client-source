package funcFreshMan72.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.ConfigUtil;
   
   public class FreshManConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_missionConId:int;
      
      private var m_maleRewardVec:Vector.<PropBaseData>;
      
      private var m_femaleRewardVec:Vector.<PropBaseData>;
      
      private var m_rewardVec:int;
      
      public function FreshManConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["Id"];
         m_missionConId = param1["MissionConId"];
         m_maleRewardVec = ConfigUtil.readConfigRewardVec(param1["MaleReward"]);
         m_femaleRewardVec = ConfigUtil.readConfigRewardVec(param1["FemaleReward"]);
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         if(GameData.me.sex == 0)
         {
            return m_femaleRewardVec;
         }
         return m_maleRewardVec;
      }
      
      public function get femaleRewardVec() : Vector.<PropBaseData>
      {
         return m_femaleRewardVec;
      }
      
      public function set femaleRewardVec(param1:Vector.<PropBaseData>) : void
      {
         m_femaleRewardVec = param1;
      }
      
      public function get maleRewardVec() : Vector.<PropBaseData>
      {
         return m_maleRewardVec;
      }
      
      public function set maleRewardVec(param1:Vector.<PropBaseData>) : void
      {
         m_maleRewardVec = param1;
      }
      
      public function get missionConId() : int
      {
         return m_missionConId;
      }
      
      public function set missionConId(param1:int) : void
      {
         m_missionConId = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
   }
}

