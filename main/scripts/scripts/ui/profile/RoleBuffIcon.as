package ui.profile
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import control.tip.ITipable;
   import control.tip.TipControl;
   import data.BuffData;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import utils.FormatUtils;
   
   public class RoleBuffIcon extends Sprite implements ITipable, IResetResource
   {
      
      public static const iconWidth:int = 16;
      
      public static const iconHeight:int = 16;
      
      private var m_buffData:BuffData;
      
      private var m_buffBitmap:Bitmap;
      
      private var m_tipText:String;
      
      private var m_currentTime:int;
      
      private var m_lastTime:int;
      
      public function RoleBuffIcon(param1:BuffData)
      {
         super();
         m_buffData = param1;
         init();
      }
      
      private function init() : void
      {
         mouseChildren = false;
         m_buffBitmap = new Bitmap(Global.g_ResourcesManager.getResForBitmap(m_buffData.icon,1,this));
         m_buffBitmap.width = 16;
         m_buffBitmap.height = 16;
         addChild(m_buffBitmap);
         m_tipText = m_buffData.name;
         addEventListener("mouseOver",onMouseOverHandler);
         addEventListener("mouseOut",onMouseOutHandler);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(!m_buffBitmap)
         {
            return;
         }
         m_buffBitmap.bitmapData = Global.g_ResourcesManager.getResForBitmap(m_buffData.icon,1,this);
         m_buffBitmap.width = 16;
         m_buffBitmap.height = 16;
      }
      
      private function onMouseOverHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().showTip(this);
      }
      
      private function onMouseOutHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      public function getBuffTime() : String
      {
         if(!m_buffData)
         {
            return "";
         }
         if(m_buffData.time == -1000)
         {
            return " 永久存在";
         }
         return " 剩余时间:" + FormatUtils.getTimeString(m_buffData.time);
      }
      
      public function destroy() : void
      {
         TipControl.getInstance().hideTip();
         removeEventListener("mouseOver",onMouseOverHandler);
         removeEventListener("mouseOut",onMouseOutHandler);
         m_buffData = null;
         m_buffBitmap = null;
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return new Point(10,5);
      }
      
      public function get tipContent() : String
      {
         return m_tipText + getBuffTime();
      }
      
      public function get tipImgs() : Array
      {
         return null;
      }
      
      public function get target() : DisplayObject
      {
         return this;
      }
      
      public function get direction() : int
      {
         return 0;
      }
      
      public function get delay() : int
      {
         return 300;
      }
      
      public function get isDynamic() : Boolean
      {
         return true;
      }
      
      public function refresh(param1:int) : void
      {
         m_currentTime += param1;
         if(m_currentTime - m_lastTime >= 1000)
         {
            m_lastTime = m_currentTime;
            TipControl.getInstance().updateTip(this);
         }
      }
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

