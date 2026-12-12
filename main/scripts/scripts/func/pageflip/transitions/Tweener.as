package func.pageflip.transitions
{
   import flash.display.*;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class Tweener
   {
      
      private static var __tweener_controller__:MovieClip;
      
      private static var _engineExists:Boolean = false;
      
      private static var _inited:Boolean = false;
      
      private static var _currentTime:Number;
      
      private static var _tweenList:Array;
      
      private static var _timeScale:Number = 1;
      
      private static var _transitionList:Object;
      
      private static var _specialPropertyList:Object;
      
      private static var _specialPropertyModifierList:Object;
      
      private static var _specialPropertySplitterList:Object;
      
      public function Tweener()
      {
         super();
         trace("Tweener is a static class and should not be instantiated.");
      }
      
      public static function addTween(param1:Object = null, param2:Object = null) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc16_:String = null;
         var _loc15_:* = null;
         var _loc7_:Number = NaN;
         var _loc12_:Array = null;
         var _loc18_:Array = null;
         var _loc4_:Function = null;
         var _loc21_:String = null;
         var _loc5_:Object = null;
         var _loc13_:TweenListObj = null;
         var _loc8_:Number = NaN;
         if(arguments.length < 2 || arguments[0] == undefined)
         {
            return false;
         }
         var _loc19_:Array = [];
         if(arguments[0] is Array)
         {
            _loc7_ = 0;
            while(_loc7_ < arguments[0].length)
            {
               _loc19_.push(arguments[0][_loc7_]);
               _loc7_++;
            }
         }
         else
         {
            _loc7_ = 0;
            while(_loc7_ < arguments.length - 1)
            {
               _loc19_.push(arguments[_loc7_]);
               _loc7_++;
            }
         }
         var _loc20_:Object = arguments[arguments.length - 1];
         if(!_inited)
         {
            init();
         }
         if(!_engineExists || !Boolean(__tweener_controller__))
         {
            startEngine();
         }
         var _loc10_:Number = Number(isNaN(_loc20_.time) ? 0 : _loc20_.time);
         var _loc6_:Number = Number(isNaN(_loc20_.delay) ? 0 : _loc20_.delay);
         var _loc14_:Array = [];
         var _loc11_:Object = {
            "time":true,
            "delay":true,
            "useFrames":true,
            "skipUpdates":true,
            "transition":true,
            "onStart":true,
            "onUpdate":true,
            "onComplete":true,
            "onOverwrite":true,
            "rounded":true,
            "onStartParams":true,
            "onUpdateParams":true,
            "onCompleteParams":true,
            "onOverwriteParams":true
         };
         var _loc17_:Object = {};
         for(_loc16_ in _loc20_)
         {
            if(!_loc11_[_loc16_])
            {
               if(_specialPropertySplitterList[_loc16_])
               {
                  _loc12_ = _specialPropertySplitterList[_loc16_].splitValues(_loc20_[_loc16_]);
                  _loc7_ = 0;
                  while(_loc7_ < _loc12_.length)
                  {
                     _loc14_[_loc12_[_loc7_].name] = {
                        "valueStart":undefined,
                        "valueComplete":_loc12_[_loc7_].value
                     };
                     _loc7_++;
                  }
               }
               else if(_specialPropertyModifierList[_loc16_] != undefined)
               {
                  _loc18_ = _specialPropertyModifierList[_loc16_].modifyValues(_loc20_[_loc16_]);
                  _loc7_ = 0;
                  while(_loc7_ < _loc18_.length)
                  {
                     _loc17_[_loc18_[_loc7_].name] = {
                        "modifierParameters":_loc18_[_loc7_].parameters,
                        "modifierFunction":_specialPropertyModifierList[_loc16_].getValue
                     };
                     _loc7_++;
                  }
               }
               else
               {
                  _loc14_[_loc16_] = {
                     "valueStart":undefined,
                     "valueComplete":_loc20_[_loc16_]
                  };
               }
            }
         }
         for(_loc16_ in _loc17_)
         {
            if(_loc14_[_loc16_] != undefined)
            {
               _loc14_[_loc16_].modifierParameters = _loc17_[_loc16_].modifierParameters;
               _loc14_[_loc16_].modifierFunction = _loc17_[_loc16_].modifierFunction;
            }
         }
         if(typeof _loc20_.transition == "string")
         {
            _loc21_ = _loc20_.transition.toLowerCase();
            _loc4_ = _transitionList[_loc21_];
         }
         else
         {
            _loc4_ = _loc20_.transition;
         }
         if(!Boolean(_loc4_))
         {
            _loc4_ = _transitionList["easeoutexpo"];
         }
         _loc7_ = 0;
         while(_loc7_ < _loc19_.length)
         {
            _loc5_ = {};
            for(_loc16_ in _loc14_)
            {
               _loc5_[_loc16_] = new PropertyInfoObj(_loc14_[_loc16_].valueStart,_loc14_[_loc16_].valueComplete,_loc14_[_loc16_].modifierFunction,_loc14_[_loc16_].modifierParameters);
            }
            _loc13_ = new TweenListObj(_loc19_[_loc7_],_currentTime + _loc6_ * 1000 / _timeScale,_currentTime + (_loc6_ * 1000 + _loc10_ * 1000) / _timeScale,_loc20_.useFrames == true,_loc4_);
            _loc13_.properties = _loc5_;
            _loc13_.onStart = _loc20_.onStart;
            _loc13_.onUpdate = _loc20_.onUpdate;
            _loc13_.onComplete = _loc20_.onComplete;
            _loc13_.onOverwrite = _loc20_.onOverwrite;
            _loc13_.onStartParams = _loc20_.onStartParams;
            _loc13_.onUpdateParams = _loc20_.onUpdateParams;
            _loc13_.onCompleteParams = _loc20_.onCompleteParams;
            _loc13_.onOverwriteParams = _loc20_.onOverwriteParams;
            _loc13_.rounded = _loc20_.rounded;
            _loc13_.skipUpdates = _loc20_.skipUpdates;
            removeTweensByTime(_loc13_.scope,_loc13_.properties,_loc13_.timeStart,_loc13_.timeComplete);
            _tweenList.push(_loc13_);
            if(_loc10_ == 0 && _loc6_ == 0)
            {
               _loc8_ = _tweenList.length - 1;
               updateTweenByIndex(_loc8_);
               removeTweenByIndex(_loc8_);
            }
            _loc7_++;
         }
         return true;
      }
      
      public static function addCaller(param1:Object = null, param2:Object = null) : Boolean
      {
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc4_:Function = null;
         var _loc13_:String = null;
         var _loc10_:TweenListObj = null;
         var _loc7_:Number = NaN;
         if(arguments.length < 2 || arguments[0] == undefined)
         {
            return false;
         }
         var _loc11_:Array = [];
         if(arguments[0] is Array)
         {
            _loc6_ = 0;
            while(_loc6_ < arguments[0].length)
            {
               _loc11_.push(arguments[0][_loc6_]);
               _loc6_++;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < arguments.length - 1)
            {
               _loc11_.push(arguments[_loc6_]);
               _loc6_++;
            }
         }
         var _loc12_:Object = arguments[arguments.length - 1];
         if(!_inited)
         {
            init();
         }
         if(!_engineExists || !Boolean(__tweener_controller__))
         {
            startEngine();
         }
         var _loc9_:Number = Number(isNaN(_loc12_.time) ? 0 : _loc12_.time);
         var _loc5_:Number = Number(isNaN(_loc12_.delay) ? 0 : _loc12_.delay);
         if(typeof _loc12_.transition == "string")
         {
            _loc13_ = _loc12_.transition.toLowerCase();
            _loc4_ = _transitionList[_loc13_];
         }
         else
         {
            _loc4_ = _loc12_.transition;
         }
         if(!Boolean(_loc4_))
         {
            _loc4_ = _transitionList["easeoutexpo"];
         }
         _loc6_ = 0;
         while(_loc6_ < _loc11_.length)
         {
            _loc10_ = new TweenListObj(_loc11_[_loc6_],_currentTime + _loc5_ * 1000 / _timeScale,_currentTime + (_loc5_ * 1000 + _loc9_ * 1000) / _timeScale,_loc12_.useFrames == true,_loc4_);
            _loc10_.properties = null;
            _loc10_.onStart = _loc12_.onStart;
            _loc10_.onUpdate = _loc12_.onUpdate;
            _loc10_.onComplete = _loc12_.onComplete;
            _loc10_.onOverwrite = _loc12_.onOverwrite;
            _loc10_.onStartParams = _loc12_.onStartParams;
            _loc10_.onUpdateParams = _loc12_.onUpdateParams;
            _loc10_.onCompleteParams = _loc12_.onCompleteParams;
            _loc10_.onOverwriteParams = _loc12_.onOverwriteParams;
            _loc10_.isCaller = true;
            _loc10_.count = _loc12_.count;
            _loc10_.waitFrames = _loc12_.waitFrames;
            _tweenList.push(_loc10_);
            if(_loc9_ == 0 && _loc5_ == 0)
            {
               _loc7_ = _tweenList.length - 1;
               updateTweenByIndex(_loc7_);
               removeTweenByIndex(_loc7_);
            }
            _loc6_++;
         }
         return true;
      }
      
      public static function removeTweensByTime(param1:Object, param2:Object, param3:Number, param4:Number) : Boolean
      {
         var _loc9_:Boolean = false;
         var _loc8_:uint = 0;
         var _loc6_:String = null;
         var _loc5_:Boolean = false;
         var _loc7_:uint = _tweenList.length;
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            if(Boolean(_tweenList[_loc8_]) && param1 == _tweenList[_loc8_].scope)
            {
               if(param4 > _tweenList[_loc8_].timeStart && param3 < _tweenList[_loc8_].timeComplete)
               {
                  _loc9_ = false;
                  for(_loc6_ in _tweenList[_loc8_].properties)
                  {
                     if(param2[_loc6_])
                     {
                        if(_tweenList[_loc8_].onOverwrite)
                        {
                           try
                           {
                              _tweenList[_loc8_].onOverwrite.apply(_tweenList[_loc8_].scope,_tweenList[_loc8_].onOverwriteParams);
                           }
                           catch(e:Error)
                           {
                           }
                        }
                        _tweenList[_loc8_].properties[_loc6_] = undefined;
                        delete _tweenList[_loc8_].properties[_loc6_];
                        _loc9_ = true;
                        _loc5_ = true;
                     }
                  }
                  if(_loc9_)
                  {
                     if(AuxFunctions.getObjectLength(_tweenList[_loc8_].properties) == 0)
                     {
                        removeTweenByIndex(_loc8_);
                     }
                  }
               }
            }
            _loc8_++;
         }
         return _loc5_;
      }
      
      public static function removeTweens(param1:Object, ... rest) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            if(typeof rest[_loc3_] == "string" && !AuxFunctions.isInArray(rest[_loc3_],_loc4_))
            {
               _loc4_.push(rest[_loc3_]);
            }
            _loc3_++;
         }
         return affectTweens(removeTweenByIndex,param1,_loc4_);
      }
      
      public static function removeAllTweens() : Boolean
      {
         var _loc2_:uint = 0;
         if(!Boolean(_tweenList))
         {
            return false;
         }
         var _loc1_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < _tweenList.length)
         {
            removeTweenByIndex(_loc2_);
            _loc1_ = true;
            _loc2_++;
         }
         return _loc1_;
      }
      
      public static function pauseTweens(param1:Object, ... rest) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            if(typeof rest[_loc3_] == "string" && !AuxFunctions.isInArray(rest[_loc3_],_loc4_))
            {
               _loc4_.push(rest[_loc3_]);
            }
            _loc3_++;
         }
         return affectTweens(pauseTweenByIndex,param1,_loc4_);
      }
      
      public static function pauseAllTweens() : Boolean
      {
         var _loc2_:uint = 0;
         if(!Boolean(_tweenList))
         {
            return false;
         }
         var _loc1_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < _tweenList.length)
         {
            pauseTweenByIndex(_loc2_);
            _loc1_ = true;
            _loc2_++;
         }
         return _loc1_;
      }
      
      public static function resumeTweens(param1:Object, ... rest) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            if(typeof rest[_loc3_] == "string" && !AuxFunctions.isInArray(rest[_loc3_],_loc4_))
            {
               _loc4_.push(rest[_loc3_]);
            }
            _loc3_++;
         }
         return affectTweens(resumeTweenByIndex,param1,_loc4_);
      }
      
      public static function resumeAllTweens() : Boolean
      {
         var _loc1_:uint = 0;
         if(!Boolean(_tweenList))
         {
            return false;
         }
         var _loc2_:Boolean = false;
         _loc1_ = 0;
         while(_loc1_ < _tweenList.length)
         {
            resumeTweenByIndex(_loc1_);
            _loc2_ = true;
            _loc1_++;
         }
         return _loc2_;
      }
      
      private static function affectTweens(param1:Function, param2:Object, param3:Array) : Boolean
      {
         var _loc6_:uint = 0;
         var _loc5_:Array = null;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc4_:uint = 0;
         var _loc9_:Boolean = false;
         if(!Boolean(_tweenList))
         {
            return false;
         }
         _loc6_ = 0;
         while(_loc6_ < _tweenList.length)
         {
            if(_tweenList[_loc6_] && _tweenList[_loc6_].scope == param2)
            {
               if(param3.length == 0)
               {
                  param1(_loc6_);
                  _loc9_ = true;
               }
               else
               {
                  _loc5_ = [];
                  _loc7_ = 0;
                  while(_loc7_ < param3.length)
                  {
                     if(_tweenList[_loc6_].properties[param3[_loc7_]])
                     {
                        _loc5_.push(param3[_loc7_]);
                     }
                     _loc7_++;
                  }
                  if(_loc5_.length > 0)
                  {
                     _loc8_ = AuxFunctions.getObjectLength(_tweenList[_loc6_].properties);
                     if(_loc8_ == _loc5_.length)
                     {
                        param1(_loc6_);
                        _loc9_ = true;
                     }
                     else
                     {
                        _loc4_ = splitTweens(_loc6_,_loc5_);
                        param1(_loc4_);
                        _loc9_ = true;
                     }
                  }
               }
            }
            _loc6_++;
         }
         return _loc9_;
      }
      
      public static function splitTweens(param1:Number, param2:Array) : uint
      {
         var _loc6_:uint = 0;
         var _loc4_:String = null;
         var _loc3_:Boolean = false;
         var _loc7_:TweenListObj = _tweenList[param1];
         var _loc5_:TweenListObj = _loc7_.clone(false);
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc4_ = param2[_loc6_];
            if(_loc7_.properties[_loc4_])
            {
               _loc7_.properties[_loc4_] = undefined;
               delete _loc7_.properties[_loc4_];
            }
            _loc6_++;
         }
         for(_loc4_ in _loc5_.properties)
         {
            _loc3_ = false;
            _loc6_ = 0;
            while(_loc6_ < param2.length)
            {
               if(param2[_loc6_] == _loc4_)
               {
                  _loc3_ = true;
                  break;
               }
               _loc6_++;
            }
            if(!_loc3_)
            {
               _loc5_.properties[_loc4_] = undefined;
               delete _loc5_.properties[_loc4_];
            }
         }
         _tweenList.push(_loc5_);
         return _tweenList.length - 1;
      }
      
      private static function updateTweens() : Boolean
      {
         var _loc1_:int = 0;
         if(_tweenList.length == 0)
         {
            return false;
         }
         _loc1_ = 0;
         while(_loc1_ < _tweenList.length)
         {
            if(_tweenList[_loc1_] == undefined || !_tweenList[_loc1_].isPaused)
            {
               if(!updateTweenByIndex(_loc1_))
               {
                  removeTweenByIndex(_loc1_);
               }
               if(_tweenList[_loc1_] == null)
               {
                  removeTweenByIndex(_loc1_,true);
                  _loc1_--;
               }
            }
            _loc1_++;
         }
         return true;
      }
      
      public static function removeTweenByIndex(param1:Number, param2:Boolean = false) : Boolean
      {
         _tweenList[param1] = null;
         if(param2)
         {
            _tweenList.splice(param1,1);
         }
         return true;
      }
      
      public static function pauseTweenByIndex(param1:Number) : Boolean
      {
         var _loc2_:TweenListObj = _tweenList[param1];
         if(_loc2_ == null || _loc2_.isPaused)
         {
            return false;
         }
         _loc2_.timePaused = _currentTime;
         _loc2_.isPaused = true;
         return true;
      }
      
      public static function resumeTweenByIndex(param1:Number) : Boolean
      {
         var _loc2_:TweenListObj = _tweenList[param1];
         if(_loc2_ == null || !_loc2_.isPaused)
         {
            return false;
         }
         _loc2_.timeStart += _currentTime - _loc2_.timePaused;
         _loc2_.timeComplete += _currentTime - _loc2_.timePaused;
         _loc2_.timePaused = undefined;
         _loc2_.isPaused = false;
         return true;
      }
      
      private static function updateTweenByIndex(param1:Number) : Boolean
      {
         var _loc13_:Boolean = false;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc11_:String = null;
         var _loc9_:Object = null;
         var _loc4_:Object = null;
         var _loc6_:Number = NaN;
         var _loc8_:TweenListObj = _tweenList[param1];
         if(_loc8_ == null || !Boolean(_loc8_.scope))
         {
            return false;
         }
         var _loc12_:Boolean = false;
         if(_currentTime >= _loc8_.timeStart)
         {
            _loc9_ = _loc8_.scope;
            if(_loc8_.isCaller)
            {
               do
               {
                  _loc10_ = (_loc8_.timeComplete - _loc8_.timeStart) / _loc8_.count * (_loc8_.timesCalled + 1);
                  _loc2_ = _loc8_.timeStart;
                  _loc3_ = _loc8_.timeComplete - _loc8_.timeStart;
                  _loc5_ = _loc8_.timeComplete - _loc8_.timeStart;
                  _loc7_ = _loc8_.transition(_loc10_,_loc2_,_loc3_,_loc5_);
                  if(_currentTime >= _loc7_)
                  {
                     if(Boolean(_loc8_.onUpdate))
                     {
                        try
                        {
                           _loc8_.onUpdate.apply(_loc9_,_loc8_.onUpdateParams);
                        }
                        catch(e:Error)
                        {
                        }
                     }
                     _loc8_.timesCalled++;
                     if(_loc8_.timesCalled >= _loc8_.count)
                     {
                        _loc12_ = true;
                        break;
                     }
                     if(_loc8_.waitFrames)
                     {
                        break;
                     }
                  }
               }
               while(_currentTime >= _loc7_);
            }
            else
            {
               _loc13_ = _loc8_.skipUpdates < 1 || !_loc8_.skipUpdates || _loc8_.updatesSkipped >= _loc8_.skipUpdates;
               if(_currentTime >= _loc8_.timeComplete)
               {
                  _loc12_ = true;
                  _loc13_ = true;
               }
               if(!_loc8_.hasStarted)
               {
                  if(Boolean(_loc8_.onStart))
                  {
                     try
                     {
                        _loc8_.onStart.apply(_loc9_,_loc8_.onStartParams);
                     }
                     catch(e:Error)
                     {
                     }
                  }
                  for(_loc11_ in _loc8_.properties)
                  {
                     _loc6_ = getPropertyValue(_loc9_,_loc11_);
                     _loc8_.properties[_loc11_].valueStart = isNaN(_loc6_) ? _loc8_.properties[_loc11_].valueComplete : _loc6_;
                  }
                  _loc13_ = true;
                  _loc8_.hasStarted = true;
               }
               if(_loc13_)
               {
                  for(_loc11_ in _loc8_.properties)
                  {
                     _loc4_ = _loc8_.properties[_loc11_];
                     if(_loc12_)
                     {
                        _loc7_ = Number(_loc4_.valueComplete);
                     }
                     else if(_loc4_.hasModifier)
                     {
                        _loc10_ = _currentTime - _loc8_.timeStart;
                        _loc5_ = _loc8_.timeComplete - _loc8_.timeStart;
                        _loc7_ = _loc8_.transition(_loc10_,0,1,_loc5_);
                        _loc7_ = Number(_loc4_.modifierFunction(_loc4_.valueStart,_loc4_.valueComplete,_loc7_,_loc4_.modifierParameters));
                     }
                     else
                     {
                        _loc10_ = _currentTime - _loc8_.timeStart;
                        _loc2_ = Number(_loc4_.valueStart);
                        _loc3_ = _loc4_.valueComplete - _loc4_.valueStart;
                        _loc5_ = _loc8_.timeComplete - _loc8_.timeStart;
                        _loc7_ = _loc8_.transition(_loc10_,_loc2_,_loc3_,_loc5_);
                     }
                     if(_loc8_.rounded)
                     {
                        _loc7_ = Math.round(_loc7_);
                     }
                     setPropertyValue(_loc9_,_loc11_,_loc7_);
                  }
                  _loc8_.updatesSkipped = 0;
                  if(Boolean(_loc8_.onUpdate))
                  {
                     try
                     {
                        _loc8_.onUpdate.apply(_loc9_,_loc8_.onUpdateParams);
                     }
                     catch(e:Error)
                     {
                     }
                  }
               }
               else
               {
                  _loc8_.updatesSkipped++;
               }
            }
            if(_loc12_ && Boolean(_loc8_.onComplete))
            {
               try
               {
                  _loc8_.onComplete.apply(_loc9_,_loc8_.onCompleteParams);
               }
               catch(e:Error)
               {
               }
            }
            return !_loc12_;
         }
         return true;
      }
      
      public static function init(param1:* = null) : void
      {
         _inited = true;
         _transitionList = {};
         Equations.init();
         _specialPropertyList = {};
         _specialPropertyModifierList = {};
         _specialPropertySplitterList = {};
         SpecialPropertiesDefault.init();
      }
      
      public static function registerTransition(param1:String, param2:Function) : void
      {
         if(!_inited)
         {
            init();
         }
         _transitionList[param1] = param2;
      }
      
      public static function registerSpecialProperty(param1:String, param2:Function, param3:Function, param4:Array = null) : void
      {
         if(!_inited)
         {
            init();
         }
         var _loc5_:SpecialProperty = new SpecialProperty(param2,param3,param4);
         _specialPropertyList[param1] = _loc5_;
      }
      
      public static function registerSpecialPropertyModifier(param1:String, param2:Function, param3:Function) : void
      {
         if(!_inited)
         {
            init();
         }
         var _loc4_:SpecialPropertyModifier = new SpecialPropertyModifier(param2,param3);
         _specialPropertyModifierList[param1] = _loc4_;
      }
      
      public static function registerSpecialPropertySplitter(param1:String, param2:Function) : void
      {
         if(!_inited)
         {
            init();
         }
         var _loc3_:SpecialPropertySplitter = new SpecialPropertySplitter(param2);
         _specialPropertySplitterList[param1] = _loc3_;
      }
      
      private static function startEngine() : void
      {
         _engineExists = true;
         _tweenList = [];
         __tweener_controller__ = new MovieClip();
         __tweener_controller__.addEventListener("enterFrame",Tweener.onEnterFrame);
         updateTime();
      }
      
      private static function stopEngine() : void
      {
         _engineExists = false;
         _tweenList = null;
         _currentTime = 0;
         __tweener_controller__.removeEventListener("enterFrame",Tweener.onEnterFrame);
         __tweener_controller__ = null;
      }
      
      private static function getPropertyValue(param1:Object, param2:String) : Number
      {
         if(_specialPropertyList[param2] != undefined)
         {
            if(_specialPropertyList[param2].parameters)
            {
               return _specialPropertyList[param2].getValue(param1,_specialPropertyList[param2].parameters);
            }
            return _specialPropertyList[param2].getValue(param1);
         }
         return param1[param2];
      }
      
      private static function setPropertyValue(param1:Object, param2:String, param3:Number) : void
      {
         if(_specialPropertyList[param2] != undefined)
         {
            if(_specialPropertyList[param2].parameters)
            {
               _specialPropertyList[param2].setValue(param1,param3,_specialPropertyList[param2].parameters);
            }
            else
            {
               _specialPropertyList[param2].setValue(param1,param3);
            }
         }
         else
         {
            param1[param2] = param3;
         }
      }
      
      public static function updateTime() : void
      {
         _currentTime = getTimer();
      }
      
      public static function onEnterFrame(param1:Event) : void
      {
         updateTime();
         var _loc2_:Boolean = false;
         _loc2_ = updateTweens();
         if(!_loc2_)
         {
            stopEngine();
         }
      }
      
      public static function setTimeScale(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         if(isNaN(param1))
         {
            param1 = 1;
         }
         if(param1 < 0.00001)
         {
            param1 = 0.00001;
         }
         if(param1 != _timeScale)
         {
            _loc2_ = 0;
            while(_loc2_ < _tweenList.length)
            {
               _tweenList[_loc2_].timeStart = _currentTime - (_currentTime - _tweenList[_loc2_].timeStart) * _timeScale / param1;
               _tweenList[_loc2_].timeComplete = _currentTime - (_currentTime - _tweenList[_loc2_].timeComplete) * _timeScale / param1;
               if(_tweenList[_loc2_].timePaused != undefined)
               {
                  _tweenList[_loc2_].timePaused = _currentTime - (_currentTime - _tweenList[_loc2_].timePaused) * _timeScale / param1;
               }
               _loc2_++;
            }
            _timeScale = param1;
         }
      }
      
      public static function isTweening(param1:Object) : Boolean
      {
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _tweenList.length)
         {
            if(_tweenList[_loc2_].scope == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public static function getTweens(param1:Object) : Array
      {
         var _loc4_:uint = 0;
         var _loc2_:String = null;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _tweenList.length)
         {
            if(_tweenList[_loc4_].scope == param1)
            {
               for(_loc2_ in _tweenList[_loc4_].properties)
               {
                  _loc3_.push(_loc2_);
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getTweenCount(param1:Object) : Number
      {
         var _loc3_:uint = 0;
         var _loc2_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < _tweenList.length)
         {
            if(_tweenList[_loc3_].scope == param1)
            {
               _loc2_ += AuxFunctions.getObjectLength(_tweenList[_loc3_].properties);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function getVersion() : String
      {
         return "AS3 1.25.53";
      }
      
      public static function debug_getList() : String
      {
         var _loc2_:uint = 0;
         var _loc1_:uint = 0;
         var _loc3_:String = "";
         _loc1_ = 0;
         while(_loc1_ < _tweenList.length)
         {
            _loc3_ += "[" + _loc1_ + "] ::\n";
            _loc2_ = 0;
            while(_loc2_ < _tweenList[_loc1_].properties.length)
            {
               _loc3_ += "  " + _tweenList[_loc1_].properties[_loc2_].name + " -> " + _tweenList[_loc1_].properties[_loc2_].valueComplete + "\n";
               _loc2_++;
            }
            _loc1_++;
         }
         return _loc3_;
      }
   }
}

