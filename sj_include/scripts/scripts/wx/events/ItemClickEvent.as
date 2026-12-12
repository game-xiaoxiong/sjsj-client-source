package wx.events
{
   import flash.display.InteractiveObject;
   import flash.events.Event;
   
   public class ItemClickEvent extends Event
   {
      
      public static const ITEM_CLICK:String = "itemClick";
      
      public var index:int;
      
      public var item:Object;
      
      public var label:String;
      
      public var relatedObject:InteractiveObject;
      
      public function ItemClickEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:String = null, param5:int = -1, param6:InteractiveObject = null, param7:Object = null)
      {
         super(param1,param2,param3);
         this.label = param4;
         this.index = param5;
         this.relatedObject = param6;
         this.item = param7;
      }
      
      override public function clone() : Event
      {
         return new ItemClickEvent(type,bubbles,cancelable,this.label,this.index,this.relatedObject,this.item);
      }
      
      override public function toString() : String
      {
         return formatToString("ItemClickEvent","type","bubbles","cancelable","index","label","item","relatedObject");
      }
   }
}

