package newFunc.worldTreasure
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.deityWeapon.DeityWeaponSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   
   public class SkillSelectPanel extends CommonWindow
   {
      
      private var m_btnSure:SimpleButton;
      
      private var m_selectVec:Vector.<SimpleButton>;
      
      private var m_skillVec:Vector.<SkillSelectGrid>;
      
      private var m_data:Array;
      
      private var m_selectSkillId:int;
      
      private var m_skillList:Array = [];
      
      public var selectIndex:int;
      
      private var m_curPid:int;
      
      private var m_curName:String;
      
      private var m_txtName:F_label;
      
      public function SkillSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:SkillSelectGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 150;
         m_mainView.y = 18;
         m_txtName = new F_label(m_mainView["fla_mcPlayerName"]);
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSureClick);
         m_skillVec = new Vector.<SkillSelectGrid>();
         _loc2_ = 1;
         while(_loc2_ < 7)
         {
            _loc1_ = new SkillSelectGrid(_loc2_,m_mainView["fla_mcSkill" + _loc2_]);
            m_skillVec.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onSureClick(param1:MouseEvent) : void
      {
         if(this.m_selectSkillId == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前还没有选择");
            return;
         }
         DeityWeaponSend.sendSelectSkill(this.m_selectSkillId,m_curPid);
      }
      
      public function update(param1:Array = null, param2:int = 0, param3:String = "") : void
      {
         var _loc4_:int = 0;
         if(param2 != 0)
         {
            m_curPid = param2;
            m_curName = param3;
         }
         if(param1)
         {
            m_skillList = param1;
         }
         if(m_mainView)
         {
            _loc4_ = 0;
            while(_loc4_ < m_skillList.length)
            {
               m_skillVec[_loc4_].setData(m_skillList[_loc4_]);
               _loc4_++;
            }
            m_txtName.text = "为【" + m_curName + "】选择技能";
         }
      }
      
      public function selectSkill(param1:int) : void
      {
         var _loc2_:int = 0;
         m_selectSkillId = param1;
         _loc2_ = 0;
         while(_loc2_ < m_skillList.length)
         {
            m_skillVec[_loc2_].showSelect(m_selectSkillId);
            _loc2_++;
         }
      }
      
      public function selectSkillByKeyCode(param1:int) : void
      {
         var _loc2_:Array = null;
         switch(param1 - 65)
         {
            case 0:
               if(this.selectIndex == 6)
               {
                  this.selectIndex = 0;
               }
               this.selectIndex += 1;
               _loc2_ = this.m_skillList[this.selectIndex - 1];
               WorldTreasureControl.getInstance().selectSkill(_loc2_[0],this.selectIndex);
               break;
            case 9:
               onSureClick(null);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BuffSelectPanel";
         mainViewClass = "SkillSelect_Main_Panel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         this.selectIndex = 0;
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

