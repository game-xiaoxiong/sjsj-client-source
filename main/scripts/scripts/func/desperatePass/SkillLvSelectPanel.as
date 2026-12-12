package func.desperatePass
{
   import control.data.DataSkillControl;
   import control.room.RoomControl;
   import data.AbsIconData;
   import data.BuffData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class SkillLvSelectPanel extends CommonWindow
   {
      
      private var m_buffVec:Vector.<SkillLvCardItem>;
      
      private var m_mcSkillLvVec:Vector.<MovieClip>;
      
      private var m_mcBuffLvVec:Vector.<MovieClip>;
      
      private var m_gridSkillLvVec:Vector.<F_absGrid>;
      
      private var m_gridBuffLvVec:Vector.<F_absGrid>;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var m_btnSure:SimpleButton;
      
      private var selectIndex:int = 0;
      
      private var m_list:Array = [];
      
      private var m_mySkillList:Array = [];
      
      private var m_myBuffList:Array = [];
      
      private var frame:int;
      
      public function SkillLvSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_buffVec = new Vector.<SkillLvCardItem>();
         m_mcSkillLvVec = new Vector.<MovieClip>();
         m_mcBuffLvVec = new Vector.<MovieClip>();
         m_gridSkillLvVec = new Vector.<F_absGrid>();
         m_gridBuffLvVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_buffVec.push(new SkillLvCardItem(m_mainView["fla_mcItem" + _loc1_],_loc1_ + 1));
            m_mcSkillLvVec.push(m_mainView["fla_mcSkillLv" + _loc1_]);
            m_mcSkillLvVec[_loc1_].visible = false;
            m_mcBuffLvVec.push(m_mainView["fla_mcBuffLv" + _loc1_]);
            m_mcBuffLvVec[_loc1_].visible = false;
            m_gridSkillLvVec.push(new F_absGrid(0,m_mainView["fla_gridSkill" + _loc1_]));
            m_gridBuffLvVec.push(new F_absGrid(0,m_mainView["fla_gridBuff" + _loc1_]));
            _loc1_++;
         }
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcProgress.stop();
         m_mcPercentage = m_mcProgress["fla_mcPercentage"] as TextField;
         m_mcPercentage.text = "0/3";
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:SkillData = null;
         var _loc1_:AbsIconData = null;
         var _loc9_:TextField = null;
         _loc9_ = null;
         var _loc7_:int = 0;
         var _loc3_:BuffData = null;
         _loc1_ = null;
         _loc9_ = null;
         _loc9_ = null;
         if(m_mainView)
         {
            this.frame = DesperatePassControl.getInstance().frame;
            this.selectIndex = DesperatePassControl.getInstance().m_selectSkillIndex;
            m_list = DesperatePassControl.getInstance().m_cardList;
            if(m_list.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < m_list.length)
               {
                  m_buffVec[_loc5_].setData(m_list[_loc5_]);
                  _loc5_++;
               }
            }
            _loc2_ = RoomControl.getInstance().stateData.playerCount;
            _loc4_ = DesperatePassControl.getInstance().m_selectedPeopleNum;
            m_mcPercentage.text = _loc4_ + "/" + _loc2_;
            this.updateCardSelectEff();
            m_mySkillList = DesperatePassControl.getInstance().m_mySkillList;
            m_myBuffList = DesperatePassControl.getInstance().m_myBuffList;
            if(m_mySkillList.length > 0)
            {
               _loc6_ = 0;
               while(_loc6_ < m_mySkillList.length)
               {
                  _loc8_ = DataSkillControl.getInstance().readSimpleSkill(m_mySkillList[_loc6_]);
                  if(_loc8_ != null)
                  {
                     _loc1_ = new AbsIconData();
                     _loc1_.icon = _loc8_.icon;
                     m_gridSkillLvVec[_loc6_].addOrUpdateIcon(_loc1_);
                     m_mcSkillLvVec[_loc6_].visible = true;
                     _loc9_ = m_mcSkillLvVec[_loc6_]["fla_txtLv"] as TextField;
                     _loc9_.text = m_mySkillList[_loc6_] % 10;
                  }
                  else
                  {
                     m_gridSkillLvVec[_loc6_].addOrUpdateIcon(null);
                     _loc9_ = m_mcSkillLvVec[_loc6_]["fla_txtLv"] as TextField;
                     _loc9_.text = "";
                  }
                  _loc6_++;
               }
            }
            if(m_myBuffList.length > 0)
            {
               _loc7_ = 0;
               while(_loc7_ < m_myBuffList.length)
               {
                  _loc3_ = DataSkillControl.getInstance().readBuffCFG(m_myBuffList[_loc7_]);
                  if(_loc3_ != null)
                  {
                     _loc1_ = new AbsIconData();
                     _loc1_.icon = _loc3_.icon;
                     m_gridBuffLvVec[_loc7_].addOrUpdateIcon(_loc1_);
                     m_mcBuffLvVec[_loc7_].visible = true;
                     _loc9_ = m_mcBuffLvVec[_loc7_]["fla_txtLv"] as TextField;
                     _loc9_.text = m_myBuffList[_loc7_] % 10;
                  }
                  else
                  {
                     m_gridBuffLvVec[_loc7_].addOrUpdateIcon(null);
                     _loc9_ = m_mcBuffLvVec[_loc7_]["fla_txtLv"] as TextField;
                     _loc9_.text = "";
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      public function updateProgress(param1:int) : void
      {
         if(m_mcProgress)
         {
            m_mcProgress.gotoAndStop(param1);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DesperatePassPanel";
         mainViewClass = "SJ_DesperatePass_SkillSelect";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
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
      
      public function selectSkillLvByKeyCode(param1:int) : void
      {
         var code:int = param1;
         var onSureClick:* = function():void
         {
            DesperatePassSend.requestSelectSkillOrBuff(selectIndex);
         };
         switch(code - 65)
         {
            case 0:
               if(this.selectIndex == 3)
               {
                  this.selectIndex = 0;
               }
               this.selectIndex += 1;
               this.updateCardSelectEff();
               DesperatePassControl.getInstance().setSkillIndex(selectIndex);
               break;
            case 11:
               onSureClick();
         }
      }
      
      private function updateCardSelectEff() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_list.length)
         {
            m_buffVec[_loc1_].setCardSelectEff(this.selectIndex);
            _loc1_++;
         }
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         DesperatePassSend.requestSelectSkillOrBuff(selectIndex);
      }
   }
}

