package control.buff.server
{
   import control.buff.AbsBuff;
   import control.player.RoleControl;
   import data.BuffData;
   
   public class BuffChangeProperty extends AbsBuff
   {
      
      private var isReversed:Boolean;
      
      public function BuffChangeProperty(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setEffectAction();
         setStroke();
      }
      
      override protected function onComplete() : void
      {
         RoleControl.getInstance().updateMeUI(m_data.effectRoleID);
         isReversed = true;
      }
      
      override public function disperse() : void
      {
         RoleControl.getInstance().updateMeUI(m_data.effectRoleID);
         isReversed = true;
      }
      
      override public function destroy() : void
      {
         if(isReversed == false)
         {
            isReversed = true;
         }
         super.destroy();
      }
   }
}

