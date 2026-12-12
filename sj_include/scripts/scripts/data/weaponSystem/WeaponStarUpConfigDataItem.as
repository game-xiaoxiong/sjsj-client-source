package data.weaponSystem
{
   import data.propData.PropBaseData;
   import data.soulAttrCalculater.OperateUnit;
   import utils.ConfigUtil;
   import utils.StringUtil;
   
   public class WeaponStarUpConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_soulId:int;
      
      private var m_level:int;
      
      private var m_upRuleVec:Vector.<PropBaseData>;
      
      private var m_attrOperateVec:Vector.<OperateUnit>;
      
      private var m_opString:Array;
      
      public function WeaponStarUpConfigDataItem(param1:*)
      {
         super();
         this.m_id = int(param1["ID"]);
         this.m_soulId = int(param1["SoulID"]);
         this.m_level = int(param1["Level"]);
         this.m_upRuleVec = ConfigUtil.readConfigRewardVec(param1["UpRule"]);
         this.m_attrOperateVec = ConfigUtil.analyseAttrOperate(param1["UpParam1"]);
         this.m_opString = StringUtil.extractStringToArray(param1["UpParam1"],";");
      }
      
      public function get opString() : Array
      {
         return this.m_opString;
      }
      
      public function get attrOperateVec() : Vector.<OperateUnit>
      {
         return this.m_attrOperateVec;
      }
      
      public function get upRuleVec() : Vector.<PropBaseData>
      {
         return this.m_upRuleVec;
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
      
      public function get soulId() : int
      {
         return this.m_soulId;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
   }
}

