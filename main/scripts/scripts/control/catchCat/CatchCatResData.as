package control.catchCat
{
   import flash.display.DisplayObjectContainer;
   
   public class CatchCatResData
   {
      
      public var id:int;
      
      public var name:String;
      
      public var container:DisplayObjectContainer;
      
      public var index:int;
      
      public var isTop:Boolean;
      
      public var x:Number;
      
      public var y:Number;
      
      public function CatchCatResData(param1:int, param2:String, param3:DisplayObjectContainer, param4:Number, param5:Number, param6:int = -1)
      {
         super();
         id = param1;
         name = param2;
         container = param3;
         x = param4;
         y = param5;
         index = param6;
         isTop = param6 < 0;
      }
   }
}

