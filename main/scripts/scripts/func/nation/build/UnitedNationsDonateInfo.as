package func.nation.build
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class UnitedNationsDonateInfo
   {
      
      private var m_index:int;
      
      private var m_itemId:int;
      
      private var m_desc:String;
      
      private var m_itemNumber:int;
      
      private var m_addPop:int;
      
      private var m_delPop:int;
      
      private var m_addGlory:int;
      
      private var m_state:int;
      
      public function UnitedNationsDonateInfo(param1:Object)
      {
         super();
         m_index = param1.DonateId;
         m_itemId = param1.ItemId;
         m_itemNumber = param1.ItemNum;
         m_addPop = param1.AddPop;
         m_delPop = param1.DelPop;
         m_addGlory = param1.AddGlory;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(m_itemId);
         if(_loc2_)
         {
            m_desc = _loc2_.name + "X" + m_itemNumber;
         }
         else
         {
            m_desc = "物品不存在";
         }
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get desc() : String
      {
         return this.m_desc;
      }
      
      public function get addPop() : int
      {
         return this.m_addPop;
      }
      
      public function get itemId() : int
      {
         return this.m_itemId;
      }
      
      public function get itemNumber() : int
      {
         return this.m_itemNumber;
      }
      
      public function get delPop() : int
      {
         return this.m_delPop;
      }
      
      public function get addGlory() : int
      {
         return this.m_addGlory;
      }
      
      public function get state() : int
      {
         return m_state;
      }
      
      public function set state(param1:int) : void
      {
         m_state = param1;
      }
   }
}

