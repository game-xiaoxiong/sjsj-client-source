package control.buff.server
{
   import control.buff.AbsBuff;
   import data.BuffData;
   import flash.geom.Point;
   
   public class BuffLockHPMP extends AbsBuff
   {
      
      private var m_currentLockHPAdd:Point = new Point(1,0);
      
      private var m_currentLockHPMinus:Point = new Point(1,0);
      
      private var m_currentLockMPAdd:Point = new Point(1,0);
      
      private var m_currentLockMPMinus:Point = new Point(1,0);
      
      public function BuffLockHPMP(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         if(m_data.values[0] == "HP")
         {
            this.changeLockItem(this.m_currentLockHPAdd,this.m_currentLockHPMinus);
         }
         else if(m_data.values[0] == "MP")
         {
            this.changeLockItem(this.m_currentLockMPAdd,this.m_currentLockMPMinus);
         }
      }
      
      private function changeLockItem(param1:Point, param2:Point) : void
      {
         if(m_data.values[4] == "O_ADD")
         {
            if(m_data.values[1] == "LE")
            {
               param1.x = 0;
               param1.y = m_data.values[3];
            }
            else
            {
               param1.x = m_data.values[3];
               param1.y = 1;
            }
         }
         else if(m_data.values[4] == "O_DEC")
         {
            if(m_data.values[1] == "LE")
            {
               param2.x = 0;
               param2.y = m_data.values[3];
            }
            else
            {
               param2.x = m_data.values[3];
               param2.y = 1;
            }
         }
         else if(m_data.values[4] == "O_FREEZE")
         {
            if(m_data.values[1] == "LE")
            {
               param1.x = 0;
               param1.y = m_data.values[3];
               param1.x = 0;
               param2.y = m_data.values[3];
            }
            else
            {
               param1.x = m_data.values[3];
               param1.y = 1;
               param2.x = m_data.values[3];
               param2.y = 1;
            }
         }
      }
      
      override public function lockHPAdd() : Point
      {
         return this.m_currentLockHPAdd;
      }
      
      override public function lockHPMinus() : Point
      {
         return this.m_currentLockHPMinus;
      }
      
      override public function lockMPAdd() : Point
      {
         return this.m_currentLockMPAdd;
      }
      
      override public function lockMPMinus() : Point
      {
         return this.m_currentLockMPMinus;
      }
      
      override public function destroy() : void
      {
         this.m_currentLockHPAdd = new Point(1,0);
         this.m_currentLockHPMinus = new Point(1,0);
         this.m_currentLockMPAdd = new Point(1,0);
         this.m_currentLockMPMinus = new Point(1,0);
         super.destroy();
      }
   }
}

