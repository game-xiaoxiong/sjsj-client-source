package func.ZhouYuActivity
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.DateManage;
   
   public class ZhouYuInjectEnergyPanel extends CommonWindow
   {
      
      private var m_index:int;
      
      private var m_txtSpeedUp:TextField;
      
      private var m_mcSpeedUp:MovieClip;
      
      private var m_mcCowState:MovieClip;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_btnInject:SimpleButton;
      
      private var m_btnSearch:SimpleButton;
      
      private var m_passId:int;
      
      private var m_isRed:Boolean;
      
      public function ZhouYuInjectEnergyPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 90;
         m_mainView.x = 250;
         m_mcCowState = m_mainView["fla_mcCowState"];
         m_mcCowState.gotoAndStop(1);
         m_txtSpeedUp = m_mainView["fla_txtSpeedUp"];
         m_txtSpeedUp.text = "收集材料效率提高";
         m_mcSpeedUp = m_mainView["fla_mcSpeedUp"];
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_gunziVec = new Vector.<F_absGrid>();
         m_gunziEffVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_gunziVec[_loc1_].buttonMode = true;
            m_gunziVec[_loc1_].addEventListener("click",onGridClick);
            m_gunziEffVec.push(m_mainView["fla_mcEff" + _loc1_]);
            m_gunziEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_btnInject = m_mainView["fla_btnInject"];
         m_btnSearch = m_mainView["fla_btnSearch"];
         m_btnInject.addEventListener("click",onGoClick1);
         m_btnSearch.addEventListener("click",onGoClick2);
         m_gunziVec[0].addOrUpdateIconByPropId(30263);
         m_gunziVec[1].addOrUpdateIconByPropId(30264);
         m_gunziVec[2].addOrUpdateIconByPropId(30265);
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         this.update();
         if(ZhouYuGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
      }
      
      private function onGoClick1(param1:MouseEvent) : void
      {
         ZhouYuActivityControl.getInstance().openCommitMaterialPanel(m_index);
         if(ZhouYuGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
      }
      
      private function onGoClick2(param1:MouseEvent) : void
      {
         var _loc3_:String = "是否前往最新副本收集枢机能量?";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onSure);
         PromptWindowControl.getInstance().prompt(_loc2_);
         if(ZhouYuGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
      }
      
      private function onSure() : void
      {
         AdventureMapContorl.getInstance().openToPass(m_passId);
         this.hide();
         ZhouYuActivityControl.getInstance().closePanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ZhouYuActivity";
         mainViewClass = "SJ_InjectEnergy_Mc";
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
      
      public function updateAdventure(param1:int, param2:int) : void
      {
         m_passId = param1;
         m_isRed = param2;
         update();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_gunziEffVec[_loc4_].gotoAndStop(1);
            m_gunziEffVec[m_index].gotoAndStop(2);
            _loc4_++;
         }
         m_mcRedPoint.visible = m_isRed;
         var _loc1_:Array = ZhouYuActivityControl.getInstance().injectList;
         var _loc2_:int = int(_loc1_[30263]);
         var _loc3_:int = int(_loc1_[30264]);
         var _loc5_:int = int(_loc1_[30265]);
         m_gunziVec[0].setForceIconText(_loc2_);
         m_gunziVec[1].setForceIconText(_loc3_);
         m_gunziVec[2].setForceIconText(_loc5_);
         var _loc6_:int = DateManage.getInstance().getTime().time / 1000;
         if(ZhouYuActivityControl.getInstance().runningTime > _loc6_)
         {
            m_txtSpeedUp.visible = true;
            m_mcSpeedUp.visible = true;
         }
         else
         {
            m_txtSpeedUp.visible = false;
            m_mcSpeedUp.visible = false;
         }
      }
      
      public function AnimationStart() : void
      {
         m_mcCowState.addEventListener("enterFrame",onEnterFrame);
         m_mcCowState.gotoAndPlay(1);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(1);
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
         else if(_loc2_.currentFrame == 22)
         {
            startToFly();
         }
      }
      
      private function startToFly() : void
      {
         m_mcCowState.gotoAndStop(1);
      }
   }
}

