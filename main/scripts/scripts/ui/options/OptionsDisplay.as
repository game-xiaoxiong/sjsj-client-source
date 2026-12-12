package ui.options
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class OptionsDisplay extends Sprite
   {
      
      private var m_backGround:DisplayObject;
      
      private var m_selectEffect:DisplayObject;
      
      private var m_itemsList:Array;
      
      public function OptionsDisplay()
      {
         super();
         initBackground();
      }
      
      public function showList(param1:Array) : void
      {
         if(!param1)
         {
            return;
         }
         clearList();
         m_itemsList = param1;
         layoutList();
      }
      
      private function layoutList() : void
      {
         var _loc3_:TextField = null;
         if(!m_itemsList)
         {
            return;
         }
         var _loc1_:int = 0;
         var _loc2_:Number = 0;
         for each(_loc3_ in m_itemsList)
         {
            _loc3_.addEventListener("mouseOver",mouseOverHandler);
            _loc3_.addEventListener("mouseOut",mouseOutHandler);
            _loc3_.x = (m_backGround.width - _loc3_.width) / 2;
            _loc3_.y = 5 + _loc3_.height * _loc1_;
            addChild(_loc3_);
            _loc2_ = _loc3_.y + _loc3_.height + 5;
            _loc1_++;
         }
         m_backGround.height = _loc2_;
         addChildAt(m_backGround,0);
         m_selectEffect.width = m_backGround.width;
         m_selectEffect.visible = false;
      }
      
      public function clearList() : void
      {
         var _loc1_:TextField = null;
         if(!m_itemsList)
         {
            return;
         }
         for each(_loc1_ in m_itemsList)
         {
            _loc1_.removeEventListener("mouseOver",mouseOverHandler);
            _loc1_.removeEventListener("mouseOut",mouseOutHandler);
            removeChild(_loc1_);
         }
         m_itemsList = null;
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         m_selectEffect.visible = true;
         m_selectEffect.y = TextField(param1.currentTarget).y + 2;
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         m_selectEffect.visible = false;
      }
      
      private function initBackground() : void
      {
         m_backGround = GlobalResource.getDisplayObject(GlobalResource.TOOLTIP);
         m_backGround.width = 80;
         m_selectEffect = GlobalResource.getDisplayObject(GlobalResource.DropDownPanel_OVER);
         m_selectEffect.visible = false;
         addChild(m_selectEffect);
         tabEnabled = false;
         tabChildren = false;
      }
   }
}

