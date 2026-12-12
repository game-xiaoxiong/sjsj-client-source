package ui.uiEffect
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.player.RolePlayerControl;
   import data.GameData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import render.IRenderItem;
   import render.sceneEffect.AnimMovie;
   
   public class UIEffectManage
   {
      
      private static const PACKAGE_STR:String = "ui.uiEffect.UIEffectManage";
      
      private static var s_highlightEff:HighlightEffect;
      
      public function UIEffectManage()
      {
         super();
      }
      
      public static function setPlayerHighlight(param1:IRenderItem) : void
      {
         var _loc2_:IRenderItem = param1;
         if(staticCFG.GameArea == 3)
         {
            return;
         }
         if(!s_highlightEff)
         {
            s_highlightEff = new HighlightEffect();
            s_highlightEff.updateHighlightEffect(1);
         }
         else if(s_highlightEff.parent)
         {
            try
            {
               s_highlightEff.parent.removeChild(s_highlightEff);
            }
            catch(e:ArgumentError)
            {
               trace("ui.uiEffect.UIEffectManage","高亮特效已经移除！");
            }
         }
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:DisplayObjectContainer = _loc2_.self as DisplayObjectContainer;
         if(_loc3_ != null)
         {
            s_highlightEff.y = -s_highlightEff.height / 2 - 5;
            _loc3_.addChildAt(s_highlightEff,0);
         }
      }
      
      public static function addEffectAnim(param1:int, param2:int, param3:int, param4:int = 1, param5:Boolean = false, param6:int = 0) : void
      {
         var _loc7_:XML = null;
         var _loc9_:* = null;
         var _loc8_:AnimMovie = null;
         _loc7_ = Global.g_ResourcesManager.getResXML("hitEffect");
         if(!_loc7_)
         {
            return;
         }
         _loc9_ = _loc7_.hitEffect[0].effect.(@id == param1);
         if(_loc9_.length() == 0)
         {
            return;
         }
         _loc8_ = new AnimMovie(param1);
         _loc8_.x = param2;
         _loc8_.y = param3 + param6;
         _loc8_.strong = param5;
         _loc8_.Init(_loc9_,Global.g_ResourcesManager.getResForBitmap);
         Global.g_SceneManager.addChildToScene(_loc8_,3);
         _loc8_.Action = param1;
         _loc8_.Dir = param4;
         _loc8_.render(50);
      }
      
      public static function addSkillEffect() : void
      {
         RolePlayerControl.getInstance().playerSlillLevelUp(GameData.me.id);
      }
      
      public static function addSwitchSoulEffect() : void
      {
         RolePlayerControl.getInstance().playerSwitchSoul(GameData.me.id);
      }
      
      public static function addSoulLvUpEffect() : void
      {
         RolePlayerControl.getInstance().playerSoulLvUp(GameData.me.id);
      }
      
      public static function addEffectNumber(param1:int, param2:int, param3:int, param4:Boolean = false, param5:int = 0) : void
      {
         var _loc10_:* = null;
         var _loc7_:String = null;
         var _loc16_:* = null;
         var _loc12_:BitmapData = null;
         var _loc8_:* = 0;
         var _loc13_:AnimMovie = null;
         var _loc6_:int = param1;
         var _loc14_:int = param2;
         var _loc15_:int = param3;
         var _loc11_:Boolean = param4;
         var _loc9_:int = param5;
         _loc10_ = Global.g_ResourcesManager.getResXML("hitEffect").hitNumber[0].style.(@id == 0);
         if(_loc10_.length() == 0)
         {
            return;
         }
         _loc7_ = Math.abs(_loc6_).toString();
         _loc16_ = Global.g_ResourcesManager.getResForBitmap(_loc10_.@cName);
         _loc12_ = new BitmapData(_loc7_.length * 15,13);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc12_.copyPixels(_loc16_,new Rectangle(int(_loc7_.charAt(_loc8_)) * 15,0,15,13),new Point(_loc8_ * 15,0));
            _loc8_ += 1;
         }
         _loc13_ = new AnimMovie(0);
         _loc13_.x = _loc14_;
         _loc13_.y = _loc15_ + _loc9_;
         _loc13_.Init(_loc10_,Global.g_ResourcesManager.getResForBitmap);
         _loc13_.addChild(new Bitmap(_loc12_));
         _loc13_.Action = 0;
         _loc13_.render(50);
         Global.g_SceneManager.addChildToScene(_loc13_,3);
      }
      
      public static function removeHighLightFromRole(param1:DisplayObjectContainer) : void
      {
         if(s_highlightEff && param1 == s_highlightEff.parent)
         {
            s_highlightEff.parent.removeChild(s_highlightEff);
         }
      }
      
      public function clear() : void
      {
         if(s_highlightEff.parent)
         {
            s_highlightEff.parent.removeChild(s_highlightEff);
         }
      }
   }
}

