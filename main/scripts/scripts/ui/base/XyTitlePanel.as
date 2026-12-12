package ui.base
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import ui.skin.CloseButtonSkin;
   import wx.component.GraphicButton;
   import wx.component.Label;
   import wx.component.SkinnableContainer;
   
   public class XyTitlePanel extends SkinnableContainer
   {
      
      protected var titleLb:Label;
      
      protected var closeBtn:GraphicButton;
      
      protected var titleBar:Sprite;
      
      public var titleHeight:int = 26;
      
      private var _showCloseButton:Boolean = true;
      
      private var _title:String;
      
      private var titleChanged:Boolean = false;
      
      public function XyTitlePanel()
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
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.titleBar = new Sprite();
         addChild(this.titleBar);
         this.titleLb = new Label();
         this.titleLb.fontColor = 16777215;
         this.titleLb.fontSize = 14;
         this.titleBar.addChild(this.titleLb);
         this.closeBtn = new GraphicButton();
         this.closeBtn.skin = CloseButtonSkin;
         this.closeBtn.visible = false;
         this.closeBtn.buttonMode = true;
         this.closeBtn.addEventListener("click",this.windowClose);
         addChild(this.closeBtn);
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
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.titleLb.textAlign = "center";
         this.titleLb.setActualSize(param1,this.titleHeight);
         this.titleBar.graphics.beginFill(16711935,0);
         this.titleBar.graphics.drawRect(0,0,param1,this.titleHeight);
         this.titleBar.graphics.endFill();
         this.titleLb.move(0,0);
         if(m_skinInstance)
         {
            this.closeBtn.move(param1 - m_skinInstance.edgeMetrics.right - this.closeBtn.width,2);
         }
         else
         {
            this.closeBtn.move(param1 - this.closeBtn.width,2);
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
      
      protected function windowClose(param1:MouseEvent) : void
      {
      }
   }
}

