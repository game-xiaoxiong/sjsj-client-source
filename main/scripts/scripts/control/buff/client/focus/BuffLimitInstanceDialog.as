package control.buff.client.focus
{
   import cfg.Global;
   import cfg.constBuffByHandCFG;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import control.map.MapDialogControl;
   import control.map.MapTipControl;
   import data.BuffData;
   import data.HurtData;
   
   public class BuffLimitInstanceDialog extends AbsBuff implements IClientBuff
   {
      
      public function BuffLimitInstanceDialog(param1:BuffData = null)
      {
         super(param1);
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_LIMIT_INSTANCE_DAILOG;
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
         return true;
      }
      
      override public function blockCastSkill(param1:int) : Boolean
      {
         return true;
      }
      
      override public function blockAction(param1:int) : Boolean
      {
         return true;
      }
      
      override public function blockKeyMove(param1:int) : Boolean
      {
         return true;
      }
      
      override public function blockJump() : Boolean
      {
         return true;
      }
      
      override public function blockKeyDown(param1:int) : Boolean
      {
         if(param1 == 32)
         {
            MapDialogControl.getInstance().onSpaceToNext();
         }
         return true;
      }
      
      override public function blockClickAutoWalk() : Boolean
      {
         return true;
      }
      
      override public function damageDelay() : Boolean
      {
         return false;
      }
      
      override public function blockKeyUp(param1:int) : Boolean
      {
         return false;
      }
      
      override public function pauseSkill() : Boolean
      {
         return true;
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
      
      public function stopScence() : void
      {
         MapTipControl.getInstance().refresh(0);
         Global.g_SceneManager.stopScene();
      }
      
      override public function refresh(param1:int) : void
      {
      }
      
      override public function destroy() : void
      {
         Global.g_SceneManager.resumeScene();
      }
   }
}

