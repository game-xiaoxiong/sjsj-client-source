package ui.base
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import ui.skin.SkinFactory;
   import wx.core.EdgeMetrics;
   
   public class SjTextShapeButton extends XyTextButton
   {
      
      private var m_upBitmapName:String;
      
      private var m_overBitmapName:String;
      
      private var m_downBitmapName:String;
      
      private var m_mode:int;
      
      private var m_arg:Object;
      
      public function SjTextShapeButton(param1:String, param2:String, param3:String = null, param4:String = null, param5:int = 0, param6:Object = null)
      {
         m_upBitmapName = param1;
         m_overBitmapName = param3;
         m_downBitmapName = param4;
         m_mode = param5;
         m_arg = param6;
         super();
         this.tipContent = param2;
         buttonMode = true;
      }
      
      override protected function init() : void
      {
         var _loc3_:BitmapData = null;
         var _loc4_:Bitmap = null;
         var _loc5_:Sprite = null;
         var _loc6_:Bitmap = null;
         var _loc2_:Sprite = null;
         var _loc1_:Bitmap = null;
         var _loc8_:Bitmap = null;
         var _loc10_:Sprite = null;
         var _loc9_:Bitmap = null;
         var _loc7_:EdgeMetrics = new EdgeMetrics();
         if(!m_overBitmapName || !m_downBitmapName)
         {
            _loc3_ = Global.g_ResourcesManager.getResForBitmap(m_upBitmapName);
            _loc4_ = new Bitmap(_loc3_);
            initHitArea(_loc4_);
            skin = SkinFactory.createFilterGraphicButtonSkin(_loc7_,_loc4_);
         }
         else
         {
            _loc5_ = new Sprite();
            _loc6_ = UIFactory.getBitmap(this.m_upBitmapName);
            _loc5_.addChild(_loc6_);
            _loc2_ = new Sprite();
            _loc1_ = UIFactory.getBitmap(this.m_overBitmapName);
            if(m_mode == 1)
            {
               _loc8_ = UIFactory.getBitmap(this.m_upBitmapName);
               if(m_arg)
               {
                  if(m_arg.hasOwnProperty("x"))
                  {
                     _loc1_.x = m_arg["x"];
                  }
                  if(m_arg.hasOwnProperty("y"))
                  {
                     _loc1_.y = m_arg["y"];
                  }
               }
               _loc2_.addChild(_loc8_);
               _loc2_.addChild(_loc1_);
            }
            else
            {
               _loc2_.addChild(_loc1_);
            }
            _loc10_ = new Sprite();
            _loc9_ = UIFactory.getBitmap(this.m_downBitmapName);
            _loc10_.addChild(_loc9_);
            skin = SkinFactory.createGraphicButtonSkin(_loc7_,_loc5_,_loc2_,_loc10_);
         }
      }
      
      private function initHitArea(param1:DisplayObject) : void
      {
         var _loc2_:Sprite = new Sprite();
         addElement(_loc2_);
         hitArea = _loc2_;
      }
   }
}

