package ui.backpack
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.MoneyControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class EnergyBuyPanel extends F_displayPlugin
   {
      
      private var m_slotList:Vector.<EnergyBuyRenderer>;
      
      private var m_mainView:MovieClip;
      
      private var m_mallList:Array = [1011,1012,1013,1014,1015];
      
      private var m_countLabel:F_label;
      
      private var m_goldLabel:F_label;
      
      private var m_quickUseBtn:F_button;
      
      public function EnergyBuyPanel(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         var _loc3_:EnergyItemRenderer = null;
         m_slotList = new Vector.<EnergyBuyRenderer>();
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = "fla_mcBuySlot" + _loc2_.toString();
            _loc3_ = new EnergyBuyRenderer(m_mainView[_loc1_]);
            m_slotList.push(_loc3_);
            _loc2_++;
         }
         m_countLabel = new F_label(m_mainView["fla_textBuyCount"]);
         m_goldLabel = new F_label(m_mainView["fla_textGold"]);
      }
      
      public function openInit() : void
      {
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemNumChanged);
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
         Global.g_LocalEvents.addEventListener("counter_energy_change",updateCounter);
         onItemNumChanged();
         updateGold();
         updateCounter();
      }
      
      private function onItemNumChanged(param1:LocalEvent = null) : void
      {
         var _loc3_:EnergyBuyRenderer = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_slotList.length)
         {
            _loc3_ = m_slotList[_loc2_];
            _loc3_.updateCurHeapNum(m_mallList[_loc2_]);
            _loc2_++;
         }
      }
      
      private function updateGold(param1:LocalEvent = null) : void
      {
         m_goldLabel.text = MoneyControl.getInstance().gold.toString();
      }
      
      private function updateCounter(param1:LocalEvent = null) : void
      {
         m_countLabel.text = staticCFG.count_EnergyBuy.toString();
      }
      
      override public function destroy() : void
      {
         var _loc1_:EnergyBuyRenderer = null;
         super.destroy();
         for each(_loc1_ in m_slotList)
         {
            _loc1_.destroy();
         }
         Global.g_LocalEvents.removeEventListener("updatePackNum",onItemNumChanged);
         Global.g_LocalEvents.removeEventListener("GOLD_CHANGED",updateGold);
         Global.g_LocalEvents.removeEventListener("counter_energy_change",updateCounter);
      }
   }
}

