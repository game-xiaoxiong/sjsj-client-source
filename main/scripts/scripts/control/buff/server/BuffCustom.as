package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   
   public class BuffCustom extends AbsBuff implements IBuff
   {
      
      public function BuffCustom(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setStroke();
         setEffectAction();
      }
   }
}

