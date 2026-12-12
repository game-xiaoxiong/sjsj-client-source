package control.SoulChoice
{
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class SoulChoicePanel extends CommonWindow
   {
      
      public static var selectSlotId:int = 1;
      
      private var m_btnClose:F_button;
      
      private var m_btnUpChange:F_button;
      
      private var m_btnDownChange:F_button;
      
      private var m_btnSure:F_button;
      
      private var m_slotList:Vector.<SoulChoiceGrid>;
      
      private var m_curSlot:SoulChoiceGrid;
      
      private var _slot:SoulChoiceGrid;
      
      private var m_prop:PropBaseData;
      
      private var _slotData:SoulSlotData;
      
      public function SoulChoicePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = new F_button(m_mainView["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnDownChange = new F_button(m_mainView["fla_btnDownChange"] as SimpleButton);
         m_btnDownChange.addEventListener("click",onBtnDownChangeClicked);
         m_btnUpChange = new F_button(m_mainView["fla_btnUpChange"] as SimpleButton);
         m_btnUpChange.addEventListener("click",onBtnUpChangeClicked);
         m_btnSure = new F_button(m_mainView["fla_btnSure"] as SimpleButton);
         m_btnSure.addEventListener("click",onBtnUpChangeClicked);
         m_slotList = new Vector.<SoulChoiceGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc1_ = "fla_mcSoulSlot" + _loc2_;
            m_curSlot = new SoulChoiceGrid(m_mainView["fla_mcSoulView"][_loc1_]);
            m_curSlot.m_slotId = _loc2_;
            m_curSlot.addEventListener("click",onSlotClickHandler);
            m_slotList.push(m_curSlot);
            _loc2_++;
         }
         refresh();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulChoicePanel";
         mainViewClass = "SJ_SoulChoicePanel";
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         if(param1)
         {
            _slot = param1.currentTarget as SoulChoiceGrid;
         }
         else
         {
            _slot = m_slotList[0] as SoulChoiceGrid;
         }
         if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
         m_curSlot = _slot;
         m_curSlot.selected = true;
         selectSlotId = m_curSlot.m_slotId;
         _slotData = SoulModel.getInstance().getSoul(selectSlotId);
      }
      
      private function onBtnUpChangeClicked(param1:MouseEvent) : void
      {
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc3_:String = null;
         _loc3_ = null;
         _loc3_ = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(_slotData == null)
         {
            PromptControl.getInstance().autoDestroyText("未选中");
            return;
         }
         if(SoulChoiceControl.getInstance().soulChoiceType == 4)
         {
            if(this._slotData.itemId != 10203)
            {
               PromptControl.getInstance().autoDestroyText("所选武魂不能使用该道具");
               return;
            }
            if(this._slotData.ball.activeDoubleShape == 1)
            {
               PromptControl.getInstance().autoDestroyText("该武魂已激活双形态");
               return;
            }
            this.onOk();
         }
         else if(SoulChoiceControl.getInstance().soulChoiceType == 5)
         {
            this.onOk();
         }
         else if(SoulChoiceControl.getInstance().soulChoiceType == 6)
         {
            if(this._slotData.itemId == 10096 || this._slotData.itemId == 10059 || this._slotData.itemId == 10060)
            {
               PromptControl.getInstance().autoDestroyText("所选武魂不能使用该道具");
               return;
            }
            if(this._slotData.ball.maskId > 0)
            {
               PromptControl.getInstance().autoDestroyText("所选武魂已使用过该道具");
               return;
            }
            this.onOk();
         }
         else if(_slotData.ball.soulBallLv == 100)
         {
            _loc4_ = new PromptMsgCanCallBack("当前选中武魂已满级，无法升级","系统提示",1);
            _loc4_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
         else
         {
            if(SoulChoiceControl.getInstance().soulChoiceType < 3)
            {
               _loc3_ = "你确定要使用升级丹将 <font color=\'#6633FF\'>" + _slotData.ball.soulBallLv + "</font>" + "级的" + "<font color=\'#ff0000\'>" + _slotData.ball.name + "</font>" + "上升一级吗？";
            }
            else if(SoulChoiceControl.getInstance().soulChoiceType == 12)
            {
               _loc3_ = "你确定要使用5级升级丹将 <font color=\'#6633FF\'>" + _slotData.ball.soulBallLv + "</font>" + "级的" + "<font color=\'#ff0000\'>" + _slotData.ball.name + "</font>" + "上升5级吗？";
            }
            else
            {
               _loc3_ = "你确定要使用幸运升级丹将 <font color=\'#6633FF\'>" + _slotData.ball.soulBallLv + "</font>" + "级的" + "<font color=\'#ff0000\'>" + _slotData.ball.name + "</font>" + "随机上升1~5级吗？";
            }
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",2,onOk);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
         m_curSlot.selected = false;
         _slotData = null;
      }
      
      private function onBtnDownChangeClicked(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc5_:PromptMsgCanCallBack = null;
         _loc5_ = null;
         var _loc4_:PromptMsgCanCallBack = null;
         if(_slotData == null)
         {
            PromptControl.getInstance().autoDestroyText("未选中");
            return;
         }
         if(SoulChoiceControl.getInstance().soulChoiceType == 1)
         {
            if(_slotData.ball.soulRebirth == 0)
            {
               if(_slotData.ball.soulBallLv < 60 && _slotData.ball.soulBallLv > 50)
               {
                  if(_slotData.ball.soulBallLv > 1)
                  {
                     _loc3_ = "你确定要使用降魂秘卷将 <font color=\'#6633FF\'>" + _slotData.ball.soulBallLv + "</font>" + "级的" + "<font color=\'#ff0000\'>" + _slotData.ball.name + "</font>" + "下降一级吗？";
                     _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",2,onOk);
                     _loc2_.yesLabel = "确定";
                     _loc2_.noLabel = "取消";
                     PromptWindowControl.getInstance().prompt(_loc2_);
                  }
                  else
                  {
                     _loc5_ = new PromptMsgCanCallBack("当前选中武魂已是最低等级无法降级，请将武魂升级后再使用降魂秘卷","系统提示",1);
                     _loc5_.yesLabel = "我知道了";
                     PromptWindowControl.getInstance().prompt(_loc5_);
                  }
               }
               else
               {
                  _loc5_ = new PromptMsgCanCallBack("当前选中武魂等级不在50~60级之间，<font color=\'#ff0000\'>无法降级</font>","系统提示",1);
                  _loc5_.yesLabel = "我知道了";
                  PromptWindowControl.getInstance().prompt(_loc5_);
               }
            }
            else
            {
               _loc4_ = new PromptMsgCanCallBack("当前选中武魂是转生武魂<font color=\'#ff0000\'>无法降级</font>","系统提示",1);
               _loc4_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc4_);
            }
         }
         else
         {
            Send.useSoulChoose(SoulChoiceControl.getInstance().item,selectSlotId,0);
         }
      }
      
      private function closeClickOK() : void
      {
         super.windowClose();
      }
      
      private function onOk() : void
      {
         Send.useSoulChoose(SoulChoiceControl.getInstance().item,selectSlotId,0);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      public function refresh() : void
      {
         var _loc1_:SoulChoiceGrid = null;
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = 0;
         if(SoulChoiceControl.getInstance().soulChoiceType > 1)
         {
            m_btnUpChange.visible = true;
            m_btnDownChange.visible = false;
         }
         else
         {
            m_btnUpChange.visible = false;
            m_btnDownChange.visible = true;
         }
         this.m_btnSure.visible = SoulChoiceControl.getInstance().soulChoiceType == 4 || SoulChoiceControl.getInstance().soulChoiceType == 5 || SoulChoiceControl.getInstance().soulChoiceType == 6;
         if(SoulChoiceControl.getInstance().soulChoiceType == 4 || SoulChoiceControl.getInstance().soulChoiceType == 5 || SoulChoiceControl.getInstance().soulChoiceType == 6)
         {
            m_btnUpChange.visible = false;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_slotList[_loc2_];
            _loc3_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
            if(_loc3_ && _loc3_.ball)
            {
               _loc1_.enabled = true;
               _loc1_.update(_loc3_);
            }
            else
            {
               _loc1_.enabled = false;
               _loc1_.clear();
            }
            _loc2_++;
         }
      }
   }
}

