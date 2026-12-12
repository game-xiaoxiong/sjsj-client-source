package control.skill
{
   import animation.ITween;
   import control.skill.state.IStateSkill;
   import data.IroleData;
   import data.ShootData;
   import data.skill.SkillData;
   
   public interface ISkillAct extends ITween
   {
      
      function get index() : int;
      
      function get skillData() : SkillData;
      
      function get bulletData() : ShootData;
      
      function get target() : IroleData;
      
      function get stateComplete() : IStateSkill;
      
      function releaseFromServer() : void;
      
      function act() : void;
      
      function set doKeyDown(param1:Boolean) : void;
      
      function hitAutoCast() : Boolean;
      
      function cancel() : Boolean;
      
      function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void;
      
      function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void;
   }
}

