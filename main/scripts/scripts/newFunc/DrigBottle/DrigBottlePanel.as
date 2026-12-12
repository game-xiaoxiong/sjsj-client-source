package newFunc.DrigBottle
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class DrigBottlePanel extends CommonWindow
   {
      
      private var m_txtDescribe:TextField;
      
      private var m_btnGet:SimpleButton;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mapId:int;
      
      private var m_position:int;
      
      private var m_propId:int;
      
      private var m_rewardId:int;
      
      private var m_rewardNums:int;
      
      public function DrigBottlePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_gridReward = new F_absGrid(0,m_mainView["fla_gridReward"]);
         m_btnGet = m_mainView["fla_btnGet"];
         m_btnGet.addEventListener("click",onGet);
         m_txtDescribe = m_mainView["fla_txtDescribe"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DrigBottle";
         mainViewClass = "SJ_DrigBottle_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requstDrigBottleReward(m_mapId,m_position);
      }
      
      public function update() : void
      {
         var _loc1_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         m_txtDescribe.text = DrigBottleControl.getInstance().getMsgById(m_propId);
         if(m_rewardId != 0)
         {
            _loc1_ = GameData.g_propList.getProp(m_rewardId);
            _loc1_.curHeapNum = m_rewardNums;
            m_gridReward.addOrUpdateIcon(_loc1_);
         }
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         m_mapId = param1;
         m_position = param2;
         m_propId = param3;
         m_rewardId = param4;
         m_rewardNums = param5;
         this.update();
      }
   }
}

