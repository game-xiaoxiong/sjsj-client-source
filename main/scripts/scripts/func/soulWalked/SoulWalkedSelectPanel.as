package func.soulWalked
{
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soulWalked.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SoulWalkedSelectPanel extends CommonWindow
   {
      
      public static var COST_GOLD:Array = [0,398,888];
      
      private static var PLAN_NAME:Array = ["白银","黄金","钻石"];
      
      public static var SOUL_LIST:Array = [[10068],[10154,0,10075],[10045,0,10027]];
      
      private static var CARD_LIST:Array = [23006,23007];
      
      private var m_btnClose:F_button;
      
      private var m_btnSelect:F_button;
      
      private var m_slotList:Vector.<SoulSelectGrid>;
      
      private var m_curSlot:SoulSelectGrid;
      
      private var m_txtCost:F_label;
      
      public var selectSlotId:int;
      
      private var m_mcCost:MovieClip;
      
      public var activeIndex:int = 0;
      
      private var m_txtTitle:F_label;
      
      private var m_gridCard:F_absGrid;
      
      private var _slot:SoulSelectGrid;
      
      public function SoulWalkedSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         this.x = -32;
         this.y = -35;
         m_btnClose = new F_button(m_mainView["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnSelect = new F_button(m_mainView["fla_btnSelect"] as SimpleButton);
         m_btnSelect.addEventListener("click",onBtnSelectClicked);
         m_mcCost = m_mainView["fla_mcCost"] as MovieClip;
         m_mcCost.gotoAndStop(1);
         m_slotList = new Vector.<SoulSelectGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = "fla_mcSoulSlot" + _loc2_;
            m_curSlot = new SoulSelectGrid(m_mainView["fla_mcSoulView"][_loc1_]);
            m_curSlot.addEventListener("click",onSlotClickHandler);
            m_slotList.push(m_curSlot);
            _loc2_++;
         }
         m_txtTitle = new F_label(m_mainView["fla_txtTitle"]);
         m_gridCard = new F_absGrid(0,m_mainView["fla_GridCard"]);
         m_gridCard.visible = false;
         refresh();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulWalkedSelectPanel";
         mainViewClass = "SJ_SoulWalkedSelectPanel";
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
         trace(selectSlotId);
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function onBtnSelectClicked(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(selectSlotId == 0 && SoulWalkedControl.getInstance().planId < 6)
         {
            PromptControl.getInstance().autoDestroyText("请先选择武魂");
            return;
         }
         if(this.activeIndex > 1)
         {
            if(MoneyControl.getInstance().gold < COST_GOLD[this.activeIndex - 1])
            {
               PromptControl.getInstance().autoDestroyText("元宝不足");
               return;
            }
            _loc3_ = "确定使用" + COST_GOLD[this.activeIndex - 1] + "元宝开启" + PLAN_NAME[this.activeIndex - 1] + "保送计划吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            _loc2_.yesCallBack = doPlan;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            doPlan();
         }
      }
      
      private function doPlan() : void
      {
         if(SoulWalkedControl.getInstance().planId >= 6)
         {
            Send.sendSoulWalkedSelect(activeIndex,0);
         }
         else
         {
            Send.sendSoulWalkedSelect(activeIndex,selectSlotId);
         }
      }
      
      private function closeClickOK() : void
      {
         super.windowClose();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      public function refresh() : void
      {
         var _loc1_:SoulSelectGrid = null;
         var _loc3_:int = 0;
         var _loc2_:PropBaseData = null;
         var _loc5_:Array = null;
         selectSlotId = 0;
         var _loc4_:Array = SoulWalkedControl.getInstance().soulList[SoulWalkedControl.getInstance().planId];
         if(SoulWalkedControl.getInstance().planId >= 6)
         {
            m_slotList[0].visible = false;
            m_slotList[1].visible = false;
            m_slotList[2].visible = false;
            m_txtTitle.text = "购买" + PLAN_NAME[this.activeIndex - 1] + "保送卡开启" + PLAN_NAME[this.activeIndex - 1] + "保送计划";
            _loc2_ = GameData.g_propList.getProp(CARD_LIST[this.activeIndex - 2]);
            m_gridCard.visible = true;
            m_gridCard.addOrUpdateIcon(_loc2_);
         }
         else
         {
            _loc5_ = (_loc4_[this.activeIndex - 1] as String).split(",");
            if(this.activeIndex == 1)
            {
               m_slotList[0].visible = false;
               m_slotList[1].visible = true;
               m_slotList[2].visible = false;
               updateSoul(_loc5_[0],m_slotList[1]);
            }
            else
            {
               _loc3_ = 0;
               while(_loc3_ < 3)
               {
                  _loc1_ = m_slotList[_loc3_];
                  _loc1_.selected = false;
                  _loc1_.visible = true;
                  m_slotList[1].visible = false;
                  if(_loc3_ > 0)
                  {
                     updateSoul(_loc5_[1],_loc1_);
                  }
                  else
                  {
                     updateSoul(_loc5_[_loc3_],_loc1_);
                  }
                  _loc3_++;
               }
            }
            m_txtTitle.text = "请选择一个保送优+武魂";
            m_gridCard.visible = false;
         }
         m_mcCost.gotoAndStop(this.activeIndex);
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
   }
}

