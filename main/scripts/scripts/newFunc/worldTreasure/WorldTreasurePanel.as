package newFunc.worldTreasure
{
   import cfg.Global;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.soulChangePanel.SoulChangePanelControl;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.text.F_label;
   
   public class WorldTreasurePanel extends CommonWindow
   {
      
      private static const MAX_COUNT:int = 5;
      
      private var m_btnSearch:SimpleButton;
      
      private var m_btnSoul:SimpleButton;
      
      private var m_btnBag:SimpleButton;
      
      private var m_btnTip:SimpleButton;
      
      private var m_mcTips:MovieClip;
      
      private var m_mcSearch:MovieClip;
      
      private var m_btnSearchNow:SimpleButton;
      
      private var m_pointVec:Vector.<SimpleButton>;
      
      private var m_maskVec:Vector.<MovieClip>;
      
      private var m_txtCount:F_label;
      
      private var m_helpPanel:WorldTreasureHelp;
      
      private var m_animation:MovieClip;
      
      private var m_searching:Boolean;
      
      private var m_btnChallenge:SimpleButton;
      
      public function WorldTreasurePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:SimpleButton = null;
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         super.abs_initChildrenName();
         m_mainView.x = 205;
         m_mainView.y = 90;
         m_btnTip = m_mainView["fla_btnHelp"];
         m_btnTip.addEventListener("click",onClickTip);
         m_btnSoul = m_mainView["fla_btnSoul"];
         m_btnBag = m_mainView["fla_btnBag"];
         m_btnSoul.addEventListener("click",onClickSoul);
         m_btnBag.addEventListener("click",onClickBag);
         m_helpPanel = new WorldTreasureHelp(null,this);
         m_helpPanel.visible = false;
         m_helpPanel.x = 436;
         m_helpPanel.y = 55;
         m_btnChallenge = m_mainView["fla_btnChallenge"];
         m_btnChallenge.addEventListener("click",onClickchallenge);
         m_mcSearch = m_mainView["fla_mcSearch"];
         m_mcSearch.visible = false;
         m_btnSearchNow = m_mcSearch["fla_btnSearch"];
         this.m_btnSearch = m_mainView["fla_btnSearch"];
         m_btnSearchNow.addEventListener("click",onClickSearchNow);
         m_btnSearch.addEventListener("click",onClickSearch);
         m_btnSearch.visible = false;
         m_txtCount = new F_label(m_mainView["fla_mcCount"]["fla_txtCount"]);
         m_pointVec = new Vector.<SimpleButton>();
         _loc2_ = 1;
         while(_loc2_ < 11)
         {
            _loc3_ = m_mainView["fla_btnPoint_" + _loc2_];
            m_pointVec.push(_loc3_);
            _loc3_.addEventListener("click",onClickPoint);
            _loc2_++;
         }
         m_maskVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ < 11)
         {
            _loc1_ = m_mainView["fla_mcMask" + _loc2_];
            m_maskVec.push(_loc1_);
            _loc2_++;
         }
         m_animation = Global.g_ResourcesManager.getResForDisObj("WorldTreasure_Animation_Search") as MovieClip;
         m_animation.x = 415;
         m_animation.y = 175;
         m_mainView.addChild(m_helpPanel.content);
      }
      
      private function onClickSoul(param1:MouseEvent) : void
      {
         SoulChangePanelControl.getInstance().openPanel();
      }
      
      private function onClickBag(param1:MouseEvent) : void
      {
         DeityWeaponControl.getInstance().openBagPanel();
      }
      
      private function onClickPoint(param1:MouseEvent) : void
      {
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(WorldTreasureControl.getInstance().adventureId);
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("副本配置不存在");
            return;
         }
         var _loc3_:AdventureGroup = AdventureModel.getInstance().getGroupById(_loc2_.groupId);
         AdventureMapContorl.getInstance().openToOneGroup(_loc3_);
      }
      
      private function onClickTip(param1:MouseEvent) : void
      {
         this.m_helpPanel.visible = true;
         this.m_helpPanel.refresh();
      }
      
      private function onClickSearchNow(param1:MouseEvent) : void
      {
         startSearch();
      }
      
      private function onClickchallenge(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:int = 10152;
         if(GameData.me.soulID != _loc2_)
         {
            _loc3_ = GameData.g_propList.getProp(_loc2_);
            if(_loc3_)
            {
               PromptControl.getInstance().autoDestroyText("需要出战" + _loc3_.name + "才能挑战该神兵副本");
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("当前出战武魂不能挑战该神兵副本");
            }
            return;
         }
         AdventureMapContorl.getInstance().openToPass(171001);
      }
      
      private function onClickSearch(param1:MouseEvent) : void
      {
         startSearch();
      }
      
      private function doSearch() : void
      {
         DeityWeaponSend.sendWorldTreasureSearch();
      }
      
      private function playSearchAnimation() : void
      {
         var onHiden:* = function():void
         {
            doSearch();
         };
         m_searching = true;
         m_mainView.addChild(m_animation);
         m_animation.gotoAndPlay(1);
         m_animation.addFrameScript(m_animation.totalFrames - 1,onHiden);
         m_animation.gotoAndPlay(1);
      }
      
      private function stopSearchAnimation() : void
      {
         m_searching = false;
         if(m_animation.parent)
         {
            m_animation.parent.removeChild(m_animation);
         }
         m_animation.gotoAndStop(1);
      }
      
      private function startSearch() : void
      {
         if(WorldTreasureControl.getInstance().searchCount == 0)
         {
            PromptControl.getInstance().autoDestroyText("探索次数不足");
            return;
         }
         this.m_mcSearch.visible = false;
         this.m_btnSearch.visible = false;
         stopSearchAnimation();
         playSearchAnimation();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(m_mainView)
         {
            this.stopSearchAnimation();
            if(WorldTreasureControl.getInstance().showStory == 0 && !WorldTreasureControl.getInstance().playStory)
            {
               NewStoryModule.getInstance().startStory(300431);
               WorldTreasureControl.getInstance().playStory = true;
            }
            this.m_txtCount.text = WorldTreasureControl.getInstance().searchCount + "/" + 5;
            this.m_mcSearch.visible = WorldTreasureControl.getInstance().adventureId == 0;
            this.m_btnSearch.visible = WorldTreasureControl.getInstance().adventureId != 0;
            _loc1_ = 0;
            while(_loc1_ < this.m_maskVec.length)
            {
               this.m_maskVec[_loc1_].visible = WorldTreasureControl.getInstance().getAdventurePoint() != _loc1_ + 1;
               _loc1_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WorldTreasure";
         mainViewClass = "WorldTreasurePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         if(!m_searching)
         {
            super.hide();
         }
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

