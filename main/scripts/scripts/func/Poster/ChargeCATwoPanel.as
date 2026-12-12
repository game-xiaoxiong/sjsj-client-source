package func.Poster
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.soulWalked.SoulSelectGrid;
   import net.protocol.charge.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class ChargeCATwoPanel extends CommonWindow
   {
      
      public static var selectSlotId:int;
      
      private var m_btnReward:F_button;
      
      private var m_slotList:Vector.<SoulSelectGrid>;
      
      private var m_curSlot:SoulSelectGrid;
      
      private var _slot:SoulSelectGrid;
      
      public function ChargeCATwoPanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         hasMask = true;
         m_barType = 2;
         resourceName = "FirstRecharge";
         mainViewClass = "SJ_FirstRecharge_Mc_Two";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 350;
         m_mainView.y = 134;
         m_btnReward = new F_button(m_mainView["fla_btnReward"] as SimpleButton);
         m_btnReward.addEventListener("click",onReward);
         m_slotList = new Vector.<SoulSelectGrid>();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = "fla_mcSoulSlot" + _loc2_;
            m_curSlot = new SoulSelectGrid(m_mainView[_loc1_]);
            m_curSlot.m_slotId = _loc2_;
            m_curSlot.addEventListener("click",onSlotClickHandler);
            m_slotList.push(m_curSlot);
            _loc2_++;
         }
         update();
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         if(param1)
         {
            _slot = param1.currentTarget as SoulSelectGrid;
         }
         else
         {
            _slot = m_slotList[0] as SoulSelectGrid;
         }
         if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
         m_curSlot = _slot;
         m_curSlot.selected = true;
         selectSlotId = m_curSlot.getData().itemId;
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         if(m_curSlot.selected == true)
         {
            Send.sendGetChargeGift(FirstRechargeControl.getInstance().charge_show_tpye,selectSlotId);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未选中武魂");
         }
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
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
      
      public function update() : void
      {
         var _loc2_:SoulSelectGrid = null;
         var _loc4_:int = 0;
         var _loc3_:int = FirstRechargeControl.getInstance().charge_show_tpye;
         var _loc1_:ChargeACData = FirstRechargeControl.getInstance().getRewardDataByIndex(_loc3_);
         var _loc5_:Array = _loc1_.soulIDTwo;
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc2_ = m_slotList[_loc4_];
            updateSoul(_loc5_[0][_loc4_],_loc2_);
            _loc4_++;
         }
         updateStatus();
      }
      
      private function updateSoul(param1:int, param2:SoulSelectGrid) : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc4_)
         {
            _loc3_ = new SoulSlotData();
            _loc3_.itemId = _loc4_.id;
            _loc3_.ball = _loc4_;
            param2.update(_loc3_);
         }
      }
      
      public function updateStatus() : void
      {
         switch(FirstRechargeControl.getInstance().status - 1)
         {
            case 0:
               m_btnReward.visible = true;
               break;
            case 1:
               m_btnReward.enabled = true;
               m_btnReward.visible = true;
               break;
            case 2:
               m_btnReward.enabled = false;
               m_btnReward.visible = true;
         }
      }
   }
}

