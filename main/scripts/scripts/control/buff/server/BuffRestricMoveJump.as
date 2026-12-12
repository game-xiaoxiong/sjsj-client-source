package control.buff.server
{
   import control.KeyControl;
   import control.MessageControl;
   import control.buff.AbsBuff;
   import data.BuffData;
   
   public class BuffRestricMoveJump extends AbsBuff
   {
      
      public function BuffRestricMoveJump(param1:BuffData)
      {
         super(param1);
         this.init();
      }
      
      private function init() : void
      {
         setColor();
         setStroke();
         setEffectAction();
         m_blockJump = true;
         m_blockKeyMove = true;
         stopRole();
         MessageControl.getInstance().sendBuffPos(m_roleData);
      }
      
      override public function blockKeyMove(param1:int) : Boolean
      {
         if(param1 == KeyControl.gMoveLeftCode || param1 == KeyControl.gMoveRightCode)
         {
            return false;
         }
         return true;
      }
   }
}

