package ui.social.relation
{
   import control.ui.SocialControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.masterApprentice.MasterApprenticeSend;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   
   public final class SocialRelationPanel extends CommonWindow
   {
      
      private var m_txtName:F_label;
      
      private var m_mcSet:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_vecRole:Vector.<RelationRoleGrid>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectedIndex:int;
      
      private var m_data:RelationData;
      
      private var m_mcSetMark:MovieClip;
      
      private var m_btnHide:SimpleButton;
      
      private var m_btnShow:SimpleButton;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcSelected:MovieClip;
      
      private var m_btnMark3:SimpleButton;
      
      private var m_btnMark4:SimpleButton;
      
      private var m_btnMark5:SimpleButton;
      
      public function SocialRelationPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initUI();
         showPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Friend_Res";
         mainViewClass = "SJ_SocialRelation_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      protected function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:RelationRoleGrid = null;
         _loc1_ = 0;
         var _loc2_:int = 0;
         m_mainView.x = 43;
         m_mainView.y = 15;
         this.m_mcSet = m_mainView["fla_mcSetting"];
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcSet["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 2;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         this.m_mcHead = m_mainView["fla_mcHead"];
         this.m_mcHead.gotoAndStop(1);
         this.m_txtName = new F_label(m_mainView["fla_txtName"]);
         this.m_vecRole = new Vector.<RelationRoleGrid>();
         _loc1_ = 1;
         while(_loc1_ < 6)
         {
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               if(m_mainView["fla_mcRole" + _loc1_ + _loc2_])
               {
                  _loc3_ = new RelationRoleGrid(m_mainView["fla_mcRole" + _loc1_ + _loc2_],_loc1_,_loc2_);
                  if(_loc3_)
                  {
                     this.m_vecRole.push(_loc3_);
                  }
               }
               _loc2_++;
            }
            _loc1_++;
         }
         m_mcSetMark = m_mainView["fla_mcSetMark"];
         m_mcSelected = m_mcSetMark["fla_mcMark"];
         m_mcSelect = m_mcSetMark["fla_mcSelectMark"];
         this.m_mcSetMark.visible = false;
         m_btnHide = m_mcSetMark["fla_btnHide"];
         m_btnHide.addEventListener("click",hideClick);
         m_btnShow = m_mcSetMark["fla_btnShow"];
         m_btnShow.addEventListener("click",showClick);
         m_btnMark3 = m_mcSelect["fla_btnMark3"];
         m_btnMark3.addEventListener("click",selectMark3Click);
         m_btnMark4 = m_mcSelect["fla_btnMark4"];
         m_btnMark4.addEventListener("click",selectMark4Click);
         m_btnMark5 = m_mcSelect["fla_btnMark5"];
         m_btnMark5.addEventListener("click",selectMark5Click);
      }
      
      private function hideClick(param1:MouseEvent) : void
      {
         this.m_mcSelect.visible = false;
         this.m_btnHide.visible = false;
         this.m_btnShow.visible = true;
      }
      
      private function showClick(param1:MouseEvent) : void
      {
         this.m_mcSelect.visible = true;
         this.m_btnHide.visible = true;
         this.m_btnShow.visible = false;
      }
      
      private function selectMark3Click(param1:MouseEvent) : void
      {
         MasterApprenticeSend.sendSetPriorMark(3);
      }
      
      private function selectMark4Click(param1:MouseEvent) : void
      {
         MasterApprenticeSend.sendSetPriorMark(4);
      }
      
      private function selectMark5Click(param1:MouseEvent) : void
      {
         MasterApprenticeSend.sendSetPriorMark(5);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.target.lastChangeIndex);
         var _loc3_:int = 0;
         if(_loc2_ == 1)
         {
            if(this.m_data.allowFriend == 1)
            {
               _loc3_ = 0;
            }
            else
            {
               _loc3_ = 1;
            }
         }
         else if(this.m_data.allowStarnger == 1)
         {
            _loc3_ = 0;
         }
         else
         {
            _loc3_ = 1;
         }
         MasterApprenticeSend.sendRelationSetting(_loc3_,_loc2_);
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = 466;
         measuredWidth = 255;
      }
      
      override public function show() : void
      {
         super.show();
         showPanel();
      }
      
      private function showPanel() : void
      {
         var _loc2_:RelationRoleGrid = null;
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            m_data = SocialControl.getInstance().relationData;
            this.m_txtName.text = m_data.name + "的关系谱";
            this.m_mcHead.gotoAndStop(m_data.sex + 1);
            m_checkboxGroup.cleanSelected();
            if(m_data.allowFriend == 1)
            {
               m_checkboxGroup.selectItem(1);
            }
            if(m_data.allowStarnger == 1)
            {
               m_checkboxGroup.selectItem(2);
            }
            _loc1_ = 0;
            while(_loc1_ < this.m_vecRole.length)
            {
               _loc2_ = this.m_vecRole[_loc1_];
               _loc2_.update(m_data.list);
               _loc1_++;
            }
            this.m_mcSet.visible = m_data.id == GameData.me.id;
            this.m_mcSetMark.visible = this.m_data.id == GameData.me.id;
            updatePriorShowMark();
         }
      }
      
      public function updatePriorShowMark() : void
      {
         this.m_mcSelect.visible = false;
         this.m_mcSelected.visible = this.m_data.priorMark > 0;
         this.m_mcSelected.gotoAndStop(this.m_data.priorMark - 2);
         this.m_btnShow.visible = true;
         this.m_btnHide.visible = false;
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

