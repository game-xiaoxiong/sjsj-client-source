package func.awakeWeaponSystem.configData
{
   import data.propData.PropBaseData;
   import utils.ConfigUtil;
   
   public class WeaponSynthConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_synthVec:Vector.<PropBaseData>;
      
      private var m_resultVec:Vector.<PropBaseData>;
      
      private var m_silverCost:int;
      
      private var m_productProp:PropBaseData;
      
      public function WeaponSynthConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["ID"]);
         m_synthVec = ConfigUtil.readConfigRewardVec(param1["MaterialCost"]);
         m_resultVec = ConfigUtil.readConfigRewardVec(param1["Ball"]);
         m_productProp = m_resultVec[0];
         m_silverCost = int(param1["SilverCost"]);
      }
      
      public function get productProp() : PropBaseData
      {
         return m_productProp;
      }
      
      public function get silverCost() : int
      {
         return m_silverCost;
      }
      
      public function get resultVec() : Vector.<PropBaseData>
      {
         return m_resultVec;
      }
      
      public function get synthVec() : Vector.<PropBaseData>
      {
         return m_synthVec;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

