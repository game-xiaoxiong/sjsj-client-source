package func.waterGuide.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class WaterGuideConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_consumeNum:int;
      
      private var m_guideId:int;
      
      private var m_isFirst:Boolean;
      
      private var m_prop:PropBaseData;
      
      private var m_consumeType:int;
      
      private var m_soulId:int;
      
      public function WaterGuideConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["ExchId"]);
         m_consumeNum = int(param1["Bead2Del"]);
         m_guideId = int(param1["WaterSoul"]);
         m_isFirst = int(param1["IsFirst"]) == 1;
         m_prop = GameData.g_propList.getProp(m_guideId);
         m_consumeType = int(param1["ConsumeType"]);
         m_soulId = int(param1["SoulId"]);
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function get consumeType() : int
      {
         return m_consumeType;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function get isFirst() : Boolean
      {
         return m_isFirst;
      }
      
      public function get guideId() : int
      {
         return m_guideId;
      }
      
      public function get consumeNum() : int
      {
         return m_consumeNum;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

