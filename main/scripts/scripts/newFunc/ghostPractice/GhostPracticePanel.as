package newFunc.ghostPractice
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class GhostPracticePanel extends CommonWindow
   {
      
      private static var LIST_LVL:Array = ["0","一","二","三"];
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcBarDesc:MovieClip;
      
      private var m_btnPractice2:SimpleButton;
      
      private var m_barVec:Vector.<GhostPracticeBarGrid>;
      
      private var m_mcSoul:MovieClip;
      
      private var m_txtGhostLvl:F_label;
      
      private var m_mcGhostDesc:MovieClip;
      
      private var m_mcFlag:MovieClip;
      
      private var m_mcGhostGrid:GhostPracticeSoulGrid;
      
      private var m_mcSoulGrid:GhostPracticeSoulGrid;
      
      private var m_usePanel:GhostPracticeUsePanel;
      
      private var m_mcPracticeFinish:MovieClip;
      
      private var m_mcSoulFinish:MovieClip;
      
      private var m_ghostPracticeXml:Object;
      
      private var m_soulXmlData:SoulSlotXmlData;
      
      public function GhostPracticePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:GhostPracticeBarGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 595;
         m_mainView.y = 95;
         this.m_mcTitle = m_mainView["fla_mcTitle"];
         this.m_mcTitle.gotoAndStop(1);
         this.m_mcBarDesc = m_mainView["fla_mcBarDesc"];
         this.m_mcBarDesc.gotoAndStop(1);
         this.m_btnPractice2 = m_mainView["fla_btnPractice2"] as SimpleButton;
         this.m_btnPractice2.addEventListener("click",onPractice2Click);
         m_barVec = new Vector.<GhostPracticeBarGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc2_ = new GhostPracticeBarGrid(_loc1_,m_mainView["fla_mcBar" + _loc1_]);
            m_barVec.push(_loc2_);
            _loc1_++;
         }
         m_mcSoul = m_mainView["fla_mcSoul"];
         m_mcGhostDesc = m_mcSoul["fla_mcGhostDesc"];
         m_mcGhostDesc.gotoAndStop(1);
         m_txtGhostLvl = new F_label(m_mcSoul["fla_txtGhostLvl"]);
         m_mcFlag = m_mcSoul["fla_mcFlag"];
         m_mcFlag.gotoAndStop(1);
         m_mcGhostGrid = new GhostPracticeSoulGrid(1,m_mcSoul["fla_mcGhostSoul"]);
         m_mcSoulGrid = new GhostPracticeSoulGrid(2,m_mcSoul["fla_mcJiSoul"]);
         m_mcPracticeFinish = m_mainView["fla_mcPracticeFinish"];
         m_mcSoulFinish = m_mainView["fla_mcSoulFinish"];
         m_mcPracticeFinish.visible = false;
         m_mcSoulFinish.visible = false;
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1、先将执念/机缘武魂放入开启修行\n2、修行共分为3层，填满贪嗔痴或戒定慧进度，完成修行\n3、修行结束消耗对应的一个极武魂开启蜕变/顿悟\n4、请确认消耗的极武魂星魂石是否已经全部卸下，神器，封印珠将返还到背包中，器灵，铭文，魂解将被销毁\n5、修行过程中的武魂被锁定，不可以出战使用，修行完或活动结束武魂解锁\n6、请注意活动结束，如果没有完成修行，修行进度和活动道具将清零";
         m_usePanel = new GhostPracticeUsePanel(null,this);
         m_usePanel.visible = false;
         m_usePanel.x = -337;
         m_usePanel.y = -19;
         addElement(m_mainView);
         m_mainView.addChild(m_usePanel.content);
      }
      
      public function openUseItem(param1:int, param2:Boolean = false) : void
      {
         this.m_usePanel.visible = param2;
         if(param2)
         {
            this.m_usePanel.refresh(param1);
         }
      }
      
      private function onPractice2Click(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(GhostPracticeControl.getInstance().soulSpecId == "")
         {
            _loc2_ = "蜕变";
            if(this.m_soulXmlData.isGhost == 1)
            {
               _loc2_ = "顿悟";
            }
            PromptControl.getInstance().autoDestroyText("当前未达到" + _loc2_ + "的条件");
            return;
         }
         GhostPracticeSend.sendGhostPracticeTransform(GhostPracticeControl.getInstance().ghostSoulId);
      }
      
      public function update() : void
      {
         if(m_mainView)
         {
            if(!this.m_ghostPracticeXml)
            {
               this.m_ghostPracticeXml = GhostPracticeControl.getInstance().ghostPracticeXml;
            }
            if(this.m_ghostPracticeXml)
            {
               m_soulXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(GhostPracticeControl.getInstance().ghostSoulId);
               this.m_mcGhostDesc.gotoAndStop(m_soulXmlData.isGhost);
               this.m_mcBarDesc.gotoAndStop(m_soulXmlData.isGhost);
               this.m_mcTitle.gotoAndStop(m_soulXmlData.isGhost);
               updatePracticeBar();
               updateSoul();
               updateStatus();
            }
         }
      }
      
      public function updatePracticeBar() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.m_barVec.length)
         {
            this.m_barVec[_loc1_].updateProgress(GhostPracticeControl.getInstance().practiceProgressList[_loc1_]);
            _loc1_++;
         }
         if(this.m_usePanel.visible)
         {
            this.m_usePanel.refresh(this.m_usePanel.m_index);
         }
      }
      
      public function updateSoul() : void
      {
         var _loc1_:int = GhostPracticeControl.getInstance().getPracticeLvl();
         this.m_txtGhostLvl.htmlText = getLvlString(_loc1_);
         this.m_mcFlag.gotoAndStop(1);
         if(_loc1_ >= 3)
         {
            this.m_mcFlag.gotoAndStop(2);
         }
         if(GhostPracticeControl.getInstance().status == 0)
         {
            m_mcGhostGrid.refresh(GhostPracticeControl.getInstance().ghostSoulId,1);
            m_mcSoulGrid.refresh(int(this.m_ghostPracticeXml["SoulId"]),2);
         }
      }
      
      private function getLvlString(param1:int) : String
      {
         var _loc2_:String = "执念";
         if(this.m_soulXmlData.isGhost == 1)
         {
            _loc2_ = "机缘";
         }
         _loc2_ = _loc2_ + LIST_LVL[param1] + "层";
         return TypeSetting.nameQuality(_loc2_,param1 + 1);
      }
      
      public function updateStatus() : void
      {
         this.m_mcPracticeFinish.visible = GhostPracticeControl.getInstance().status == 1;
         this.m_mcPracticeFinish.gotoAndStop(m_soulXmlData.isGhost);
         this.m_btnPractice2.visible = GhostPracticeControl.getInstance().status == 0 && m_soulXmlData.isGhost == 1;
         this.m_mcSoulFinish.visible = GhostPracticeControl.getInstance().status == 1;
         this.m_mcSoul.visible = GhostPracticeControl.getInstance().status == 0;
         this.m_mcFlag.visible = GhostPracticeControl.getInstance().status == 0;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GhostPractice";
         mainViewClass = "GhostPracticePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         super.hide();
         GhostPracticeControl.getInstance().ghostPracticeXml = null;
         this.m_ghostPracticeXml = null;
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

