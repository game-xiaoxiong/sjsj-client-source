package func.pageflip.transitions
{
   public class TweenListObj
   {
      
      public var scope:Object;
      
      public var properties:Object;
      
      public var auxProperties:Object;
      
      public var timeStart:Number;
      
      public var timeComplete:Number;
      
      public var useFrames:Boolean;
      
      public var transition:Function;
      
      public var onStart:Function;
      
      public var onUpdate:Function;
      
      public var onComplete:Function;
      
      public var onOverwrite:Function;
      
      public var onStartParams:Array;
      
      public var onUpdateParams:Array;
      
      public var onCompleteParams:Array;
      
      public var onOverwriteParams:Array;
      
      public var rounded:Boolean;
      
      public var isPaused:Boolean;
      
      public var timePaused:Number;
      
      public var isCaller:Boolean;
      
      public var count:Number;
      
      public var timesCalled:Number;
      
      public var waitFrames:Boolean;
      
      public var skipUpdates:Number;
      
      public var updatesSkipped:Number;
      
      public var hasStarted:Boolean;
      
      public function TweenListObj(param1:Object, param2:Number, param3:Number, param4:Boolean, param5:Function)
      {
         super();
         scope = param1;
         timeStart = param2;
         timeComplete = param3;
         useFrames = param4;
         transition = param5;
         auxProperties = {};
         properties = {};
         isPaused = false;
         timePaused = undefined;
         isCaller = false;
         updatesSkipped = 0;
         timesCalled = 0;
         skipUpdates = 0;
         hasStarted = false;
      }
      
      public function clone(param1:Boolean) : TweenListObj
      {
         var _loc2_:TweenListObj = new TweenListObj(scope,timeStart,timeComplete,useFrames,transition);
         _loc2_.properties = [];
         for(var _loc3_:String in properties)
         {
            _loc2_.properties[_loc3_] = properties[_loc3_].clone();
         }
         _loc2_.skipUpdates = skipUpdates;
         _loc2_.updatesSkipped = updatesSkipped;
         if(!param1)
         {
            _loc2_.onStart = onStart;
            _loc2_.onUpdate = onUpdate;
            _loc2_.onComplete = onComplete;
            _loc2_.onOverwrite = onOverwrite;
            _loc2_.onStartParams = onStartParams;
            _loc2_.onUpdateParams = onUpdateParams;
            _loc2_.onCompleteParams = onCompleteParams;
            _loc2_.onOverwriteParams = onOverwriteParams;
         }
         _loc2_.rounded = rounded;
         _loc2_.isPaused = isPaused;
         _loc2_.timePaused = timePaused;
         _loc2_.isCaller = isCaller;
         _loc2_.count = count;
         _loc2_.timesCalled = timesCalled;
         _loc2_.waitFrames = waitFrames;
         _loc2_.hasStarted = hasStarted;
         return _loc2_;
      }
      
      public function toString() : String
      {
         var _loc2_:uint = 0;
         var _loc1_:String = "\n[TweenListObj ";
         _loc1_ += "scope:" + String(scope);
         _loc1_ += ", properties:";
         _loc2_ = 0;
         while(_loc2_ < properties.length)
         {
            if(_loc2_ > 0)
            {
               _loc1_ += ",";
            }
            _loc1_ += "[name:" + properties[_loc2_].name;
            _loc1_ += ",valueStart:" + properties[_loc2_].valueStart;
            _loc1_ += ",valueComplete:" + properties[_loc2_].valueComplete;
            _loc1_ += "]";
            _loc2_++;
         }
         _loc1_ += ", timeStart:" + String(timeStart);
         _loc1_ += ", timeComplete:" + String(timeComplete);
         _loc1_ += ", useFrames:" + String(useFrames);
         _loc1_ += ", transition:" + String(transition);
         if(skipUpdates)
         {
            _loc1_ += ", skipUpdates:" + String(skipUpdates);
         }
         if(updatesSkipped)
         {
            _loc1_ += ", updatesSkipped:" + String(updatesSkipped);
         }
         if(Boolean(onStart))
         {
            _loc1_ += ", onStart:" + String(onStart);
         }
         if(Boolean(onUpdate))
         {
            _loc1_ += ", onUpdate:" + String(onUpdate);
         }
         if(Boolean(onComplete))
         {
            _loc1_ += ", onComplete:" + String(onComplete);
         }
         if(Boolean(onOverwrite))
         {
            _loc1_ += ", onOverwrite:" + String(onOverwrite);
         }
         if(onStartParams)
         {
            _loc1_ += ", onStartParams:" + String(onStartParams);
         }
         if(onUpdateParams)
         {
            _loc1_ += ", onUpdateParams:" + String(onUpdateParams);
         }
         if(onCompleteParams)
         {
            _loc1_ += ", onCompleteParams:" + String(onCompleteParams);
         }
         if(onOverwriteParams)
         {
            _loc1_ += ", onOverwriteParams:" + String(onOverwriteParams);
         }
         if(rounded)
         {
            _loc1_ += ", rounded:" + String(rounded);
         }
         if(isPaused)
         {
            _loc1_ += ", isPaused:" + String(isPaused);
         }
         if(timePaused)
         {
            _loc1_ += ", timePaused:" + String(timePaused);
         }
         if(isCaller)
         {
            _loc1_ += ", isCaller:" + String(isCaller);
         }
         if(count)
         {
            _loc1_ += ", count:" + String(count);
         }
         if(timesCalled)
         {
            _loc1_ += ", timesCalled:" + String(timesCalled);
         }
         if(waitFrames)
         {
            _loc1_ += ", waitFrames:" + String(waitFrames);
         }
         if(hasStarted)
         {
            _loc1_ += ", hasStarted:" + String(hasStarted);
         }
         return _loc1_ + "]\n";
      }
   }
}

