package wx.component
{
   import flash.events.MouseEvent;
   
   public class GraphicButton extends SkinnableComponent
   {
      
      protected var isButtonOver:Boolean = false;
      
      protected var isButtonDown:Boolean = false;
      
      private var isMouseOver:Boolean = false;
      
      private var _selected:Boolean = false;
      
      private var _enabled:Boolean = true;
      
      public function GraphicButton()
      {
         super();
         mouseChildren = false;
         buttonMode = false;
         m_stateType = StatelessType.UP;
         addEventListener(MouseEvent.MOUSE_UP,this.mouseUpHandler);
         addEventListener(MouseEvent.MOUSE_OVER,this.mouseOverHandler);
         addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
         addEventListener(MouseEvent.MOUSE_OUT,this.mouseOutHandler);
         addEventListener(MouseEvent.CLICK,this.mouseClickHandler);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         this.changeStates();
         super.updateDisplayList(param1,param2);
      }
      
      protected function mouseOverHandler(param1:MouseEvent) : void
      {
         this.isMouseOver = true;
         this.isButtonOver = true;
         invalidateDisplayList();
      }
      
      private function mouseUpHandler(param1:MouseEvent) : void
      {
         this.isButtonDown = false;
         invalidateDisplayList();
      }
      
      private function stageMouseUpHandler(param1:MouseEvent) : void
      {
         if(Boolean(stage))
         {
            stage.removeEventListener(MouseEvent.MOUSE_UP,this.stageMouseUpHandler);
         }
         this.isButtonDown = false;
         if(this.isMouseOver)
         {
            this.isButtonOver = true;
         }
         else
         {
            this.isButtonOver = false;
         }
         invalidateDisplayList();
      }
      
      private function mouseDownHandler(param1:MouseEvent) : void
      {
         if(Boolean(stage))
         {
            stage.addEventListener(MouseEvent.MOUSE_UP,this.stageMouseUpHandler);
         }
         this.isButtonDown = true;
         invalidateDisplayList();
      }
      
      protected function mouseOutHandler(param1:MouseEvent) : void
      {
         this.isMouseOver = false;
         this.isButtonOver = false;
         this.isButtonDown = false;
         invalidateDisplayList();
      }
      
      private function changeStates() : void
      {
         if(this.enabled)
         {
            if(this.selected)
            {
               if(this.isButtonOver && !this.isButtonDown)
               {
                  m_stateType = StatelessType.SELECTED_OVER;
               }
               else if(this.isButtonOver && this.isButtonDown)
               {
                  m_stateType = StatelessType.SELECTED_DOWN;
               }
               else
               {
                  m_stateType = StatelessType.SELECTED_UP;
               }
            }
            else if(this.isButtonOver && !this.isButtonDown)
            {
               m_stateType = StatelessType.OVER;
            }
            else if(this.isButtonOver && this.isButtonDown)
            {
               m_stateType = StatelessType.DOWN;
            }
            else
            {
               m_stateType = StatelessType.UP;
            }
         }
         else if(this.selected)
         {
            m_stateType = StatelessType.SELECTED_DISABLED;
         }
         else
         {
            m_stateType = StatelessType.DISABLED;
         }
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         invalidateDisplayList();
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         if(this._enabled)
         {
            buttonMode = true;
            mouseEnabled = true;
         }
         else
         {
            buttonMode = false;
            mouseEnabled = false;
         }
         invalidateDisplayList();
      }
      
      private function mouseClickHandler(param1:MouseEvent) : void
      {
         if(!this.enabled)
         {
            param1.stopImmediatePropagation();
         }
      }
   }
}

