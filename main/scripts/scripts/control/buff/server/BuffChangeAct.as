package control.buff.server
{
   import control.buff.AbsBuff;
   import control.player.ActionControl;
   import data.BuffData;
   import data.RoleData;
   
   public class BuffChangeAct extends AbsBuff
   {
      
      public function BuffChangeAct(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         (m_roleData as RoleData).buffChangeAct = m_data.values;
         var _loc4_:int = int(m_roleData.actID);
         var _loc3_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < m_data.values.length)
         {
            _loc1_ = m_data.values[_loc2_];
            if(_loc4_ == _loc1_[0])
            {
               _loc3_ = true;
               break;
            }
            _loc2_++;
         }
         if(_loc3_)
         {
            m_roleData.actID = 0;
            m_roleData.actID = 0;
            m_roleData.actID = _loc4_;
         }
      }
      
      override public function destroy() : void
      {
         if(m_roleData)
         {
            (m_roleData as RoleData).buffChangeAct = null;
            ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData);
         }
         super.destroy();
      }
   }
}

