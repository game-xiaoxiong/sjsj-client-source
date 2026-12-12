package control.effect
{
   import animation.ITween;
   import control.TweenControl;
   import data.GameData;
   import data.IroleData;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class ActDeclayContol extends EventDispatcher implements ITween
   {
      
      private static var g_instance:ActDeclayContol;
      
      private var m_delayEffects:Dictionary;
      
      public function ActDeclayContol()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ActDeclayContol
      {
         if(!g_instance)
         {
            g_instance = new ActDeclayContol();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_delayEffects = new Dictionary();
         TweenControl.getInstance().addTween(this);
      }
      
      public function addMonsterEff(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ActDelayEffect = null;
         if(this.m_delayEffects[param1])
         {
            _loc4_ = this.m_delayEffects[param1];
            _loc4_.actID = param2;
         }
         else
         {
            this.m_delayEffects[param1] = new ActDelayEffect(param1,param2,param3);
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:ActDelayEffect = null;
         var _loc5_:String = null;
         var _loc2_:IroleData = null;
         var _loc3_:int = 0;
         for(_loc5_ in this.m_delayEffects)
         {
            _loc3_ = int(_loc5_);
            if(_loc3_ > 0)
            {
               _loc2_ = GameData.g_playerList.getPlayer(_loc3_);
            }
            else
            {
               _loc2_ = GameData.g_monsterList.getMonster(_loc3_);
            }
            _loc4_ = this.m_delayEffects[_loc5_];
            if(!_loc2_)
            {
               _loc4_.clear();
               return;
            }
            _loc4_.addRoleData(_loc2_);
            _loc4_.refresh(param1);
         }
      }
      
      public function deleMonsterEff(param1:int, param2:int) : void
      {
         delete this.m_delayEffects[param1];
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

