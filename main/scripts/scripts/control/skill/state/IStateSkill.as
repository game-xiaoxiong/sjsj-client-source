package control.skill.state
{
   import animation.ITween;
   
   public interface IStateSkill extends ITween
   {
      
      function start() : void;
      
      function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void;
      
      function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void;
   }
}

