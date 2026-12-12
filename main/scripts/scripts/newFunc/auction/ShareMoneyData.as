package newFunc.auction
{
   import flash.utils.ByteArray;
   
   public class ShareMoneyData
   {
      
      public var id:int;
      
      public var adventureId:int;
      
      public var status:int;
      
      public var shareTime:int;
      
      public var shareMoney:int;
      
      public var minMoney:int;
      
      public var maxMoney:int;
      
      public var hasShared:Boolean;
      
      public function ShareMoneyData()
      {
         super();
      }
      
      public function initData(param1:ByteArray) : void
      {
         this.id = param1.readInt();
         this.adventureId = param1.readInt();
         this.status = param1.readInt();
         this.minMoney = param1.readInt();
         this.maxMoney = param1.readInt();
         this.shareMoney = param1.readInt();
         this.shareTime = param1.readInt();
         this.hasShared = param1.readInt() == 1;
      }
   }
}

