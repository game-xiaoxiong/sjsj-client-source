package ui.chat.input
{
   import cfg.Global;
   import cfg.GlobalResource;
   import event.ChatEvent;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import wx.core.UIComponent;
   
   public final class ChatFaceChoose extends UIComponent
   {
      
      private static var WIDTH_COUNT:uint = 4;
      
      private var m_bg:DisplayObject;
      
      private var m_bitmapData:BitmapData;
      
      public var m_faceList:Array;
      
      public function ChatFaceChoose()
      {
         super();
         init();
         layOut();
      }
      
      private function onClickHand(param1:MouseEvent) : void
      {
         dispatchEvent(new ChatEvent("chat_face",param1.currentTarget.name));
         hide();
      }
      
      private function init() : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:Object = null;
         this.layer = 8;
         var _loc4_:Sprite = null;
         var _loc1_:String = null;
         m_faceList = [];
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("emotion");
         var _loc7_:int = 1;
         for each(_loc6_ in _loc3_)
         {
            if(!(_loc6_ is String))
            {
               _loc1_ = _loc6_.cName;
               m_bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc1_);
               _loc9_ = int(_loc6_.witdh);
               _loc10_ = m_bitmapData.height;
               _loc4_ = new Sprite();
               _loc4_.graphics.clear();
               _loc4_.graphics.beginBitmapFill(m_bitmapData);
               _loc4_.graphics.drawRect(0,0,_loc9_,_loc10_);
               _loc4_.graphics.endFill();
               _loc4_.name = _loc7_.toString();
               _loc4_.buttonMode = true;
               _loc4_.addEventListener("mouseDown",onClickHand);
               _loc4_.addEventListener("mouseOver",onMouseOver);
               _loc4_.addEventListener("mouseOut",onMouseOut);
               m_faceList.push(_loc4_);
               _loc7_ += 1;
            }
         }
         var _loc5_:int = m_faceList[0].width * WIDTH_COUNT;
         var _loc2_:int = Math.ceil(m_faceList.length / WIDTH_COUNT) * m_faceList[0].height;
         m_bg = GlobalResource.getDisplayObject(GlobalResource.CHATFACE_BACKGROUND);
         m_bg.width = _loc5_ + 10;
         m_bg.height = _loc2_ + 10;
         addChild(m_bg);
         var _loc8_:int = 0;
         while(_loc8_ < m_faceList.length)
         {
            addChild(m_faceList[_loc8_]);
            _loc8_ += 1;
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         (param1.currentTarget as Sprite).filters = [];
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         (param1.currentTarget as Sprite).filters = [new GlowFilter(16776960)];
      }
      
      private function layOut() : void
      {
         m_bg.x = -5;
         m_bg.y = -5;
         var _loc2_:Number = Number(m_faceList[0].width);
         var _loc3_:Number = Number(m_faceList[0].height);
         var _loc1_:uint = 0;
         while(_loc1_ < m_faceList.length)
         {
            if(m_faceList[_loc1_])
            {
               m_faceList[_loc1_].x = _loc1_ % WIDTH_COUNT * _loc2_;
               m_faceList[_loc1_].y = int(_loc1_ / WIDTH_COUNT) * _loc3_;
            }
            _loc1_++;
         }
      }
      
      override public function destroy() : void
      {
      }
      
      override public function get height() : Number
      {
         return m_bg.height;
      }
      
      override public function get width() : Number
      {
         return m_bg.width;
      }
   }
}

