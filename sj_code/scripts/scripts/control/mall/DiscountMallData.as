package control.mall
{
   public class DiscountMallData
   {
      
      private static const PARAM_GPLIMIT:int = 4;
      
      private static const PARAM_BUYLIMIT:int = 1;
      
      private static const PARAM_ORIGIN_PRICE:int = 2;
      
      private static const PARAM_TIME_LIMIT:int = 3;
      
      private static const PARAM_GROUP:int = 5;
      
      private var m_mallData:MallData;
      
      private var m_GPLimit:int;
      
      private var m_buyLimit:int;
      
      private var m_originPrice:int;
      
      private var m_timeLimit:Number;
      
      private var m_group:int;
      
      public function DiscountMallData(param1:MallData)
      {
         super();
         this.m_mallData = param1;
         var _loc2_:Array = this.m_mallData.specialParam;
         if(_loc2_[0] != MallDataControl.SPECIAL_DISCOUNT)
         {
            throw new Error("该商品不是折扣商品");
         }
         this.m_GPLimit = _loc2_[PARAM_GPLIMIT];
         this.m_buyLimit = _loc2_[PARAM_BUYLIMIT];
         this.m_originPrice = _loc2_[PARAM_ORIGIN_PRICE];
         this.m_timeLimit = _loc2_[PARAM_TIME_LIMIT];
         this.m_group = _loc2_[PARAM_GROUP];
      }
      
      public function get group() : int
      {
         return this.m_group;
      }
      
      public function get timeLimit() : Number
      {
         return this.m_timeLimit;
      }
      
      public function get originPrice() : int
      {
         return this.m_originPrice;
      }
      
      public function get buyLimit() : int
      {
         if(this.m_buyLimit == -1)
         {
            this.m_buyLimit = int.MAX_VALUE;
         }
         return this.m_buyLimit;
      }
      
      public function get mallData() : MallData
      {
         return this.m_mallData;
      }
      
      public function get GPLimit() : int
      {
         return this.m_GPLimit;
      }
   }
}

