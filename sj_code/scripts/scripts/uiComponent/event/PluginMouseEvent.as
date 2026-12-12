package uiComponent.event
{
   import flash.display.InteractiveObject;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   
   public class PluginMouseEvent extends MouseEvent
   {
      
      public function PluginMouseEvent(param1:String, param2:Boolean = true, param3:Boolean = false, param4:Number = undefined, param5:Number = undefined, param6:InteractiveObject = null, param7:Boolean = false, param8:Boolean = false, param9:Boolean = false, param10:Boolean = false, param11:int = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function stopPropagation() : void
      {
         super.stopPropagation();
         if(Boolean(target) && target is F_displayPlugin)
         {
            (target as F_displayPlugin).stopPropagation();
         }
      }
      
      override public function stopImmediatePropagation() : void
      {
         super.stopImmediatePropagation();
         if(Boolean(target) && target is F_displayPlugin)
         {
            (target as F_displayPlugin).stopImmediatePropagation();
         }
      }
   }
}

