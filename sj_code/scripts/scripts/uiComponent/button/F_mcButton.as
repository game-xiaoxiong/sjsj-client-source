package uiComponent.button
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class F_mcButton extends F_displayPlugin
   {
      
      protected var m_button:MovieClip;
      
      protected var m_upState:int;
      
      protected var m_overState:int;
      
      protected var m_downState:int;
      
      protected var m_selectState:int;
      
      protected var m_stateType:int;
      
      protected var m_isButtonOver:Boolean = false;
      
      protected var m_isButtonDown:Boolean = false;
      
      protected var m_isSeleted:Boolean = false;
      
      protected var m_enabled:Boolean = true;
      
      private var m_effShowState:int;
      
      private var m_btnEff:MovieClip;
      
      private var m_text:F_label;
      
      private var m_filter:Array;
      
      public function F_mcButton(param1:MovieClip, param2:Array = null)
      {
         super(param1);
         this.m_button = param1;
         this.m_filter = param2;
         this.m_button.buttonMode = true;
         this.m_button.gotoAndStop(1);
         this.initState();
         this.initListener();
      }
      
      public function set buttonMode(param1:Boolean) : void
      {
         this.m_button.buttonMode = param1;
      }
      
      public function get buttonMode() : Boolean
      {
         return this.m_button.buttonMode;
      }
      
      public function set seleted(param1:Boolean) : void
      {
         this.m_isSeleted = param1;
         this.updateButton();
      }
      
      private function initState() : void
      {
         this.m_upState = 1;
         switch(this.m_button.totalFrames)
         {
            case 1:
               this.m_overState = 1;
               this.m_downState = 1;
               this.m_selectState = 1;
               break;
            case 2:
               this.m_overState = 2;
               this.m_downState = 1;
               this.m_selectState = 2;
               break;
            case 3:
               this.m_overState = 2;
               this.m_downState = 3;
               this.m_selectState = 3;
               break;
            case 4:
               this.m_overState = 2;
               this.m_downState = 3;
               this.m_selectState = 4;
         }
         this.m_btnEff = this.m_button["fla_mcBtnEff"];
         if(Boolean(this.m_btnEff))
         {
            this.m_btnEff.mouseEnabled = false;
            this.m_btnEff.mouseChildren = false;
         }
         if(Boolean(this.m_button["fla_mcBtnLab"]))
         {
            this.m_text = new F_label(this.m_button["fla_mcBtnLab"]);
         }
      }
      
      public function get effShowState() : int
      {
         return this.m_effShowState;
      }
      
      public function set label(param1:String) : void
      {
         if(!this.m_text)
         {
            return;
         }
         this.m_text.text = param1;
      }
      
      public function set effShowState(param1:int) : void
      {
         this.m_effShowState = param1;
         this.resetEffVisible();
      }
      
      protected function initListener() : void
      {
         this.m_button.addEventListener(MouseEvent.MOUSE_OVER,this.mouseOverHandler);
         this.m_button.addEventListener(MouseEvent.MOUSE_OUT,this.mouseOutHandler);
         this.m_button.addEventListener(MouseEvent.MOUSE_UP,this.mouseUpHandler);
         this.m_button.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
         this.m_button.addEventListener(MouseEvent.CLICK,this.mouseClickHandler);
      }
      
      private function updateButton() : void
      {
         if(this.m_enabled)
         {
            this.m_button.filters = [];
            if(this.m_isSeleted)
            {
               this.m_stateType = this.m_selectState;
            }
            else if(this.m_isButtonOver && !this.m_isButtonDown)
            {
               this.m_stateType = this.m_overState;
               this.m_button.filters = this.m_filter;
            }
            else if(this.m_isButtonOver && this.m_isButtonDown)
            {
               this.m_stateType = this.m_downState;
            }
            else
            {
               this.m_stateType = this.m_upState;
            }
         }
         else
         {
            if(this.m_isSeleted)
            {
               this.m_stateType = this.m_upState;
            }
            else
            {
               this.m_stateType = this.m_selectState;
            }
            this.m_button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         this.m_button.gotoAndStop(this.m_stateType);
         this.resetEffVisible();
      }
      
      private function resetEffVisible() : void
      {
         if(!this.m_btnEff)
         {
            return;
         }
         if(this.m_effShowState == 0 || this.m_effShowState == this.m_stateType)
         {
            if(this.m_btnEff.visible == true)
            {
               return;
            }
            this.m_btnEff.play();
            this.m_btnEff.visible = true;
         }
         else
         {
            this.m_btnEff.stop();
            this.m_btnEff.visible = false;
         }
      }
      
      private function mouseUpHandler(param1:MouseEvent) : void
      {
         this.m_isButtonDown = false;
         this.updateButton();
      }
      
      protected function mouseOverHandler(param1:MouseEvent) : void
      {
         this.m_isButtonOver = true;
         this.updateButton();
      }
      
      private function mouseDownHandler(param1:MouseEvent) : void
      {
         if(Boolean(m_stage))
         {
            m_stage.addEventListener(MouseEvent.MOUSE_UP,this.stageMouseUpHandler);
         }
         this.m_isButtonDown = true;
         this.updateButton();
      }
      
      protected function mouseOutHandler(param1:MouseEvent) : void
      {
         this.m_isButtonOver = false;
         this.m_isButtonDown = false;
         this.updateButton();
      }
      
      private function stageMouseUpHandler(param1:MouseEvent) : void
      {
         if(Boolean(m_stage))
         {
            m_stage.removeEventListener(MouseEvent.MOUSE_UP,this.stageMouseUpHandler);
         }
         this.m_isButtonOver = false;
         this.updateButton();
      }
      
      private function mouseClickHandler(param1:MouseEvent) : void
      {
         if(!this.m_enabled)
         {
            param1.stopImmediatePropagation();
         }
      }
   }
}

