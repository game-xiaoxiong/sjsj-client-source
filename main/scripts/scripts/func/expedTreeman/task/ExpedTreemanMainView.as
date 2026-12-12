package func.expedTreeman.task
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.expedTreeman.ExpedTreemanControl;
   import func.mission.MissionModule;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class ExpedTreemanMainView extends CommonWindow
   {
      
      private const HINT_POSITION:Array = [[[],[106,313],[87,160],[123,2],[319,139],[428,13],[770,44],[564,124]],[[],[77,436],[53,274],[82,139],[275,264],[393,149],[731,178],[529,361]]];
      
      private const FRAME_POSITION:Array = [0,4,21,29,42,66,100,100];
      
      private var m_selectItems:Array;
      
      private var m_treasureBoxes:Array;
      
      private var m_introduction:ExpedTreeTaskIntroduction;
      
      private var m_mcCloud:MovieClip;
      
      private var m_mcCurrentHint:MovieClip;
      
      private var m_mcOpenHint:MovieClip;
      
      private var m_txtHint:F_label;
      
      private var m_selectIndex:int = 0;
      
      private var m_lastSelectIndex:int;
      
      private var m_nowIndex:int;
      
      public function ExpedTreemanMainView()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ExpedTreeman";
         mainViewClass = "SJ_ExpedTreeman_MainView";
         this.exclusiveType = 1;
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_button = null;
         super.abs_initChildrenName();
         m_selectItems = [];
         m_treasureBoxes = [];
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            _loc1_ = new F_button(m_mainView["fla_btnPass" + _loc2_] as SimpleButton);
            _loc1_.index = _loc2_;
            m_selectItems[_loc2_] = _loc1_;
            m_treasureBoxes[_loc2_] = new ExpedTreeTreasureBox(m_mainView["fla_mcTreasureBox" + _loc2_],_loc2_);
            this.pushMovingObject(m_treasureBoxes[_loc2_].getContent);
            _loc2_++;
         }
         m_introduction = new ExpedTreeTaskIntroduction(m_mainView);
         m_mcCloud = m_mainView["fla_mcCloud"] as MovieClip;
         m_mcCloud.mouseEnabled = false;
         m_mcCloud.mouseChildren = false;
         m_mcCloud.stop();
         m_mcCurrentHint = m_mainView["fla_mcCurrentHint"] as MovieClip;
         m_mcCurrentHint.mouseEnabled = false;
         m_mcCurrentHint.mouseChildren = false;
         m_mcCurrentHint.stop();
         m_mcOpenHint = m_mainView["fla_mcOpenHint"] as MovieClip;
         m_txtHint = new F_label(m_mcOpenHint["fla_txtHint"] as TextField);
         this.selectIndex(1);
      }
      
      override protected function updateWhenShow() : void
      {
         ExpedTreemanControl.getInatance().calculateStatus(false);
         this.abs_addInit();
         this.m_nowIndex = 0;
         this.m_mcCloud.gotoAndStop(1);
         this.updateWhenMainDataChange();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         var _loc5_:Array = null;
         super.updateWhenMainDataChange();
         var _loc3_:Array = ExpedTreemanControl.getInatance().showStatusArr;
         var _loc1_:int = ExpedTreemanControl.getInatance().currentCond;
         if(_loc1_ >= 7)
         {
            m_mcCloud.visible = false;
         }
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            m_selectItems[_loc2_].enabled = _loc3_[_loc2_] >= 0;
            m_treasureBoxes[_loc2_].status = _loc3_[_loc2_];
            _loc2_++;
         }
         m_selectIndex = _loc1_ + 1;
         var _loc4_:ExpedTreeTaskData = ExpedTreemanControl.getInatance().getTaskDataByIndex(_loc1_ + 1);
         if(_loc4_ && _loc4_.shouldShow)
         {
            _loc1_++;
         }
         else
         {
            _loc4_ = ExpedTreemanControl.getInatance().getTaskDataByIndex(_loc1_);
         }
         if(_loc1_ == 0 && m_nowIndex == 0 || _loc1_ > m_nowIndex)
         {
            m_mcCloud.play();
         }
         if(_loc4_)
         {
            if(_loc3_[_loc1_] >= 0 && m_lastSelectIndex != _loc1_)
            {
               m_lastSelectIndex = _loc1_;
               this.selectIndex(_loc1_);
            }
            if(_loc4_.subTask.state == 0)
            {
               _loc5_ = HINT_POSITION[0][_loc1_];
               m_mcCurrentHint.x = _loc5_[0];
               m_mcCurrentHint.y = _loc5_[1];
               m_mcCurrentHint.visible = true;
               m_mcCurrentHint.play();
               ExpedTreemanControl.getInatance().showStory(_loc1_);
            }
            else
            {
               m_mcCurrentHint.visible = false;
               m_mcCurrentHint.stop();
            }
         }
         else
         {
            m_mcCurrentHint.visible = false;
            m_mcCurrentHint.stop();
         }
         _loc4_ = ExpedTreemanControl.getInatance().getTaskDataByIndex(_loc1_ + 1);
         if(_loc4_ && !_loc4_.shouldShow)
         {
            m_txtHint.text = _loc4_.startMonth + "月" + _loc4_.startDay + "日开启";
            _loc5_ = HINT_POSITION[1][_loc1_ + 1];
            m_mcOpenHint.x = _loc5_[0];
            m_mcOpenHint.y = _loc5_[1];
            m_mcOpenHint.visible = true;
         }
         else
         {
            m_mcOpenHint.visible = false;
         }
      }
      
      override protected function abs_addInit() : void
      {
         var _loc1_:int = 0;
         super.abs_addInit();
         m_mcCloud.addEventListener("complete",onCloudStop);
         if(m_selectIndex >= 7)
         {
            m_mcCloud.visible = false;
         }
         m_introduction.abs_addInit();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_treasureBoxes[_loc1_].abs_addInit();
            m_selectItems[_loc1_].addEventListener("click",onSelectItem);
            _loc1_++;
         }
      }
      
      override protected function abs_removeInit() : void
      {
         var _loc1_:int = 0;
         super.abs_removeInit();
         m_mcCloud.removeEventListener("complete",onCloudStop);
         m_introduction.abs_removeInit();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_treasureBoxes[_loc1_].abs_removeInit();
            m_selectItems[_loc1_].removeEventListener("click",onSelectItem);
            _loc1_++;
         }
      }
      
      private function onCloudStop(param1:Event) : void
      {
         if(m_mcCloud.currentFrame >= int(FRAME_POSITION[m_selectIndex]))
         {
            m_nowIndex = m_selectIndex > 0 ? m_selectIndex : 1;
            m_mcCloud.stop();
         }
      }
      
      private function onSelectItem(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         this.selectIndex(_loc2_.index,true);
      }
      
      public function selectIndex(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:ExpedTreeTaskData = ExpedTreemanControl.getInatance().getTaskDataByIndex(param1);
         if(_loc3_)
         {
            if(param2)
            {
               MissionModule.getInstance().missionJumpModule(_loc3_.subTask,0,false);
               this.windowClose();
            }
            if(m_selectIndex != param1)
            {
               this.selectButton(m_selectIndex,false);
               this.selectButton(m_selectIndex,true);
               m_introduction.update(_loc3_.subTask,_loc3_.passDescription);
            }
         }
      }
      
      private function selectButton(param1:int, param2:Boolean) : void
      {
         var _loc3_:F_button = m_selectItems[param1];
         if(_loc3_)
         {
            _loc3_.selected = param2;
         }
      }
   }
}

