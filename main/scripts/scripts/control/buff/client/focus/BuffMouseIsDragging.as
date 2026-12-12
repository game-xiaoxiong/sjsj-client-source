package control.buff.client.focus
{
   import cfg.constBuffByHandCFG;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import data.BuffData;
   import data.HurtData;
   
   public class BuffMouseIsDragging extends AbsBuff implements IClientBuff
   {
      
      public function BuffMouseIsDragging(param1:BuffData = null)
      {
         super(param1);
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_MOUSE_IS_DRAGGING;
      }
      
      override public function get data() : BuffData
      {
         return null;
      }
      
      override public function get addTimeIndex() : int
      {
         return 0;
      }
      
      override public function set addTimeIndex(param1:int) : void
      {
      }
      
      override public function onCastSkill(param1:int) : void
      {
      }
      
      override public function blockHurtAct(param1:HurtData) : Boolean
      {
         return false;
      }
      
      override public function blockCastSkill(param1:int) : Boolean
      {
         return false;
      }
      
      override public function blockAction(param1:int) : Boolean
      {
         return false;
      }
      
      override public function blockKeyMove(param1:int) : Boolean
      {
         return false;
      }
      
      override public function blockKeyUp(param1:int) : Boolean
      {
         return false;
      }
      
      override public function blockJump() : Boolean
      {
         return false;
      }
      
      override public function blockKeyDown(param1:int) : Boolean
      {
         if(param1 == 27)
         {
            return true;
         }
         return false;
      }
      
      override public function blockClickAutoWalk() : Boolean
      {
         return false;
      }
      
      override public function damageDelay() : Boolean
      {
         return false;
      }
      
      override public function pauseSkill() : Boolean
      {
         return false;
      }
      
      override public function disperse() : void
      {
      }
      
      override public function resetBuffEffects() : void
      {
      }
      
      override public function get complete() : Boolean
      {
         return false;
      }
      
      override public function refresh(param1:int) : void
      {
      }
      
      override public function destroy() : void
      {
      }
   }
}

