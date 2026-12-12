package ui.profile.pk2v2
{
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.Bitmap;
   import ui.base.UIFactory;
   import wx.core.UIComponent;
   
   public class PK2v2HpMp extends UIComponent
   {
      
      private var m_HPBar:PK2v2HpProgressBar;
      
      private var m_MPBar:PK2v2MpProgressBar;
      
      private var m_backGround:Bitmap;
      
      private var m_isBig:Boolean;
      
      public function PK2v2HpMp(param1:Boolean = true)
      {
         m_isBig = param1;
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_HPBar = new PK2v2HpProgressBar(m_isBig);
         m_MPBar = new PK2v2MpProgressBar(m_isBig);
         initName();
         initPos();
         addElement(m_backGround);
         addElement(m_HPBar);
         addElement(m_MPBar);
      }
      
      private function initName() : void
      {
         var _loc1_:Bitmap = null;
         if(m_isBig)
         {
            _loc1_ = UIFactory.getBitmap("SJ_PKView_HpProgressBar_Big");
            m_backGround = UIFactory.getBitmap("SJ_PKView_ProfileFrame_Big");
         }
         else
         {
            _loc1_ = UIFactory.getBitmap("SJ_PKView_HpProgressBar_Small");
            m_backGround = UIFactory.getBitmap("SJ_PKView_ProfileFrame_Small");
         }
         m_HPBar.setBar(_loc1_);
      }
      
      private function initPos() : void
      {
         if(m_isBig)
         {
            m_HPBar.x = 5;
            m_HPBar.y = 36;
            m_MPBar.move(20,58);
         }
         else
         {
            m_HPBar.x = 7;
            m_HPBar.y = 12;
            m_MPBar.move(19,35);
         }
      }
      
      public function updateMp(param1:int, param2:int = 100) : void
      {
         m_MPBar.nowMp = param1;
      }
      
      public function updateHp(param1:int, param2:int, param3:Boolean = true) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         m_HPBar.maxValue = param2;
         if(param3)
         {
            m_HPBar.minusHp = param1;
         }
         else
         {
            m_HPBar.setNowHp(param1);
         }
      }
      
      public function updateMpMode(param1:IroleData) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         if(param1 && param1 is RoleData)
         {
            _loc4_ = int((param1 as RoleData).soulID);
            _loc2_ = true;
         }
         if(_loc4_ == 0)
         {
            return;
         }
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_);
         m_MPBar.superEvolutionType = _loc2_ ? (param1 as RoleData as PlayerData).superEvolutionType : 0;
         m_MPBar.MpMode = _loc3_.mpMode;
      }
   }
}

