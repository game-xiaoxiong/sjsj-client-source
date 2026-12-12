package uiComponent.movieClip
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.tip.F_itemTip;
   import utils.SWFUtils;
   
   public class F_itemType
   {
      
      private var m_icon:ResetBitmap;
      
      private var m_width:Number;
      
      private var m_itemTip:F_itemTip;
      
      private var m_resize:Boolean;
      
      public function F_itemType(param1:MovieClip, param2:Boolean = true, param3:Boolean = false)
      {
         super();
         this.m_icon = new ResetBitmap();
         this.m_resize = param3;
         this.m_width = param1.width;
         if(param2)
         {
            SWFUtils.replaceDisplayObject(param1,this.m_icon);
         }
         else
         {
            param1.stop();
            while(param1.numChildren > 0)
            {
               param1.removeChildAt(0);
            }
            param1.addChild(this.m_icon);
            this.m_itemTip = new F_itemTip(param1);
         }
      }
      
      public function setType(param1:int) : void
      {
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1);
         if(Boolean(_loc2_))
         {
            this.m_icon.addEventListener("IconComplete",this.resizeIcon);
            this.m_icon.getBitmapDataByStr(_loc2_.icon,1);
            if(Boolean(this.m_itemTip))
            {
               this.m_itemTip.tipContent = _loc2_.name;
            }
         }
         else
         {
            this.m_icon.getBitmapDataByStr(constCFG.PROXY_ICON);
         }
      }
      
      protected function resizeIcon(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         if(this.m_resize)
         {
            this.m_icon.smoothing = true;
            _loc2_ = this.m_width / this.m_icon.iconWidth;
            this.m_icon.scaleX = _loc2_;
            this.m_icon.scaleY = _loc2_;
         }
      }
      
      public function setIcon(param1:String) : void
      {
         this.m_icon.getBitmapDataByStr(param1);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         if(Boolean(this.m_icon))
         {
            this.m_icon.visible = param1;
         }
      }
   }
}

