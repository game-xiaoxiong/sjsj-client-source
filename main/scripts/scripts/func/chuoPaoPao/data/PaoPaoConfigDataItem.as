package func.chuoPaoPao.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class PaoPaoConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_prop:PropBaseData;
      
      private var m_itemId:int;
      
      private var m_bigState:int;
      
      private var m_upSpeed:int;
      
      private var m_maxNum:int;
      
      private var m_uiIndex:int;
      
      private var m_isSpecial:Boolean;
      
      public function PaoPaoConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["Id"]);
         var _loc2_:int = int(param1["ItemId"]);
         m_itemId = _loc2_;
         m_prop = GameData.g_propList.getProp(_loc2_);
         if(m_prop)
         {
            switch(int(m_prop.itemId) - 1)
            {
               case 0:
                  m_prop.curHeapNum = 500;
                  break;
               case 4:
                  m_prop.curHeapNum = 200;
            }
         }
         m_isSpecial = int(param1["isTool"]) == 1;
         m_bigState = int(param1["BigState"]);
         m_upSpeed = int(param1["UpSpeed"]);
         m_maxNum = int(param1["MaxCount"]);
      }
      
      public function get itemId() : int
      {
         return m_itemId;
      }
      
      public function get isSpecial() : Boolean
      {
         return m_isSpecial;
      }
      
      public function get uiIndex() : int
      {
         return m_uiIndex;
      }
      
      public function set uiIndex(param1:int) : void
      {
         m_uiIndex = param1;
      }
      
      public function get maxNum() : int
      {
         return m_maxNum;
      }
      
      public function get upSpeed() : int
      {
         return m_upSpeed;
      }
      
      public function get bigState() : int
      {
         return m_bigState;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

