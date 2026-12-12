package newFunc.auction
{
   import flash.utils.ByteArray;
   
   public class AuctionData
   {
      
      public var id:String;
      
      public var goodsId:int;
      
      public var pricePlayerId:int;
      
      public var status:int;
      
      public var startTime:int;
      
      public var endTime:int;
      
      public var price:int;
      
      public var buyPrice:int;
      
      public function AuctionData()
      {
         super();
      }
      
      public function initData(param1:ByteArray) : void
      {
         this.id = param1.readUTF();
         this.goodsId = param1.readInt();
         this.pricePlayerId = param1.readInt();
         this.status = param1.readInt();
         this.startTime = param1.readInt();
         this.endTime = param1.readInt();
         this.price = param1.readInt();
         this.buyPrice = param1.readInt();
      }
   }
}

