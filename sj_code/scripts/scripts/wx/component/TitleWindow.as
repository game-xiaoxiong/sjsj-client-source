package wx.component
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.PopUpControl;
   import ui.skin.CloseButtonSkin;
   
   public class TitleWindow extends SkinnableContainer
   {
      
      protected var titleLb:Label;
      
      protected var closeBtn:GraphicButton;
      
      protected var titleBar:Sprite;
      
      public var titleHeight:int = 26;
      
      private var _showCloseButton:Boolean = true;
      
      private var _showTitleBar:Boolean = true;
      
      private var _title:String;
      
      private var titleChanged:Boolean = false;
      
      public function TitleWindow()
      {
         super();
      }
      
      public function get showCloseButton() : Boolean
      {
         return this._showCloseButton;
      }
      
      public function set showCloseButton(param1:Boolean) : void
      {
         this._showCloseButton = param1;
         invalidateProperties();
      }
      
      public function get showTitleBar() : Boolean
      {
         return this._showTitleBar;
      }
      
      public function set showTitleBar(param1:Boolean) : void
      {
         this._showTitleBar = param1;
         invalidateProperties();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.titleBar = new Sprite();
         addChild(this.titleBar);
         this.titleLb = new Label();
         this.titleLb.fontColor = 16711173;
         this.titleLb.fontSize = 14;
         this.titleBar.addEventListener(MouseEvent.MOUSE_UP,this.titleBar_mouseUpHandler);
         this.titleBar.addEventListener(MouseEvent.MOUSE_DOWN,this.titleBar_mouseDownHandler);
         this.titleBar.addChild(this.titleLb);
         this.closeBtn = new GraphicButton();
         this.closeBtn.skin = CloseButtonSkin;
         this.closeBtn.visible = false;
         this.closeBtn.buttonMode = true;
         this.closeBtn.addEventListener(MouseEvent.CLICK,this.closeBtn_clickHandler);
         addChild(this.closeBtn);
         addEventListener(MouseEvent.MOUSE_DOWN,this.windown_mouseDownHandler);
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.titleChanged)
         {
            this.titleChanged = false;
            this.titleLb.text = this._title;
            invalidateDisplayList();
         }
         this.closeBtn.visible = this._showCloseButton;
         this.titleBar.visible = this._showTitleBar;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.titleLb.textAlign = "center";
         this.titleLb.setActualSize(param1,this.titleHeight);
         this.titleBar.graphics.clear();
         this.titleBar.graphics.beginFill(16711935,0);
         this.titleBar.graphics.drawRect(0,0,param1,this.titleHeight);
         this.titleBar.graphics.endFill();
         this.titleLb.move(0,0);
         if(Boolean(m_skinInstance))
         {
            this.closeBtn.move(param1 - m_skinInstance.edgeMetrics.right - this.closeBtn.width - 2,6);
         }
         else
         {
            this.closeBtn.move(param1 - this.closeBtn.width - 2,6);
         }
      }
      
      public function get title() : String
      {
         return this._title;
      }
      
      public function set title(param1:String) : void
      {
         if(param1 == this._title)
         {
            return;
         }
         this._title = param1;
         this.titleChanged = true;
         invalidateProperties();
      }
      
      protected function titleBar_mouseDownHandler(param1:MouseEvent) : void
      {
         startDrag();
      }
      
      protected function windown_mouseDownHandler(param1:MouseEvent) : void
      {
         PopUpControl.switchWindowToTop(this);
      }
      
      protected function titleBar_mouseUpHandler(param1:MouseEvent) : void
      {
         stopDrag();
      }
      
      protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.windowClose();
      }
      
      public function windowClose() : void
      {
         dispatchEvent(new Event(Event.CLOSE));
      }
   }
}

