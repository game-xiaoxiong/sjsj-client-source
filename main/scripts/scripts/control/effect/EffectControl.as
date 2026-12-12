package control.effect
{
   import cfg.*;
   import control.*;
   import control.events.*;
   import control.player.*;
   import data.*;
   import flash.events.*;
   import flash.utils.*;
   import render.*;
   import render.effect.particle.*;
   
   public class EffectControl
   {
      
      private static var g_instance:EffectControl;
      
      private var monsterDeathEffectDic:Dictionary;
      
      public function EffectControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         monsterDeathEffectDic = new Dictionary(true);
      }
      
      public static function getInstance() : EffectControl
      {
         if(g_instance == null)
         {
            g_instance = new EffectControl();
         }
         return g_instance;
      }
      
      public function addMonsterDeathEffect(param1:IroleData) : void
      {
         param1.addEventListener(DataRoleEvent.CHANGE_ACTION,onDeathActionChange);
      }
      
      private function onDeathActionChange(param1:Event) : void
      {
         var _loc4_:IRenderItem = null;
         var _loc3_:IEmiter = null;
         var _loc2_:IroleData = param1.target as IroleData;
         if(_loc2_.actID == 13)
         {
            if(_loc2_)
            {
               _loc2_.removeEventListener(DataRoleEvent.CHANGE_ACTION,this.onDeathActionChange);
               _loc4_ = RoleMonsterControl.getInstance().getMonster(_loc2_.id);
               if(_loc4_)
               {
                  _loc3_ = new EmiterMonsterBurst(_loc2_,Global.g_ResourcesManager,_loc4_,TweenControl.getInstance());
                  TweenControl.getInstance().addTween(_loc3_);
                  monsterDeathEffectDic[_loc2_.id] = _loc3_;
               }
            }
         }
      }
      
      public function clear() : void
      {
         var _loc1_:IEmiter = null;
         for each(_loc1_ in monsterDeathEffectDic)
         {
            _loc1_.destroy();
         }
         monsterDeathEffectDic = new Dictionary(true);
      }
   }
}

