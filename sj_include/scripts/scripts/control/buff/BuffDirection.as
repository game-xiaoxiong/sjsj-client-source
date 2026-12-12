package control.buff
{
   public class BuffDirection
   {
      
      public static const LEFT:int = 0;
      
      public static const RIGHT:int = 1;
      
      public static const UP:int = 2;
      
      public static const DOWN:int = 3;
      
      private var m_blockArr:Array;
      
      public function BuffDirection(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         this.m_blockArr = [param1,param2,param3,param4];
      }
      
      public function getBlockDir(param1:int) : int
      {
         return this.m_blockArr[param1];
      }
   }
}

