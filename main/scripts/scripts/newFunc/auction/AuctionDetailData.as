package newFunc.auction
{
   import flash.utils.ByteArray;
   
   public class AuctionDetailData
   {
      
      public var id:String;
      
      public var goodsId:int;
      
      public var status:int;
      
      public var buyTime:int;
      
      public var myPrice:int;
      
      public var curPrice:int;
      
      public var buyPrice:int;
      
      public var type:int;
      
      public function AuctionDetailData()
      {
         super();
      }
      
      public function initData(param1:ByteArray) : void
      {
         this.id = param1.readUTF();
         this.goodsId = param1.readInt();
         this.myPrice = param1.readInt();
         this.status = param1.readInt();
         this.curPrice = param1.readInt();
         this.buyTime = param1.readInt();
      }
      
      public function initAuctionData(param1:ByteArray) : void
      {
         this.goodsId = param1.readInt();
         this.buyPrice = param1.readInt();
         this.status = param1.readInt();
         this.buyTime = param1.readInt();
         this.type = param1.readInt();
      }
   }
}

