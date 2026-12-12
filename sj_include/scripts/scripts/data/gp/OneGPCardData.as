package data.gp
{
   public class OneGPCardData
   {
      
      public var index:int;
      
      public var months:int;
      
      public var days:int;
      
      public var gold:int;
      
      public var power:int;
      
      public var desc1:String;
      
      public var icon:String;
      
      public function OneGPCardData()
      {
         super();
      }
      
      public function readXml(param1:XML) : void
      {
         this.index = int(param1.attribute("Index"));
         this.months = int(param1.attribute("Months"));
         this.days = int(param1.attribute("Days"));
         this.gold = int(param1.attribute("Gold"));
         this.power = int(param1.attribute("Power"));
         this.desc1 = String(param1.attribute("Desc1"));
         this.icon = String(param1.attribute("Icon"));
      }
   }
}

