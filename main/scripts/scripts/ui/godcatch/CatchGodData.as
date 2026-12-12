package ui.godcatch
{
   import data.soul.SoulSlotData;
   
   public class CatchGodData extends SoulSlotData
   {
      
      public var SenceID:int;
      
      public var OutOfPrint:int;
      
      public var Gold:int;
      
      public var Time:int;
      
      public var GodName:String;
      
      public var SenceName:String;
      
      public var GodSpeed:Array;
      
      public var TotalMax:Array;
      
      public var Progress:Array;
      
      public var isFree:Boolean;
      
      public var Patch:Array;
      
      public var GodShowTime:Array;
      
      public var ItemConsume:int;
      
      public var Silver:int;
      
      public var IsOpen:int;
      
      public var GodList:Array = [];
      
      public function CatchGodData()
      {
         super();
      }
   }
}

