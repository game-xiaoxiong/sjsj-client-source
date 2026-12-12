package data
{
   public class LoadData
   {
      
      public var info:String;
      
      public var url:String;
      
      public var type:int;
      
      public var resourceType:int;
      
      public function LoadData(param1:String, param2:String, param3:int, param4:int)
      {
         super();
         info = param1;
         url = param2;
         type = param3;
         resourceType = param4;
      }
   }
}

