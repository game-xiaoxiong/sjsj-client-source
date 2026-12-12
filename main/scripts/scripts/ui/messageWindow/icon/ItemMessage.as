package ui.messageWindow.icon
{
   import cfg.GlobalResource;
   import control.ui.ChatMessageControl;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.base.UIFactory;
   import ui.skin.CloseButtonSkin;
   import wx.component.GraphicButton;
   
   public final class ItemMessage extends Sprite
   {
      
      private var m_name:String;
      
      private var t_txt:TextField;
      
      private var t_faceBg:Bitmap;
      
      public function ItemMessage(param1:String)
      {
         super();
         this.m_name = param1;
         this.initUI();
         this.initFcae();
         buttonMode = true;
         addEventListener("click",this.open_window);
      }
      
      private function initUI() : void
      {
         var _loc2_:DisplayObject = null;
         _loc2_ = GlobalResource.getDisplayObject(GlobalResource.INT_COMMAN_GRID);
         _loc2_.width = 137;
         _loc2_.height = 29;
         addChild(_loc2_);
         this.t_faceBg = UIFactory.getBitmap("empty");
         this.t_faceBg.x = _loc2_.x + 2;
         this.t_faceBg.y = _loc2_.y + 2;
         addChild(this.t_faceBg);
         this.t_txt = new TextField();
         this.t_txt.x = this.t_faceBg.x + this.t_faceBg.width + 3;
         this.t_txt.y = this.t_faceBg.y + 2;
         this.t_txt.textColor = 16777215;
         this.t_txt.autoSize = "left";
         this.t_txt.width = _loc2_.width;
         this.t_txt.mouseEnabled = false;
         addChild(this.t_txt);
         var _loc1_:GraphicButton = new GraphicButton();
         _loc1_.skin = CloseButtonSkin;
         _loc1_.move(_loc2_.width - _loc1_.width - 2,int((_loc2_.height - _loc1_.height) / 2));
         _loc1_.addEventListener("click",this.close_item);
         addChild(_loc1_);
      }
      
      private function initFcae() : void
      {
         var _loc1_:String = null;
         var _loc2_:Bitmap = null;
         _loc1_ = this.m_name;
         _loc2_ = UIFactory.getBitmap("empty");
         if(_loc2_)
         {
            _loc2_.x = this.t_faceBg.x;
            _loc2_.y = this.t_faceBg.y;
            addChild(_loc2_);
         }
         if(_loc1_.length > 5)
         {
            _loc1_ = _loc1_.substr(0,5) + "...";
         }
         this.t_txt.text = _loc1_;
      }
      
      private function open_window(param1:MouseEvent) : void
      {
         ChatMessageControl.getInstance().openWindow(this.m_name);
      }
      
      private function close_item(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         ChatMessageControl.getInstance().closeWin(this.m_name);
         if(this.parent)
         {
            this.parent.removeChild(this);
         }
      }
   }
}

