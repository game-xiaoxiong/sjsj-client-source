package func.kingdom.other
{
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomOpenLimitCfgData;
   import func.kingdom.data.KingdomOpenLimitCfgDataItem;
   import func.kingdom.ui.KingdomBuildingItem;
   import wx.core.UIComponent;
   
   public class OtherBuildingItem extends KingdomBuildingItem
   {
      
      public function OtherBuildingItem(param1:UIComponent, param2:int, param3:String)
      {
         super(param1,param2,param3);
         m_isMyBuilding = false;
      }
      
      override protected function update() : void
      {
      }
      
      public function setBuildingData(param1:AbsBuildingData, param2:int) : void
      {
         m_content.alpha = 1;
         this.showBaseData(param1);
         this.setFireVisible(false);
         m_mcCollect.stop();
         this.m_mcProgress.visible = false;
         m_mcProgress.stop();
         if(this.m_mcNotOpen)
         {
            this.m_mcNotOpen.visible = false;
         }
         this.m_mcCollect.visible = false;
         m_buildingId = KingdomModule.getInstance().getBuildingId(m_uiIndex,subIndex);
         var _loc3_:KingdomOpenLimitCfgDataItem = KingdomOpenLimitCfgData.getInstance().getItem(m_buildingId);
         if(_loc3_ && _loc3_.needHomeLevel > param2)
         {
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
         }
         if(m_index == 8 || m_index == 9)
         {
            m_content.visible = false;
         }
         if(m_index == 5)
         {
            switch(KingdomModule.getInstance().getSubType(m_buildingId) - 1)
            {
               case 0:
                  m_content.visible = true;
                  break;
               case 1:
                  m_content.visible = false;
                  break;
               case 2:
                  m_content.visible = false;
            }
         }
      }
      
      override protected function onClickContent() : void
      {
         switch(m_index - 101)
         {
            case 0:
               OtherKingdomModule.getInstance().donateStone();
         }
      }
      
      override public function readyToUpdate(... rest) : void
      {
         super.readyToUpdate(rest);
      }
      
      override protected function onClickCollect(param1:MouseEvent) : void
      {
      }
      
      override public function abs_update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = int(OtherKingdomModule.getInstance().getCurShowPlayer().id);
         var _loc2_:OtherKingdomData = PlayerKingdomControl.getInstance().getDataById(_loc1_);
         if(_loc2_)
         {
            _loc3_ = _loc2_.getBuildingData(1).level;
            setBuildingData(_loc2_.getBuildingData(m_buildingId),_loc3_);
            changeWallEffect(_loc2_.currentWallBg);
         }
      }
      
      override public function playLevelUpMovie() : Boolean
      {
         return false;
      }
   }
}

