package control.buff
{
   import animation.ITween;
   import data.BuffData;
   import data.HurtData;
   import flash.geom.Point;
   
   public interface IBuff extends ITween
   {
      
      function get id() : Object;
      
      function get data() : BuffData;
      
      function get addTimeIndex() : int;
      
      function set addTimeIndex(param1:int) : void;
      
      function get clearBuffArr() : Array;
      
      function get hurtEffectAct() : int;
      
      function onCastSkill(param1:int) : void;
      
      function blockHurtAct(param1:HurtData) : Boolean;
      
      function blockCastSkill(param1:int) : Boolean;
      
      function blockAction(param1:int) : Boolean;
      
      function blockKeyMove(param1:int) : Boolean;
      
      function blockJump() : Boolean;
      
      function blockKeyDown(param1:int) : Boolean;
      
      function blockKeyUp(param1:int) : Boolean;
      
      function blockClickAutoWalk() : Boolean;
      
      function damageDelay() : Boolean;
      
      function pauseSkill() : Boolean;
      
      function blockDir() : BuffDirection;
      
      function disperse() : void;
      
      function resetBuffEffects() : void;
      
      function resetBuffAlpha() : Number;
      
      function resetBuffFilter() : void;
      
      function resetBuffScale() : Point;
      
      function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void;
      
      function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void;
      
      function lockHPAdd() : Point;
      
      function lockHPMinus() : Point;
      
      function lockMPAdd() : Point;
      
      function lockMPMinus() : Point;
   }
}

