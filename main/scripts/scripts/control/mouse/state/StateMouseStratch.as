package control.mouse.state
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.ui.Mouse;
   import ui.base.UITools;
   
   public class StateMouseStratch extends AbsStateMouse
   {
      
      private var m_sign:DisplayObject;
      
      private var m_name:String;
      
      public function StateMouseStratch(param1:DisplayObjectContainer, param2:String)
      {
         m_name = param2;
         super(param1);
      }
      
      private function init() : void
      {
         this.m_sign = UITools.getBitmap(m_name);
         this.m_sign.x = -50;
         this.m_sign.y = -100;
      }
      
      override public function enter() : void
      {
         if(!m_sign)
         {
            init();
         }
         Mouse.hide();
         m_mouseContainer.addChild(this.m_sign);
      }
      
      override public function exit() : void
      {
         super.exit();
         Mouse.show();
      }
   }
}

