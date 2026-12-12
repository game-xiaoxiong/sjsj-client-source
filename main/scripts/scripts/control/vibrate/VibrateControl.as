package control.vibrate
{
   import animation.*;
   import cfg.*;
   import control.*;
   import data.*;
   import flash.events.*;
   import flash.utils.*;
   
   public class VibrateControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:VibrateControl;
      
      private var t_keys:Array = [];
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_cfg:Dictionary = null;
      
      public function VibrateControl()
      {
         super();
      }
      
      public static function getInstance() : VibrateControl
      {
         if(g_instance == null)
         {
            g_instance = new VibrateControl();
            TweenControl.getInstance().addTween(g_instance);
         }
         return g_instance;
      }
      
      private function parseVibrateCFG() : void
      {
         var _loc3_:VibrateCFG = null;
         m_cfg = new Dictionary();
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("sceneQuiver");
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:XMLList = _loc1_.action;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length())
         {
            _loc3_ = new VibrateCFG();
            _loc3_.id = int(_loc2_[_loc4_].@id);
            _loc3_.type = int(_loc2_[_loc4_].@type);
            _loc3_.xMove = int(_loc2_[_loc4_].@xMove);
            _loc3_.yMove = int(_loc2_[_loc4_].@yMove);
            _loc3_.scales = Number(_loc2_[_loc4_].@scales);
            _loc3_.interval = int(_loc2_[_loc4_].@interval);
            _loc3_.time = int(_loc2_[_loc4_].@time);
            m_cfg[_loc3_.id] = _loc3_;
            _loc4_++;
         }
      }
      
      public function addVibrateByCFGID(param1:int, param2:*, param3:int, param4:int) : void
      {
         var _loc5_:AbsVibrate = null;
         if(m_cfg == null)
         {
            parseVibrateCFG();
         }
         var _loc6_:VibrateCFG = m_cfg[param3] as VibrateCFG;
         if(_loc6_)
         {
            switch(_loc6_.type)
            {
               case 0:
                  _loc5_ = new ObliqueVibrate(param2);
                  break;
               case 1:
                  _loc5_ = new ClockwiseVibrate(param2);
                  break;
               case 2:
                  _loc5_ = new CounterClockwiseVibrate(param2);
            }
            if(_loc5_)
            {
               _loc5_.ownerID = param1;
               _loc5_.delay = param4;
               _loc5_.xMove = _loc6_.xMove;
               _loc5_.yMove = _loc6_.yMove;
               _loc5_.scales = _loc6_.scales;
               _loc5_.interval = _loc6_.interval;
               _loc5_.lifeTime = _loc6_.time;
               addVibrate(_loc5_);
            }
         }
      }
      
      public function addVibrate(param1:AbsVibrate) : void
      {
         var _loc2_:AbsVibrate = m_dic[param1.dest] as AbsVibrate;
         if(_loc2_)
         {
            _loc2_.destroy();
         }
         m_dic[param1.dest] = param1;
      }
      
      public function removeVibrate(param1:AbsVibrate) : void
      {
         delete m_dic[param1.dest];
      }
      
      public function removeVibrateByOwnerID(param1:int) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:AbsVibrate = null;
         for(_loc3_ in m_dic)
         {
            _loc2_ = m_dic[_loc3_] as AbsVibrate;
            if(_loc2_.ownerID == param1)
            {
               _loc2_.destroy();
               delete m_dic[_loc3_];
               break;
            }
         }
      }
      
      public function clear() : void
      {
         destroy();
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:AbsVibrate = null;
         var _loc3_:int = 0;
         t_keys.length = 0;
         for each(_loc2_ in m_dic)
         {
            _loc2_.refresh(param1);
            if(_loc2_.complete)
            {
               t_keys.push(_loc2_.dest);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < t_keys.length)
         {
            m_dic[t_keys[_loc3_]].destroy();
            delete m_dic[t_keys[_loc3_]];
            _loc3_++;
         }
         t_keys.length = 0;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         var _loc1_:AbsVibrate = null;
         var _loc2_:int = 0;
         t_keys.length = 0;
         for each(_loc1_ in m_dic)
         {
            t_keys.push(_loc1_.dest);
            _loc1_.destroy();
         }
         _loc2_ = 0;
         while(_loc2_ < t_keys.length)
         {
            delete m_dic[t_keys[_loc2_]];
            _loc2_++;
         }
         t_keys.length = 0;
      }
   }
}

