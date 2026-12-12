package func.dragonVally.data
{
   import ui.prompt.PromptControl;
   
   public class DragonValleyData
   {
      
      private static const m_passArr:Array = [1,1,1,1,1,1,1];
      
      private var m_eggCount:int = -1;
      
      private var m_todayArr:Array = [];
      
      private var m_eggFriendArr:Array = [];
      
      private var m_dragonCountArr:Array = [];
      
      private var m_hammerCountArr:Array = [];
      
      private var m_pickTimes:int;
      
      private var m_drawNum:int;
      
      private var m_eggByTrainNum:int;
      
      public function DragonValleyData()
      {
         super();
      }
      
      public function get eggByTrainNum() : int
      {
         return m_eggByTrainNum;
      }
      
      public function get drawNum() : int
      {
         return m_drawNum;
      }
      
      public function get hammerCountArr() : Array
      {
         return m_hammerCountArr;
      }
      
      public function get dragonCountArr() : Array
      {
         return m_dragonCountArr;
      }
      
      public function get eggCount() : int
      {
         return m_eggCount;
      }
      
      public function get pickTimes() : int
      {
         return m_pickTimes;
      }
      
      public function getPassId(param1:int) : int
      {
         if(param1 + 1 > m_passArr.length)
         {
            PromptControl.getInstance().debugText("超7");
            return -1;
         }
         return m_passArr[param1];
      }
      
      public function checkIsEgg(param1:int) : Boolean
      {
         return m_eggFriendArr.indexOf(param1) >= 0;
      }
      
      public function receiveDragonData(param1:int, param2:int, param3:Array, param4:Array, param5:Array, param6:int, param7:int) : void
      {
         m_eggCount = param1;
         m_pickTimes = param2;
         m_eggFriendArr = param3;
         m_dragonCountArr = param4;
         m_hammerCountArr = param5;
         m_drawNum = param6;
         m_eggByTrainNum = param7;
      }
   }
}

