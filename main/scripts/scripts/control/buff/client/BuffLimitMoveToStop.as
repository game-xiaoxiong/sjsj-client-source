package control.buff.client
{
   import cfg.constBuffByHandCFG;
   import data.IroleData;
   
   public class BuffLimitMoveToStop extends BuffLimitActionWhenPK
   {
      
      public function BuffLimitMoveToStop(param1:IroleData)
      {
         super(param1);
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_LIMIT_ACTION_WHEN_MOVETOSTOP;
      }
   }
}

