package ui.social.relation
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.IroleData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.BackpackControl;
   import ui.commonComponent.CommonWindow;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class FriendRelationApplyPanel extends CommonWindow
   {
      
      private static const ITEM_ID:Array = [22323,22324,22325];
      
      private static const RELATION_STR:Array = ["","恋人","结拜","挚友"];
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_tabIndex:int = 0;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_countVec:Vector.<F_label>;
      
      private var m_txtTab1:F_label;
      
      private var m_txtTab2:F_label;
      
      private var m_txtTab3:F_label;
      
      private var m_relationData:RelationData;
      
      private var m_btnApply:SimpleButton;
      
      public var roleData:IroleData;
      
      private var m_relation:int;
      
      public function FriendRelationApplyPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc4_:F_label = null;
         _loc2_ = 0;
         super.abs_initChildrenName();
         m_mainView.y = 215;
         m_mainView.x = -45;
         m_btnApply = m_mainView["fla_btnApply"];
         m_btnApply.addEventListener("click",applyClick);
         m_txtTab1 = new F_label(m_mainView["fla_txtTab1"]);
         m_txtTab2 = new F_label(m_mainView["fla_txtTab2"]);
         m_txtTab3 = new F_label(m_mainView["fla_txtTab3"]);
         m_gridVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            _loc4_ = new F_label(m_mainView["fla_txtCount" + _loc2_]);
            _loc4_.visible = false;
            _loc3_ = new F_absGrid(_loc2_ - 1,m_mainView["fla_mcItem" + (_loc2_ - 1)]);
            m_gridVec.push(_loc3_);
            _loc1_ = GameData.g_propList.getProp(ITEM_ID[_loc2_ - 1]);
            _loc3_.addOrUpdateIcon(_loc1_);
            _loc2_++;
         }
         m_vecTabBtn = new Vector.<F_button>();
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_btnTab" + _loc2_]));
            m_vecTabBtn[_loc2_ - 1].index = _loc2_;
            m_vecTabBtn[_loc2_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc2_++;
         }
         this.switchTab(0);
      }
      
      private function applyClick(param1:MouseEvent) : void
      {
         switch(this.m_tabIndex)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("未选择建立关系");
               return;
            case 1:
               if(this.m_relationData.getRelationCount(3) >= 1)
               {
                  PromptControl.getInstance().autoDestroyText("恋人关系人数已达上限");
                  return;
               }
               m_relation = 3;
               break;
            case 2:
               if(this.m_relationData.getRelationCount(5) >= 3)
               {
                  PromptControl.getInstance().autoDestroyText("结拜关系人数已达上限");
                  return;
               }
               m_relation = 5;
               break;
            case 3:
               if(this.m_relationData.getRelationCount(4) >= 5)
               {
                  PromptControl.getInstance().autoDestroyText("挚友关系人数已达上限");
                  return;
               }
               m_relation = 4;
         }
         var _loc2_:PropBaseData = GameData.g_propList.getProp(ITEM_ID[this.m_tabIndex - 1]);
         var _loc4_:int = DataBackpackControl.getInstance().getCountBySubType(_loc2_.itemId);
         if(_loc4_ == 0)
         {
            BackpackControl.getInstance().showAlert(_loc2_.itemId);
            return;
         }
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否确认要消耗1个" + _loc2_.name + "道具和玩家【" + this.roleData.name + "】建立" + RELATION_STR[this.m_tabIndex] + "关系？","提示",3);
         _loc3_.yesLabel = "确定";
         _loc3_.yesCallBack = doApplyRelation;
         _loc3_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doApplyRelation() : void
      {
         MasterApprenticeSend.sendRelationApply(this.roleData.id,this.m_relation);
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(this.m_mainView)
         {
            for each(var _loc2_:F_button in m_vecTabBtn)
            {
               _loc2_.selected = false;
            }
            if(this.m_tabIndex != param1)
            {
               this.m_tabIndex = param1;
            }
            if(this.m_tabIndex > 0)
            {
               m_vecTabBtn[this.m_tabIndex - 1].selected = true;
            }
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         m_relationData = SocialControl.getInstance().relationData;
         _loc1_ = 0;
         while(_loc1_ < this.m_gridVec.length)
         {
            _loc2_ = m_gridVec[_loc1_].Icon.absIconData as PropBaseData;
            if(_loc2_)
            {
               _loc2_.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(ITEM_ID[_loc1_]);
               m_gridVec[_loc1_].addOrUpdateIcon(_loc2_);
               if(_loc2_.curHeapNum > 0)
               {
                  m_gridVec[_loc1_].content.filters = null;
               }
               else
               {
                  m_gridVec[_loc1_].content.filters = ColorTool.FILTER_GREY_COLOR;
               }
            }
            _loc1_++;
         }
         this.m_txtTab1.text = m_relationData.getRelationCount(3) + "/1";
         this.m_txtTab2.text = m_relationData.getRelationCount(5) + "/3";
         this.m_txtTab3.text = m_relationData.getRelationCount(4) + "/5";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Friend_Res";
         mainViewClass = "SJ_FriendApplyReation_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_tabIndex = 0;
         this.m_relation = 0;
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.switchTab(0);
      }
   }
}

