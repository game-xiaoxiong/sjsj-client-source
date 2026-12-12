package newFunc.mentalMethod
{
   import cfg.Global;
   import data.mentalMethod.MentalMethodData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.ActivitySend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   
   public class MentalMethodPanel extends CommonWindow
   {
      
      private var m_mcAction:MovieClip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_tabIndex:int = 0;
      
      private var m_channel:int = 0;
      
      private var m_openChannel:int;
      
      private var m_openTab:int;
      
      private var m_bagPanel:MentalMethodBagPanel;
      
      private var m_strenthenPanel:MentalMethodStrenthen;
      
      private var m_replacePanel:MentalMethodReplace;
      
      private var m_resolvePanel:MentalMethodResolve;
      
      private var m_studyPanel:MentalMethodStudy;
      
      private var m_btnHelpGuide:SimpleButton;
      
      private var isGuide:Boolean = false;
      
      private var isShowGuide:Boolean = true;
      
      public function MentalMethodPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         m_mainView.y = 25;
         m_mainView.x = 90;
         m_bagPanel = new MentalMethodBagPanel(m_mainView["fla_mcBag"]);
         m_strenthenPanel = new MentalMethodStrenthen(m_mainView["fla_mcStrenthen"]);
         m_replacePanel = new MentalMethodReplace(m_mainView["fla_mcReplace"]);
         m_resolvePanel = new MentalMethodResolve(m_mainView["fla_mcResolve"]);
         m_studyPanel = new MentalMethodStudy(m_mainView["fla_mcStudy"]);
         m_mcAction = m_mainView["fla_mcAction"];
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_vecTabBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            m_vecTabBtn.push(new F_button(m_mcAction["fla_btnAction" + _loc1_]));
            m_vecTabBtn[_loc1_ - 1].index = _loc1_;
            m_vecTabBtn[_loc1_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc1_++;
         }
         m_vecChannelBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 9)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            m_vecChannelBtn[_loc1_ - 1].index = _loc1_;
            m_vecChannelBtn[_loc1_ - 1].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         m_btnHelpGuide = m_mainView["fla_btnGuide"] as SimpleButton;
         m_btnHelpGuide.addEventListener("click",onGuide);
         setOpenState();
      }
      
      private function onGuide(param1:MouseEvent) : void
      {
         MentslMethodGuideControl.getInstance().showGuide(12);
      }
      
      private function changeTips() : void
      {
         switch(this.m_tabIndex - 1)
         {
            case 0:
               m_tip.tipContent = "1、强化消耗对应强化材料和铜币，每个阶段消耗的各不相同\n2、心法强化材料等级 分为：凡阶、黄阶、玄阶\n3、低级强化材料可以合成更高一级的强化材料(心法背包中双击对应纹章)\n4、强化有成功率，强化失败增加5%的成功率\n5、强化的是心法槽，更换心法不影响强化等级\n6、强化等级为20级一个阶段，到达20级需要突破后才可以继续强化\n7、武魂需要达到100级才可以强化20-60级别的心法\n8、突破需要消耗对应的突破材料\n9、心法突破材料等级 分为：初级白玉、中级黄玉";
               break;
            case 1:
               m_tip.tipContent = "1、可以对已装备的心法进行替换\n2、替换掉的心法将取下存放到心法包，变为初始等级\n3、替换后取心法槽位强化等级计算属性\n4、高品质或者相同品质心法才能进行替换操作\n5、可以使用道具对心法进行拆卸";
               break;
            case 2:
               m_tip.tipContent = "1、分解可返回一定数量的军功\n2、分解后心法将会消失\n3、可以批量分解白，绿，蓝品心法\n4、橙色品质心法一天分解上限为3个";
               break;
            case 3:
               m_tip.tipContent = "1、可以在心法殿任意切换研习的心法分类\n2、每次研习心法消耗军功相同\n3、在选择的分类里研习，随机获得分类下的心法\n4、研习必定成功，获得的心法进入心法背包";
         }
      }
      
      public function closeShowCut() : int
      {
         m_bagPanel.closeShowCut();
         return undefined;
      }
      
      public function getTabIndex() : int
      {
         return m_tabIndex;
      }
      
      public function initState(param1:int, param2:int) : void
      {
         this.m_openChannel = param1;
         this.m_openTab = param2;
      }
      
      public function setOpenState() : void
      {
         this.switchChannel(this.m_openChannel);
         this.switchTab(this.m_openTab);
         this.m_bagPanel.updateBy_Level_Page();
      }
      
      public function updateBagList() : void
      {
         this.m_bagPanel.refreshData();
         this.m_replacePanel.refreshCost();
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_channel != _loc2_.index)
         {
            switchChannel(_loc2_.index);
         }
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel - 1].selected = true;
         MentalMethodControl.getInstance().selectSlot = param1;
         this.refreshView();
         this.resetBagPanelTabIndex();
      }
      
      public function resetBagPanelTabIndex() : void
      {
         MentalMethodControl.getInstance().selectData = null;
         this.m_bagPanel.setTabIndex();
         this.m_bagPanel.updateBy_Level_Page();
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         MentalMethodControl.getInstance().isBatchResolve = false;
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
         if(MentslMethodGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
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
               this.refreshView();
               this.changeTips();
               this.m_strenthenPanel.visible = this.m_tabIndex == 1;
               this.m_resolvePanel.visible = this.m_tabIndex == 3;
               this.m_replacePanel.visible = this.m_tabIndex == 2;
               this.m_studyPanel.visible = this.m_tabIndex == 4;
               m_bagPanel.isShowBtnResolve(this.m_tabIndex == 1);
            }
            m_vecTabBtn[this.m_tabIndex - 1].selected = true;
            this.resetBagPanelTabIndex();
         }
      }
      
      public function refreshView() : void
      {
         switch(this.m_tabIndex - 1)
         {
            case 0:
               this.m_strenthenPanel.update();
               break;
            case 1:
               this.m_replacePanel.update();
               break;
            case 2:
               this.m_resolvePanel.update();
               break;
            case 3:
               this.m_studyPanel.update();
         }
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         isGuide = false;
         isShowGuide = false;
         ActivitySend.requestTypeGuide(0,2);
         MentalMethodControl.getInstance().closePanel();
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
      }
      
      public function refreshStrenthenView(param1:Boolean = false) : void
      {
         this.m_strenthenPanel.refreshStrenthenInfo(param1);
      }
      
      public function playStrenthenEffect(param1:Boolean) : void
      {
         this.m_strenthenPanel.playEffect(param1);
      }
      
      public function refreshResolveView() : void
      {
         this.m_resolvePanel.update();
      }
      
      public function refreshReplaceView() : void
      {
         this.m_replacePanel.update();
      }
      
      public function updateSelectReplace(param1:MentalMethodData) : void
      {
         this.m_replacePanel.replaceMentalMethodData(param1);
      }
      
      public function updateSelectResolve(param1:MentalMethodData, param2:Boolean = true) : void
      {
         this.m_resolvePanel.selectResolveMentalMethodData(param1,param2);
      }
      
      public function selectBatchResolve(param1:Array) : void
      {
         this.m_bagPanel.seletcMentalMethod(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MentalMethod_Res";
         mainViewClass = "MentalMethod_Main_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_channel = 0;
         this.m_tabIndex = 0;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         setOpenState();
      }
   }
}

