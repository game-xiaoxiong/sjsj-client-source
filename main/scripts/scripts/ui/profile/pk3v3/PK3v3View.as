package ui.profile.pk3v3
{
   import control.data.DataMonsterControl;
   import data.IroleData;
   import data.map.MonsterInfo;
   import wx.core.UIComponent;
   
   public class PK3v3View extends UIComponent
   {
      
      private var m_leftProfile:PK3v3Profile;
      
      private var m_rightProfile:PK3v3Profile;
      
      private var m_leftRoleData:IroleData;
      
      private var m_rightRoleData:IroleData;
      
      public function PK3v3View()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_leftProfile = new PK3v3Profile(true);
         m_leftProfile.move(444,4);
         m_rightProfile = new PK3v3Profile(false);
         m_rightProfile.move(564,4);
         addElement(m_leftProfile);
         addElement(m_rightProfile);
      }
      
      public function update(param1:IroleData) : void
      {
         var _loc2_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param1.classID);
         if(!_loc2_ || _loc2_.bossType != 1)
         {
            return;
         }
         if(param1.social == 1)
         {
            m_leftRoleData = param1;
            m_leftProfile.update(m_leftRoleData);
         }
         else if(param1.social == 24)
         {
            m_rightRoleData = param1;
            m_rightProfile.update(m_rightRoleData);
         }
      }
      
      public function setCountDown(param1:int) : void
      {
      }
      
      public function startCountDown(param1:int) : void
      {
      }
      
      public function stopCountDown() : void
      {
      }
   }
}

