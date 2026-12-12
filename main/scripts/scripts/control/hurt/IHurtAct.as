package control.hurt
{
   import animation.ITween;
   import data.HurtData;
   import data.IroleData;
   import data.skill.SkillData;
   
   public interface IHurtAct extends ITween
   {
      
      function get skillData() : SkillData;
      
      function get hurtData() : HurtData;
      
      function get roleData() : IroleData;
      
      function get index() : int;
      
      function set index(param1:int) : void;
      
      function act() : void;
      
      function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void;
      
      function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void;
   }
}

