package control.buff
{
   import data.IroleData;
   import flash.utils.Dictionary;
   
   public interface IBuffContainer extends IBuff, IBuffSkillLessCost, IBuffHide
   {
      
      function addBuff(param1:IBuff) : void;
      
      function removeBuff(param1:Object, param2:Array = null) : void;
      
      function getAllBuff() : Dictionary;
      
      function getBuffById(param1:uint) : IBuff;
      
      function getBuffByType(param1:int) : Array;
      
      function disperseBuff(param1:Object) : void;
      
      function resetRoleData(param1:IroleData) : void;
      
      function clearBuffWhenSwitchMap() : void;
      
      function clear() : void;
      
      function checkExitChangeJumpToSkillBuff() : Array;
      
      function empFmpChange() : Array;
   }
}

