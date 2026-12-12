package control.buff.server
{
   import control.MessageControl;
   import control.buff.AbsBuff;
   import data.BuffData;
   import utils.MoveUtils;
   
   public class BuffRestrictAction extends AbsBuff
   {
      
      public function BuffRestrictAction(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setStroke();
         setEffectAction();
         MessageControl.getInstance().sendBuffPos(m_roleData);
      }
      
      override public function blockKeyMove(param1:int) : Boolean
      {
         if(MoveUtils.getDir() != 0)
         {
            if(m_data.values.indexOf(1) >= 0 || m_data.values.indexOf(3) >= 0)
            {
               return true;
            }
         }
         return super.blockKeyMove(param1);
      }
      
      override public function blockJump() : Boolean
      {
         if(m_data.values.indexOf(5) >= 0)
         {
            return true;
         }
         return super.blockJump();
      }
   }
}

