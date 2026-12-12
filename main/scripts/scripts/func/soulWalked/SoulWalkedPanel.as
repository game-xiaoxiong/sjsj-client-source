package func.soulWalked
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soulWalked.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class SoulWalkedPanel extends CommonWindow
   {
      
      public static const SOUL_WALKED_1:int = 1;
      
      public static const SOUL_WALKED_2:int = 2;
      
      public static const SOUL_WALKED_3:int = 3;
      
      private static var WALKED_ITEM:Array = [0,18270,18271,18272];
      
      private var m_material:F_absGrid;
      
      private var m_vecMainBtn:Vector.<F_button>;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_dataProvider:ArrayCollection = new ArrayCollection();
      
      private var walkedListPanel:SoulWalkedList;
      
      private var m_channel:int = 1;
      
      private var m_main:int = 1;
      
      private var m_walkedList:Array = [];
      
      private var m_walkedData:WalkedData;
      
      private var m_mcBar1:MovieClip;
      
      private var m_mcBar2:MovieClip;
      
      private var m_vecDayPoint:Vector.<MovieClip>;
      
      private var m_btnReset:SimpleButton;
      
      private var m_btnChannelNewBtn2:F_button;
      
      private var m_btnChannelNewBtn5:F_button;
      
      public function SoulWalkedPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MovieClip = null;
         _loc1_ = 0;
         super.abs_initChildrenName();
         this.x = 36;
         this.y = 10;
         m_btnChannelNewBtn2 = new F_button(m_mainView["fla_btnChannelNew2"]);
         m_btnChannelNewBtn2.addEventListener("click",OnBtnChannelClicked2New);
         m_btnChannelNewBtn5 = new F_button(m_mainView["fla_btnChannelNew5"]);
         m_btnChannelNewBtn5.addEventListener("click",OnBtnChannelClicked5New);
         m_material = new F_absGrid(1,m_mainView["fla_mcMaterial"]);
         m_vecChannelBtn = new Vector.<F_button>();
         m_vecMainBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 8)
         {
            m_vecChannelBtn.push(new F_button(m_mainView["fla_btnChannel" + _loc1_]));
            if(_loc1_ < 4)
            {
               m_vecMainBtn.push(new F_button(m_mainView["fla_btnMain" + _loc1_]));
            }
            _loc1_++;
         }
         m_vecDayPoint = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ < 8)
         {
            _loc2_ = m_mainView["fla_mcDay" + _loc1_] as MovieClip;
            _loc2_.gotoAndStop(1);
            m_vecDayPoint.push(_loc2_);
            _loc1_++;
         }
         m_mcBar1 = m_mainView["fla_mcBar1"] as MovieClip;
         m_mcBar2 = m_mainView["fla_mcBar2"] as MovieClip;
         m_btnReset = m_mainView["fla_btnReset"] as SimpleButton;
         m_btnReset.addEventListener("click",onResetClick);
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1.开启保送计划，立即获得一个优加1级武魂(第1至5期赠送，第6期以及后续不再赠送武魂)，黄金和钻石保送计划有特殊保送项目\n2.开启黄金、钻石保送后分别赠送黄金保送丹*88、钻石保送丹*88\n3.完成1个日常任务获得1个保送丹，如果开启多个保送计划则同是获得多个保送丹\n4.保送丹只要数量足够，即可领取对应的保送的资源\n5.保送的资源建议先培养满1个武魂\n6.保送项目在计划开启时按天开放\n7.保送计划都完成时，保送界面入口关闭\n重置规则：\n1.当有新一期保送计划推出时，小武将可在页面中手动进行重启计划\n2.重启计划后，上期保送计划将关闭并立即重启为新一期的保送计划（无论上期是否已完成，因此强烈建议完成上期保送计划后再重置）\n3.保送计划最多只留存2期，如第3期保送计划推出时，如果小武将未重启第二期计划，则第二期计划会被第三期代替\n4.重置后各等级保送丹清0";
         RegisterEvent();
         initWalkedList();
      }
      
      public function set main(param1:int) : void
      {
         m_main = param1;
      }
      
      private function initWalkedList() : void
      {
         walkedListPanel = new SoulWalkedList(m_mainView["fla_mcWalkedList"]["fla_mcOutputLayer"],m_mainView["fla_mcWalkedList"]["fla_mcScroll"]);
         walkedListPanel.visible = true;
         walkedListPanel.itemRenderer = new SoulWalkedRender();
         walkedListPanel.addEventListener("itemClick",onRenderClickHandler);
      }
      
      private function onResetClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(SoulWalkedControl.getInstance().checkShowResetTips())
         {
            _loc3_ = "你当期保送计划还没领取完，重置后所有没领取的奖励将消失，各等级保送丹也会清零，确认重置？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            _loc2_.yesCallBack = doReset;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            doReset();
         }
      }
      
      private function doReset() : void
      {
         Send.sendSoulWalkedIReset();
      }
      
      public function updateList() : void
      {
         var _loc1_:int = 0;
         m_dataProvider.removeAllItem();
         m_walkedList = SoulWalkedControl.getInstance().getWalkedList(m_main,m_channel);
         _loc1_ = 0;
         while(_loc1_ < m_walkedList.length)
         {
            m_dataProvider.addItem(m_walkedList[_loc1_]);
            _loc1_++;
         }
         walkedListPanel.dataProvider = m_dataProvider;
      }
      
      private function onRenderClickHandler(param1:ItemClickEvent) : void
      {
      }
      
      private function RegisterEvent() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_vecChannelBtn.length)
         {
            m_vecChannelBtn[_loc1_].index = _loc1_ + 1;
            m_vecChannelBtn[_loc1_].addEventListener("click",OnBtnChannelClicked);
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_vecMainBtn.length)
         {
            m_vecMainBtn[_loc2_].index = _loc2_ + 1;
            m_vecMainBtn[_loc2_].addEventListener("click",OnBtnMainClicked);
            _loc2_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulWalkedPanel";
         mainViewClass = "SJ_SoulWalkedMain";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         Update();
         switchMain(m_main);
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         Update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 50;
         Update();
      }
      
      public function Update() : void
      {
         if(m_mainView)
         {
            updateMainBtnStatus();
            switchMain(m_main);
            this.m_btnReset.visible = SoulWalkedControl.getInstance().checkShowReset();
         }
      }
      
      private function OnBtnChannelClicked2New(param1:MouseEvent) : void
      {
         switchChannel(2);
         m_btnChannelNewBtn2.selected = true;
         m_btnChannelNewBtn5.selected = false;
      }
      
      private function OnBtnChannelClicked5New(param1:MouseEvent) : void
      {
         switchChannel(5);
         m_btnChannelNewBtn2.selected = false;
         m_btnChannelNewBtn5.selected = true;
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         m_btnChannelNewBtn2.selected = false;
         m_btnChannelNewBtn5.selected = false;
         var _loc2_:F_button = param1.target as F_button;
         switchChannel(_loc2_.index);
      }
      
      private function OnBtnMainClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(m_main != _loc2_.index)
         {
            switchMain(_loc2_.index);
         }
      }
      
      public function updateAfterActive(param1:int) : void
      {
         updateMainBtnStatus();
         switchMain(param1);
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(SoulWalkedControl.getInstance().checkChannelOpen(m_main,param1))
         {
            m_channel = param1;
            updateList();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText(param1 - SoulWalkedControl.getInstance().getWalkedData(m_main).openDay + "天后开启");
         }
         m_vecChannelBtn[m_channel - 1].selected = true;
      }
      
      public function switchMain(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecMainBtn)
         {
            _loc2_.selected = false;
         }
         m_walkedData = SoulWalkedControl.getInstance().getWalkedData(param1);
         if(m_walkedData)
         {
            if(m_walkedData.isActive)
            {
               if(m_main != param1)
               {
                  m_channel = 1;
               }
               m_main = param1;
               m_vecMainBtn[param1 - 1].selected = true;
               updateChannelBtnStatus();
               switchChannel(m_channel);
               updateInfo();
            }
            else
            {
               m_vecMainBtn[m_main - 1].selected = true;
               SoulWalkedControl.getInstance().openSelectPanel(param1);
            }
         }
      }
      
      public function updateChannelData() : void
      {
         updateInfo();
         updateList();
      }
      
      private function updateInfo() : void
      {
         var _loc1_:PropBaseData = GameData.g_propList.getProp(WALKED_ITEM[m_main]);
         _loc1_.curHeapNum = m_walkedData.itemNum;
         m_material.content.filters = null;
         if(m_walkedData.itemNum == 0)
         {
            m_material.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_material.addOrUpdateIcon(_loc1_);
      }
      
      public function updateMainBtnStatus() : void
      {
         m_vecMainBtn[2].visible = SoulWalkedControl.getInstance().getWalkedData(2).isActive;
      }
      
      public function updateChannelBtnStatus() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_button = null;
         var _loc3_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_vecChannelBtn.length)
         {
            _loc2_ = m_vecChannelBtn[_loc1_];
            _loc2_.visible = !(m_main == 1 && _loc1_ >= 6);
            _loc2_.button.filters = null;
            if(!SoulWalkedControl.getInstance().checkChannelOpen(m_main,_loc1_ + 1))
            {
               _loc2_.button.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc1_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_vecDayPoint.length)
         {
            if(m_walkedData.openDay >= _loc3_ + 1 || m_main > 1 && _loc3_ + 1 == 7)
            {
               m_vecDayPoint[_loc3_].gotoAndStop(2);
            }
            else
            {
               m_vecDayPoint[_loc3_].gotoAndStop(1);
            }
            _loc3_++;
         }
         m_vecDayPoint[6].visible = m_main != 1;
         m_mcBar1.visible = m_main == 1;
         m_mcBar2.visible = m_main > 1;
         m_btnChannelNewBtn2.visible = SoulWalkedControl.getInstance().planId >= 6;
         m_btnChannelNewBtn5.visible = SoulWalkedControl.getInstance().planId >= 6;
         m_btnChannelNewBtn2.button.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnChannelNewBtn5.button.filters = ColorTool.FILTER_GREY_COLOR;
         if(SoulWalkedControl.getInstance().planId >= 6)
         {
            m_vecChannelBtn[1].visible = false;
            m_vecChannelBtn[4].visible = false;
            if(SoulWalkedControl.getInstance().checkChannelOpen(m_main,2))
            {
               m_btnChannelNewBtn2.button.filters = null;
            }
            if(SoulWalkedControl.getInstance().checkChannelOpen(m_main,5))
            {
               m_btnChannelNewBtn5.button.filters = null;
            }
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
   }
}

