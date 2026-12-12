package func.kingdom.ui.building
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.StorageBuildingData;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class BuildingPanelStorage extends BaseBuildingPanel
   {
      
      private var m_textNextStorage:F_label;
      
      private var m_textFood:F_label;
      
      private var m_textStone:F_label;
      
      private var m_textBarrackStone:F_label;
      
      private var m_storageProgress:F_progressBar;
      
      private var m_textStorage:F_label;
      
      public function BuildingPanelStorage(param1:MovieClip = null)
      {
         super(4,param1);
      }
      
      override protected function initName() : void
      {
         super.initName();
         m_textNextStorage = new F_label(m_mainView["fla_textNextStorage"] as TextField);
         m_textFood = new F_label(m_mainView["fla_textFood"] as TextField);
         m_textStone = new F_label(m_mainView["fla_textStone"] as TextField);
         m_textBarrackStone = new F_label(m_mainView["fla_textBarrackStone"] as TextField);
         m_storageProgress = new F_progressBar(m_mainView["fla_mcStorageProgress"] as MovieClip);
         m_textStorage = new F_label(m_mainView["fla_textStorage"] as TextField);
      }
      
      override public function update(param1:int = 0) : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         super.update(param1);
         var _loc5_:int = KingdomDataControl.getInstance().getResNumByType(34);
         var _loc3_:int = KingdomDataControl.getInstance().getResNumByType(33);
         var _loc4_:int = KingdomDataControl.getInstance().getResNumByType(36);
         m_textFood.text = _loc5_.toString();
         m_textStone.text = _loc3_.toString();
         m_textBarrackStone.text = _loc4_.toString();
         var _loc6_:StorageBuildingData = KingdomDataControl.getInstance().getBuildingData(4) as StorageBuildingData;
         m_textStorage.text = _loc3_ + _loc5_ + _loc4_ + "/" + _loc6_.currentStorage;
         this.m_storageProgress.maxValue = _loc6_.currentStorage;
         this.m_storageProgress.nowValue = _loc3_ + _loc5_ + _loc4_;
         var _loc2_:StorageBuildingData = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId) as StorageBuildingData;
         if(_loc2_.level < 25)
         {
            m_textNextStorage.text = KingdomDataControl.getInstance().getStorageByLevel(_loc2_.level + 1).toString();
         }
         else
         {
            m_textNextStorage.text = "已满级";
         }
      }
   }
}

