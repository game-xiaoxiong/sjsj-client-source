package func.unifyWorld
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import net.protocol.soul.Send;
   import ui.soul.SoulControl;
   
   public class ChooseSoulModel
   {
      
      private static var m_instance:ChooseSoulModel;
      
      public function ChooseSoulModel()
      {
         super();
         if(m_instance)
         {
            throw Error("单例！");
         }
      }
      
      public static function getInstance() : ChooseSoulModel
      {
         if(!m_instance)
         {
            m_instance = new ChooseSoulModel();
         }
         return m_instance;
      }
      
      public function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().openChooseSoulPanel(addSoul);
      }
      
      public function closeSoulChoosePanel() : void
      {
         ChooseSoulPanel.getInstance().hide();
      }
      
      public function getSoulFromAllGoods() : void
      {
         var _loc1_:Array = GameData.g_goodsList.getAllItems();
         this.openChooseSoulPanel();
         ChooseSoulPanel.getInstance().resetData(_loc1_,"");
      }
      
      private function onSoulChangedBySeal(param1:LocalEvent) : void
      {
         var _loc2_:PropBaseData = DistributeArmyModule.getInstance().distributeArmyData.currentSoulData;
         SoulControl.getInstance().equipSoulBall(_loc2_);
         DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 2;
         var _loc3_:Array = GameData.g_goodsList.getAllSoulItems();
         Global.g_LocalEvents.removeEventListener("SOUL_WAS_CHANGED_BY_SEAL",onSoulChangedBySeal);
      }
      
      private function addSoul(param1:PropBaseData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum;
         trace("$$$$$$$$$$$$$$$$$$$不是3就死定了！！ " + _loc2_ + " $$$$$$$$$$$$$$$$$$$$$$$");
         if(DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum == 3)
         {
            Global.g_LocalEvents.addEventListener("SOUL_WAS_CHANGED_BY_SEAL",onSoulChangedBySeal);
            DistributeArmyModule.getInstance().distributeArmyData.currentSoulData = param1;
            _loc4_ = DistributeArmyModule.getInstance().distributeArmyData.currentSoulSlotId;
            _loc3_ = SoulModel.getInstance().getSoul(_loc4_);
            if(_loc3_ && _loc3_.ball)
            {
               Send.sendSealSoulBall(_loc4_);
               DistributeArmyModule.getInstance().distributeArmyData.flag = true;
               DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 1;
            }
            else
            {
               SoulControl.getInstance().equipSoulBall(param1);
               DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 4;
            }
            this.closeSoulChoosePanel();
         }
      }
   }
}

