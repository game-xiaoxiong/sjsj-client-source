package control.catchCat
{
   import cfg.Global;
   import event.GameEvent;
   import flash.display.DisplayObjectContainer;
   import ui.prompt.PromptControl;
   
   public class CatchContainerControl
   {
      
      private static var m_containerArr:Array = [];
      
      public function CatchContainerControl()
      {
         super();
      }
      
      public static function pushContainer(param1:int, param2:DisplayObjectContainer) : void
      {
         if(m_containerArr[param1])
         {
            PromptControl.getInstance().debugText("重复注册躲猫猫容器，请检查是否有错");
         }
         else
         {
            m_containerArr[param1] = param2;
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADD_CATCH_CONTAINER",param1));
         }
      }
      
      public static function getContainer(param1:int) : DisplayObjectContainer
      {
         return m_containerArr[param1];
      }
   }
}

