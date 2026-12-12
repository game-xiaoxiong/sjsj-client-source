package ui.profile.base
{
   import cfg.Global;
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import ui.base.UIFactory;
   import ui.profile.HpProgressBar;
   import ui.profile.ShieldProgressBar;
   import wx.core.UIComponent;
   
   public class AbsPKHpMp extends UIComponent
   {
      
      private var m_HPBar:HpProgressBar;
      
      private var m_MPBar:MpProgressBar;
      
      private var m_shieldBar:ShieldProgressBar;
      
      private var m_backGround:Bitmap;
      
      public function AbsPKHpMp()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_HPBar = new HpProgressBar();
         m_MPBar = new MpProgressBar();
         m_shieldBar = new ShieldProgressBar();
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_PKView_HpProgressBar");
         m_HPBar.setBar(_loc1_);
         m_HPBar.x = 8;
         m_HPBar.y = 24;
         m_MPBar.move(52,49);
         m_shieldBar.setBar(Global.g_ResourcesManager.getResForDisObj("SJ_PKView_Shield_Mc") as MovieClip);
         m_shieldBar.x = 8;
         m_shieldBar.y = 24;
         m_backGround = UIFactory.getBitmap("SJ_PKView_ProfileFrame");
         addElement(m_backGround);
         addElement(m_HPBar);
         addElement(m_MPBar);
         addElement(m_shieldBar);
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
         m_MPBar.superEvolutionType = _loc2_ ? (param1 as PlayerData).superEvolutionType : 0;
         m_MPBar.MpMode = _loc3_.mpMode;
      }
      
      public function updateMp(param1:int, param2:int = 100) : void
      {
         m_MPBar.maxMp = param2;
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
      
      public function updateShield(param1:int, param2:int, param3:int, param4:Number) : void
      {
         this.m_shieldBar.update(param1,param2,param3,param4);
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_shieldBar)
         {
            this.m_shieldBar.refresh(param1);
         }
      }
   }
}

