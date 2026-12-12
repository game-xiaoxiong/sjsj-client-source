package control.effect
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.ObjectManager;
   import control.RenderControl;
   import control.buff.IBuffContainer;
   import control.map.MapGridControl;
   import data.ActionData;
   import data.IroleData;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import render.effect.Effect;
   import render.effect.EffectNumberCrit;
   import utils.HashMap;
   
   public class HitEffectControl
   {
      
      private static var s_effects:Dictionary;
      
      private static var s_numbers:Dictionary;
      
      public static var NORMAL_DAMAGE:int = 1;
      
      public static var STRONG_DAMAGE:int = 2;
      
      public static var ADD_HP:int = 3;
      
      public static var SUB_HP:int = 4;
      
      public static var ADD_MP:int = 5;
      
      public static var SUB_MP:int = 6;
      
      private static var m_randomDirection:int;
      
      private static const OFFSET:int = 10;
      
      private static var m_index:int = 1;
      
      public static var MAX_COUNT_IN_ONE_REGION:int = 5;
      
      public static var NormalNum:Sprite = new Sprite();
      
      public static var CritNum:Sprite = new Sprite();
      
      public static var Totem:Sprite = new Sprite();
      
      private static var m_EffectDistribution:Array = [];
      
      public function HitEffectControl()
      {
         super();
      }
      
      public static function addHitEffect(param1:int, param2:IroleData, param3:IroleData = null, param4:DisplayObjectContainer = null) : void
      {
         if(param1 == 0)
         {
            return;
         }
         var _loc6_:int = int(param2.x);
         var _loc7_:int = param2.y + param2.h;
         var _loc9_:int = int(param2.panelDir);
         var _loc8_:int = 1;
         var _loc5_:int = 1;
         if(param3)
         {
            _loc8_ = int(param3.panelDir);
         }
         if(param2)
         {
            _loc5_ = int(param2.panelDir);
         }
         if(param1 == 9 && param3 && param3.elementHurtEffect != 0)
         {
            param1 = int(param3.elementHurtEffect);
         }
         addOneEffect(param1,_loc6_,_loc7_,_loc8_,_loc5_,param4);
         if(param2.buffContainer && param2.buffContainer.hurtEffectAct > 0)
         {
            addOneEffect(param2.buffContainer.hurtEffectAct,_loc6_,_loc7_,param2.panelDir,_loc5_,param4);
         }
      }
      
      private static function addOneEffect(param1:int, param2:int, param3:int, param4:int, param5:int, param6:DisplayObjectContainer) : void
      {
         var _loc8_:Effect = null;
         var _loc7_:ActionData = readEffectCFG(param1);
         if(!_loc7_)
         {
            return;
         }
         if(_loc7_.m_startFrame == 0)
         {
            if(param1 == 1)
            {
               _loc8_ = ObjectManager.getInstance().getEffectNumber();
            }
            else
            {
               _loc8_ = ObjectManager.getInstance().getEffect();
            }
         }
         else
         {
            _loc8_ = ObjectManager.getInstance().getEffectNumber();
         }
         _loc8_.blockX = param2 / MapGridControl.getInstance().mapGridW;
         _loc8_.blockY = param3 / MapGridControl.getInstance().mapGridH;
         if(!checkPositionValid(_loc8_))
         {
            return;
         }
         _loc8_.resetData(_loc7_);
         _loc8_.x = param2;
         _loc8_.y = param3;
         if(_loc7_.m_panelDir == 1)
         {
            _loc8_.scaleX = param4;
         }
         else if(_loc7_.m_panelDir == 2)
         {
            _loc8_.scaleX = param5;
         }
         RenderControl.getInstance().addItem(_loc8_);
         if(param6 == null)
         {
            Global.g_SceneManager.addChildToScene(_loc8_,3);
         }
         else
         {
            param6.addChild(_loc8_);
         }
      }
      
      public static function addHitNumber(param1:int, param2:int, param3:int, param4:int, param5:IBuffContainer, param6:int = 0, param7:int = 0) : void
      {
         var _loc17_:EffectNumberCrit = null;
         var _loc13_:EffectNumberCrit = null;
         var _loc11_:Graphics = null;
         var _loc12_:Matrix = null;
         var _loc16_:Matrix = null;
         var _loc14_:Graphics = null;
         var _loc19_:BitmapData = null;
         if(param5 && param5.isHide)
         {
            return;
         }
         var _loc9_:ActionData = readNumberCFG(param1);
         if(!_loc9_)
         {
            return;
         }
         _loc9_ = _loc9_.clone();
         var _loc15_:String = Math.abs(param2).toString();
         var _loc21_:BitmapData = LoadingConf.g_resManager.getResForBitmap(_loc9_.m_cName);
         if(param7 == 1 && param1 == 1)
         {
            _loc21_ = LoadingConf.g_resManager.getResForBitmap("SJ_Restraint_Hurt_Number");
         }
         var _loc20_:int = _loc21_.width / 10;
         var _loc22_:int = _loc21_.height;
         var _loc18_:Number = 6;
         if(!NormalNum.parent)
         {
            Global.g_SceneManager.addChildToScene(NormalNum,3);
            Global.g_SceneManager.addChildToScene(CritNum,3);
         }
         _loc17_ = ObjectManager.getInstance().getEffectNumberCrit();
         _loc17_.blockX = param3 / MapGridControl.getInstance().mapGridW;
         _loc17_.blockY = param4 / MapGridControl.getInstance().mapGridH;
         if(!checkPositionValid(_loc17_))
         {
            return;
         }
         if(param1 == 2)
         {
            CritNum.addChild(_loc17_);
         }
         else
         {
            NormalNum.addChild(_loc17_);
         }
         _loc17_.resetData(_loc9_);
         _loc11_ = _loc17_.graphics;
         _loc11_.clear();
         var _loc10_:int = 0;
         _loc12_ = new Matrix();
         var _loc8_:int = 0;
         if(param6 > 0)
         {
            _loc16_ = new Matrix();
            _loc13_ = ObjectManager.getInstance().getEffectNumberCrit();
            _loc13_.blockX = param3 / MapGridControl.getInstance().mapGridW;
            _loc13_.blockY = param4 / MapGridControl.getInstance().mapGridH;
            _loc13_.resetData(_loc9_);
            _loc14_ = _loc13_.graphics;
            _loc14_.clear();
            _loc19_ = LoadingConf.g_resManager.getResForBitmap("SJ_Common_Hit_Active_" + param6);
            _loc8_ = _loc21_.width / 10;
            _loc14_.beginBitmapFill(_loc19_,_loc16_);
            _loc14_.drawRect(_loc16_.tx,_loc16_.ty,_loc19_.width,_loc19_.height);
            _loc14_.endFill();
            _loc17_.updateData();
            _loc13_.updateData();
         }
         while(_loc10_ < _loc15_.length)
         {
            _loc12_.tx = -int(_loc15_.charAt(_loc10_)) * _loc20_ + (_loc10_ * _loc20_ - _loc18_);
            _loc11_.beginBitmapFill(_loc21_,_loc12_);
            _loc11_.drawRect(_loc10_ * _loc20_ - _loc18_,0,_loc20_,_loc22_);
            _loc11_.endFill();
            _loc10_++;
         }
         switch(m_randomDirection)
         {
            case 0:
               param3 += 10;
               break;
            case 1:
               param4 += 10;
               break;
            case 2:
               param3 -= 10;
               break;
            case 3:
               param4 -= 10;
         }
         m_randomDirection = (m_randomDirection + 1) % 4;
         _loc17_.x = param3;
         _loc17_.y = param4;
         RenderControl.getInstance().addItem(_loc17_);
         if(_loc13_)
         {
            if(param1 == 2)
            {
               _loc13_.x = param3 - _loc15_.length * 28 - _loc8_ / 2;
               _loc13_.y = param4 + 2;
               CritNum.addChild(_loc13_);
            }
            else
            {
               _loc13_.x = param3 - _loc15_.length * 22 - _loc8_ / 2;
               NormalNum.addChild(_loc13_);
               _loc13_.y = param4;
            }
            RenderControl.getInstance().addItem(_loc13_);
         }
      }
      
      public static function hideOrShowNumber(param1:Boolean) : void
      {
         NormalNum.visible = param1;
         CritNum.visible = param1;
      }
      
      private static function readEffectCFG(param1:int) : ActionData
      {
         var _loc3_:XML = null;
         var _loc2_:XMLList = null;
         var _loc4_:ActionData = null;
         if(!s_effects)
         {
            s_effects = new Dictionary();
            _loc3_ = Global.g_ResourcesManager.getResXML("hitEffect");
            if(!_loc3_)
            {
               return null;
            }
            _loc2_ = _loc3_..effect;
            if(_loc2_.length() == 0)
            {
               return null;
            }
            for each(_loc3_ in _loc2_)
            {
               _loc4_ = parseToHitEffectCFG(_loc3_);
               s_effects[_loc4_.m_id] = _loc4_;
            }
         }
         if(s_effects[param1])
         {
            return s_effects[param1] as ActionData;
         }
         return null;
      }
      
      private static function readNumberCFG(param1:int) : ActionData
      {
         var _loc3_:XML = null;
         var _loc2_:XMLList = null;
         var _loc4_:ActionData = null;
         if(!s_numbers)
         {
            s_numbers = new Dictionary();
            _loc3_ = Global.g_ResourcesManager.getResXML("hitEffect");
            if(!_loc3_)
            {
               return null;
            }
            _loc2_ = _loc3_..style;
            if(_loc2_.length() == 0)
            {
               return null;
            }
            for each(_loc3_ in _loc2_)
            {
               _loc4_ = parseToHitEffectCFG(_loc3_);
               s_numbers[_loc4_.m_id] = _loc4_;
            }
         }
         if(s_numbers[param1])
         {
            return s_numbers[param1] as ActionData;
         }
         return null;
      }
      
      private static function parseToHitEffectCFG(param1:XML) : ActionData
      {
         var _loc4_:ActionData = new ActionData();
         _loc4_.m_id = int(param1.@id);
         _loc4_.m_cName = param1.@bitmap;
         _loc4_.m_width = int(param1.@frameWidth);
         _loc4_.m_dIval = parseToNumberArr(param1.@delays);
         _loc4_.m_x = int(param1.@offsetX);
         _loc4_.m_y = int(param1.@offsetY);
         _loc4_.m_filterColor = int(param1.@filterColor);
         var _loc2_:Array = parseToNumberArr(param1.@randomRotation);
         var _loc3_:Array = parseToNumberArr(param1.@randomScale);
         var _loc5_:Array = parseToNumberArr(param1.@move);
         _loc4_.m_panelDir = param1.@panelDir;
         if(_loc5_[1] == 0)
         {
            _loc4_.m_startFrame = 0;
         }
         else
         {
            _loc4_.m_startFrame = 1;
         }
         _loc4_.m_scaleX = int(param1.@scale_X);
         _loc4_.m_rid = 0;
         _loc4_.m_fNum = 0;
         _loc4_.m_isVertical = 0;
         return _loc4_;
      }
      
      private static function parseToNumberArr(param1:String) : Array
      {
         var _loc3_:Array = param1.split(",");
         var _loc2_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_.push(Number(_loc3_[_loc4_]));
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function checkPositionValid(param1:Effect) : Boolean
      {
         param1.timeAddToScene = getTimer();
         var _loc2_:String = param1.blockX + ":" + param1.blockY;
         if(!m_EffectDistribution[_loc2_])
         {
            m_EffectDistribution[_loc2_] = new HashMap();
         }
         (m_EffectDistribution[_loc2_] as HashMap).put(param1,param1);
         removeOldestEffect(m_EffectDistribution[_loc2_]);
         return true;
      }
      
      private static function removeOldestEffect(param1:HashMap) : void
      {
         var _loc3_:Effect = null;
         if(param1.size() < MAX_COUNT_IN_ONE_REGION)
         {
            return;
         }
         for each(var _loc2_:Effect in param1.content)
         {
            if(_loc3_)
            {
               if(_loc2_.timeAddToScene < _loc3_.timeAddToScene)
               {
                  _loc3_ = _loc2_;
               }
            }
            else
            {
               _loc3_ = _loc2_;
            }
         }
         if(_loc3_)
         {
            _loc3_.destroy();
         }
      }
      
      public static function recycleEffect(param1:Effect) : void
      {
         var _loc2_:String = param1.blockX + ":" + param1.blockY;
         (m_EffectDistribution[_loc2_] as HashMap).remove(param1);
      }
      
      public static function clear() : void
      {
         m_EffectDistribution = [];
      }
   }
}

