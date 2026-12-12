package control
{
   import animation.ITween;
   import debug.DebugTime;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class DelayManage extends EventDispatcher implements ITween
   {
      
      private static var m_instance:DelayManage;
      
      private var m_funArr:Array;
      
      private var m_tweenControl:ITweenControl;
      
      private var m_funDic:Dictionary;
      
      public function DelayManage()
      {
         super();
         this.init();
      }
      
      public static function getInstance() : DelayManage
      {
         if(!m_instance)
         {
            m_instance = new DelayManage();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_funArr = new Array();
         this.m_funDic = new Dictionary();
      }
      
      public function set tweenControl(param1:ITweenControl) : void
      {
         if(this.m_tweenControl == null)
         {
            this.m_tweenControl = param1;
         }
      }
      
      public function get isOk() : Boolean
      {
         if(this.m_tweenControl == null)
         {
            return false;
         }
         return true;
      }
      
      public function doDelay(param1:int, param2:Function, param3:Object = null) : void
      {
         var _loc4_:Object = new Object();
         _loc4_["delayTime"] = param1;
         _loc4_["fun"] = param2;
         _loc4_["param"] = param3;
         this.m_funDic[param2] = _loc4_;
         if(this.m_funArr.length == 0)
         {
            this.m_tweenControl.addTween(this);
         }
         this.m_funArr.push(_loc4_);
      }
      
      public function removeFunc(param1:Function) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = this.m_funDic[param1];
         if(_loc2_ != null)
         {
            _loc3_ = this.m_funArr.indexOf(_loc2_);
            this.m_funArr.splice(_loc3_,1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         DebugTime.getInstance().startTest("DelayManage的刷新");
         var _loc3_:int = 0;
         while(_loc3_ < this.m_funArr.length)
         {
            _loc2_ = this.m_funArr[_loc3_];
            if(!Boolean(_loc2_))
            {
               throw new Error("延时操作中删除出错");
            }
            _loc2_["delayTime"] -= param1;
            if(_loc2_["delayTime"] <= 0)
            {
               DebugTime.getInstance().startTest("DelayManage的函数调用");
               if(Boolean(_loc2_["param"]))
               {
                  _loc2_["fun"](_loc2_["param"]);
               }
               else
               {
                  _loc2_["fun"]();
               }
               _loc2_["fun"] = null;
               _loc4_ = DebugTime.getInstance().showTime("DelayManage的函数调用",true,3);
               if(_loc4_ > 3)
               {
               }
               DebugTime.getInstance().startTest("DelayManage的删除");
               this.m_funArr.splice(this.m_funArr.indexOf(_loc2_),1);
               DebugTime.getInstance().showTime("DelayManage的删除",true,3);
            }
            _loc3_++;
         }
         DebugTime.getInstance().showTime("DelayManage的刷新",true,3);
         if(this.m_funArr.length == 0)
         {
            this.m_tweenControl.removeTween(this);
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

