package ui.prompt
{
   import animation.*;
   import cfg.*;
   import control.*;
   import control.ui.*;
   import data.*;
   import flash.display.*;
   import flash.filters.*;
   import flash.geom.Matrix;
   import flash.text.*;
   
   public class PromptScene extends Sprite implements ITween
   {
      
      public static const PROMPT_TYPE_DEFAULT:int = 1;
      
      public static const PROMPT_TYPE_SKILL_GUDUI:int = 2;
      
      public static const PROMPT_TYPE_SKILL:int = 3;
      
      private static const PROMPT_TYPE_TASK_NO_GOODS:int = 4;
      
      public static const PROMPT_TYPE_TASK:int = 5;
      
      public static const PROMPT_TYPE_TITLE:int = 6;
      
      private var Width:int = 500;
      
      private var Setp_1:int = 20;
      
      private var Setp_2:int = 50;
      
      private var Setp_3:int = 70;
      
      private var m_count:int;
      
      private var m_titleTf:TextField;
      
      private var m_format:TextFormat;
      
      private var m_mask:Sprite;
      
      private var m_textMap:Bitmap;
      
      private var m_glow:GlowFilter;
      
      private var m_bevel:BevelFilter;
      
      public function PromptScene()
      {
         super();
         this.init();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      private function init() : void
      {
         this.m_bevel = new BevelFilter(1,45,16777215,1,0,1,3,3);
         this.m_glow = new GlowFilter(0,1,5,5,1.5);
         this.m_format = new TextFormat();
         this.m_format.font = "黑体";
         this.m_format.color = 0;
         this.m_format.size = 30;
         this.m_format.bold = true;
         this.m_format.align = "center";
         this.m_titleTf = new TextField();
         this.m_titleTf.width = this.getTfWidth();
         this.m_titleTf.multiline = true;
         this.m_titleTf.wordWrap = true;
         this.m_titleTf.defaultTextFormat = this.m_format;
         this.m_titleTf.mouseEnabled = false;
         this.m_titleTf.cacheAsBitmap = true;
         this.m_mask = new Sprite();
         this.m_mask.cacheAsBitmap = true;
         var _loc3_:String = "linear";
         var _loc2_:Array = [16739842,16776960];
         var _loc5_:Array = [1,1];
         var _loc4_:Array = [180,255];
         var _loc1_:Matrix = new Matrix();
         _loc1_.createGradientBox(this.m_titleTf.width,this.m_titleTf.height,4.71,0,0);
         this.m_mask.graphics.beginGradientFill(_loc3_,_loc2_,_loc5_,_loc4_,_loc1_);
         this.m_mask.graphics.drawRect(this.m_titleTf.x,this.m_titleTf.y,this.m_titleTf.width,this.m_titleTf.height);
         this.m_mask.filters = [this.m_bevel,this.m_glow];
         this.addChild(this.m_mask);
         this.addChild(this.m_titleTf);
         this.m_mask.mask = this.m_titleTf;
         this.x = (1000 - this.m_titleTf.width) / 2;
      }
      
      public function rest(param1:int, param2:Array = null) : void
      {
         var _loc4_:int = 0;
         if(5 == param1)
         {
            param2 = this.getTaskGoods(param2[0]);
            if(param2 == null)
            {
               param1 = 4;
            }
         }
         var _loc3_:String = this.getInfoText(param1);
         if(param2 != null)
         {
            _loc4_ = 0;
            while(_loc4_ < param2.length)
            {
               _loc3_ = _loc3_.replace("#",param2[_loc4_]);
               _loc4_++;
            }
         }
         this.m_titleTf.text = _loc3_;
         this.m_titleTf.alpha = 0.1;
         this.y = 300;
         this.m_count = 0;
         Global.g_SceneManager.addChildToScene(this,9);
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_count < this.Setp_1)
         {
            y -= 7;
            this.m_titleTf.alpha += 0.05;
         }
         else if(this.m_count >= this.Setp_2)
         {
            if(this.m_count < this.Setp_3)
            {
               y -= 5;
               this.m_titleTf.alpha -= 0.04;
            }
            else
            {
               this.destroy();
            }
         }
         this.m_count++;
      }
      
      private function getInfoText(param1:int) : String
      {
         var _loc3_:int = param1;
         var _loc2_:* = Global.g_ResourcesManager.getResXML("promptScene");
         if(_loc2_)
         {
            return _loc2_.item.(@id == _loc3_).@text;
         }
         return "";
      }
      
      private function getTfWidth() : int
      {
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("promptScene");
         if(_loc1_)
         {
            return _loc1_.cfg.@textWidth;
         }
         return this.Width;
      }
      
      public function getTaskGoods(param1:int) : Array
      {
         var _loc6_:Array = null;
         var _loc3_:* = null;
         var _loc2_:* = null;
         var _loc4_:* = null;
         var _loc10_:* = null;
         var _loc7_:* = 0;
         var _loc5_:* = null;
         var _loc11_:* = null;
         var _loc8_:* = null;
         var _loc9_:int = param1;
         _loc6_ = [];
         _loc3_ = Global.g_ResourcesManager.getResXML("task_list");
         _loc2_ = _loc3_.item.(@id == _loc9_);
         _loc4_ = _loc2_.attribute("goods");
         if(_loc4_ == "")
         {
            return null;
         }
         _loc10_ = _loc4_.split(/,/);
         _loc7_ = 0;
         while(_loc7_ < _loc10_.length)
         {
            _loc5_ = _loc10_[_loc7_].split(/:/);
            _loc11_ = GameData.g_propList.getProp(int(_loc5_[0]));
            if(!(GameData.me.level < 20 && _loc11_.type == 1))
            {
               if(_loc11_)
               {
                  _loc6_.push(_loc11_.name + "×" + _loc5_[1]);
               }
            }
            _loc7_ += 1;
         }
         return _loc6_.length ? _loc6_ : null;
      }
      
      public function destroy() : void
      {
         Global.g_SceneManager.removeChildFromScene(this,9);
         TweenControl.getInstance().removeTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

