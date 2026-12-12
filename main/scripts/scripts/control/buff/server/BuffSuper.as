package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   
   public class BuffSuper extends AbsBuff implements IBuff
   {
      
      public function BuffSuper(param1:BuffData)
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

