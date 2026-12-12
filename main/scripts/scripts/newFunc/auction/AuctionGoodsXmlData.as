package newFunc.auction
{
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class AuctionGoodsXmlData
   {
      
      private var m_id:int;
      
      private var m_name:String;
      
      private var m_itemList:Array;
      
      private var m_initPrice:int;
      
      private var m_addPrice:int;
      
      private var m_maxAddCount:int;
      
      private var m_oncePrice:int;
      
      private var m_sortType:int;
      
      public function AuctionGoodsXmlData()
      {
         super();
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get name() : String
      {
         return m_name;
      }
      
      public function get itemList() : Array
      {
         return m_itemList;
      }
      
      public function get initPrice() : int
      {
         return m_initPrice;
      }
      
      public function get addPrice() : int
      {
         return m_addPrice;
      }
      
      public function get maxAddCount() : int
      {
         return m_maxAddCount;
      }
      
      public function get oncePrice() : int
      {
         return m_oncePrice;
      }
      
      public function get sortType() : int
      {
         return m_sortType;
      }
      
      public function get itemId() : int
      {
         return int(this.m_itemList[0][0]);
      }
      
      public function get itemCount() : int
      {
         return int(this.m_itemList[0][1]);
      }
      
      public function get quality() : int
      {
         var _loc1_:PropBaseData = GameData.g_propList.getProp(this.itemId);
         if(_loc1_.ItemKind2 == 16)
         {
            switch(this.itemList[0][2])
            {
               case 0.96:
                  _loc1_.quality = 2;
                  break;
               case 0.98:
                  _loc1_.quality = 3;
                  break;
               case 1:
                  _loc1_.quality = 4;
                  break;
               default:
                  _loc1_.quality = 1;
            }
         }
         else
         {
            _loc1_.quality = this.itemList[0][2];
         }
         return _loc1_.quality;
      }
      
      public function parseXML(param1:Object) : void
      {
         m_id = int(param1["Id"]);
         m_initPrice = int(param1["InitPrice"]);
         m_addPrice = int(param1["Add"]);
         m_maxAddCount = int(param1["Max"]);
         m_oncePrice = int(param1["OncePrice"]);
         m_sortType = int(param1["Sort"]);
         m_name = param1["Name"];
         m_itemList = StringUtil.extractStringToNumberInArray(param1["ItemId"]);
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

