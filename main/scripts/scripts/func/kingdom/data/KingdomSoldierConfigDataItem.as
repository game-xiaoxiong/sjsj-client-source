package func.kingdom.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class KingdomSoldierConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_resFood:int;
      
      private var m_resStone:int;
      
      private var m_resCopper:int;
      
      private var m_name:String;
      
      private var m_prop:PropBaseData;
      
      public function KingdomSoldierConfigDataItem(param1:*)
      {
         super();
         m_id = int(param1["Type"]);
         m_resFood = int(param1["ReqMeat"]);
         m_resStone = int(param1["ReqStone"]);
         m_resCopper = int(param1["ReqSilver"]);
         m_name = param1["Name"];
         m_prop = GameData.g_propList.getProp(int(param1["ItemId"]));
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function get name() : String
      {
         return m_name;
      }
      
      public function get resCopper() : int
      {
         return m_resCopper;
      }
      
      public function get resStone() : int
      {
         return m_resStone;
      }
      
      public function get resFood() : int
      {
         return m_resFood;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

