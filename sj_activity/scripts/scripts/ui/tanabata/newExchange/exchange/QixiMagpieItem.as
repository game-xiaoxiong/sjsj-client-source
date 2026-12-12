package ui.tanabata.newExchange.exchange
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import uiComponent.text.F_label;
   
   public class QixiMagpieItem
   {
      
      private var m_content:MovieClip;
      
      private var m_bitmapMagpie:ResetBitmap;
      
      private var m_txtCount:F_label;
      
      private var m_type:int;
      
      public function QixiMagpieItem(param1:MovieClip, param2:int = 0)
      {
         super();
         this.m_content = param1;
         this.m_type = param2;
         this.initName();
      }
      
      private function initName() : void
      {
         this.m_bitmapMagpie = new ResetBitmap();
         var _loc1_:MovieClip = this.m_content["fla_mcIconHolder"] as MovieClip;
         while(_loc1_.numChildren > 0)
         {
            _loc1_.removeChildAt(0);
         }
         _loc1_.addChild(this.m_bitmapMagpie);
         this.m_txtCount = new F_label(this.m_content["fla_txtCount"] as TextField);
         var _loc2_:TextFormat = this.m_txtCount.textField.defaultTextFormat;
         _loc2_.bold = true;
         this.m_txtCount.textField.defaultTextFormat = _loc2_;
      }
      
      public function set magpie(param1:int) : void
      {
         this.m_bitmapMagpie.getBitmapDataByStr("icon_" + param1);
      }
      
      public function setNeedAndOwn(param1:int, param2:int) : void
      {
         if(param1 > param2)
         {
            this.m_txtCount.htmlText = "<font color=\'#ff0000\'>" + param2 + "</font>/" + param1;
         }
         else if(this.m_type == 1)
         {
            this.m_txtCount.htmlText = "<font color=\'#00ff00\'>" + param2 + "</font>";
         }
         else
         {
            this.m_txtCount.htmlText = "<font color=\'#009900\'>" + param2 + "</font>/" + param1;
         }
      }
   }
}

