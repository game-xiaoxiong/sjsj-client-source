package uiComponent.checkBox
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class CheckBoxProxy extends EventDispatcher
   {
      
      public var userdata:Object;
      
      private var m_proto:MovieClip;
      
      private var m_id:int;
      
      private var m_enable:Boolean = true;
      
      public function CheckBoxProxy(param1:MovieClip, param2:int = 0)
      {
         super();
         this.m_id = param2;
         this.userdata = new Object();
         this.m_proto = param1;
         this.select = true;
         this.m_proto.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.m_proto.buttonMode = true;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function set select(param1:Boolean) : void
      {
         this.m_proto.select.visible = param1;
         this.m_proto.normal.visible = !param1;
      }
      
      public function set filter(param1:Array) : void
      {
         this.m_proto.filters = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_proto.visible = param1;
      }
      
      public function get select() : Boolean
      {
         return this.m_proto.select.visible;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(this.m_enable)
         {
            this.select = !this.select;
            dispatchEvent(param1);
         }
      }
      
      public function set enable(param1:Boolean) : void
      {
         this.m_enable = param1;
      }
   }
}

