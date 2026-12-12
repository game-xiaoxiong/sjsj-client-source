package control.catchAnything
{
   import flash.display.DisplayObjectContainer;
   
   public class CatchItemResData
   {
      
      public var id:int;
      
      public var name:String;
      
      public var container:DisplayObjectContainer;
      
      public var index:int;
      
      public var isTop:Boolean;
      
      public var type:int;
      
      public var x:Number;
      
      public var y:Number;
      
      public function CatchItemResData(param1:int, param2:String, param3:int, param4:DisplayObjectContainer, param5:Number, param6:Number, param7:int = -1)
      {
         super();
         id = param1;
         name = param2;
         type = param3;
         container = param4;
         x = param5;
         y = param6;
         index = param7;
         isTop = param7 < 0;
      }
   }
}

