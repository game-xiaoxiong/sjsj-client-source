package control.buff.server
{
   import control.buff.AbsBuff;
   import data.BuffData;
   
   public class BuffRestrictSkill extends AbsBuff
   {
      
      public function BuffRestrictSkill(param1:BuffData)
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
      
      override public function blockCastSkill(param1:int) : Boolean
      {
         return true;
      }
   }
}

