package newFunc.animalCamp
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.TurnWasteIntoTreasure.TurnWasteControl;
   import func.kingdom.KingdomModule;
   import newFunc.beastWordMap.BeastWorldControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class AnimalCampPanel extends CommonWindow
   {
      
      private static const NUM_OF_ONE_PAGE:int = 36;
      
      private var m_vecItem:Vector.<F_GridPack>;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_btnAbandonShow:SimpleButton;
      
      private var m_btnArrange:SimpleButton;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_mcAbandon:AnimalCampAbandon;
      
      private var m_txtPage:F_label;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_page:int = 1;
      
      private var m_max:int = 1;
      
      private var m_selectGrid:int;
      
      private var m_chiItem:Vector.<AnimalCampChi>;
      
      private var m_buildArr:Array = [103,104];
      
      private var m_tip:F_itemTip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_txt1:TextField;
      
      private var m_txt2:TextField;
      
      private var m_mcSelectTage:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_btnSelect:SimpleButton;
      
      public var m_mcShowTage:MovieClip;
      
      private var isShow:Boolean = false;
      
      private var AbilityListPanel:AnimalCampAbilityList;
      
      private var m_dataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_walkedList:Array = [];
      
      public function AnimalCampPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:F_GridPack = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mcAbandon = new AnimalCampAbandon(m_mainView["fla_mcAbandon"]);
         m_mcAbandon.visible = false;
         m_btnAbandonShow = m_mainView["fla_btnAbandonShow"];
         m_btnAbandonShow.addEventListener("click",onAbandonShow);
         m_vecItem = new Vector.<F_GridPack>();
         m_chiItem = new Vector.<AnimalCampChi>();
         _loc2_ = 1;
         while(_loc2_ <= 36)
         {
            if(_loc2_ < 3)
            {
               m_chiItem.push(new AnimalCampChi(m_mainView["fla_mcChi" + _loc2_],m_buildArr[_loc2_ - 1]));
            }
            _loc1_ = new F_GridPack(_loc2_,m_mainView["fla_mcGrid" + _loc2_]);
            _loc1_.funDoubleClcik = onGridDoubleClicked;
            m_vecItem.push(_loc1_);
            _loc2_++;
         }
         m_txtPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"]);
         m_btnNextPage = m_mainView["fla_mcPage"]["fla_btnNextPage"];
         m_btnPrePage = m_mainView["fla_mcPage"]["fla_btnPrePage"];
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
         m_btnArrange = m_mainView["fla_btnArrange"];
         m_btnArrange.addEventListener("click",OnArrange);
         m_btnExchange = m_mainView["fla_btnExchange"];
         m_btnExchange.addEventListener("click",OnExchange);
         m_btnGo = m_mainView["fla_btnGO"] as SimpleButton;
         m_btnGo.addEventListener("click",onGO);
         m_tip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_tip.tipWidth = 300;
         m_tip.tipContent = "<font color=\'#00FF00\'>异兽营玩法说明:</font>\n<font color=\'#FF0000\'>1、【孵蛋】：</font>进入玄冥谷挑战天命兽副本可获得天命蛋，点击移动天命蛋至左侧的太清池和太虚池可进行孵蛋，孵蛋需要消耗相应的石块和肉块。孵蛋有几率获得天命兽或者培养材料哦。\n<font color=\'#FF0000\'>2、【升级孵蛋池】：</font>点击升级可消耗石块和肉块对太清池和太虚池进行升级，升级后可缩短孵蛋时间。\n<font color=\'#FF0000\'>3、【认主】：</font>双击天命兽即可选择出战武魂进行认主。\n<font color=\'#FF0000\'>4、【放生】：</font>在武魂界面左下角点击【天命兽】，可对天命兽进行放生，放生后的天命兽将会被回收，培养材料返还50%。\n<font color=\'#FF0000\'>5、【培养突破】：</font>在武魂界面左下角点击【天命兽】，可对天命兽进行培养和突破。";
         m_txt1 = m_mainView["fla_txt1"];
         m_txt2 = m_mainView["fla_txt2"];
         m_mcSelectTage = m_mainView["fla_mcSeleTage"];
         m_mcShowTage = m_mainView["fla_mcShowtage"];
         m_mcSelect = m_mainView["fla_mcSeleTage"]["fla_mcSelect"];
         m_mcSelect.visible = isShow;
         m_btnSelect = m_mainView["fla_mcSeleTage"]["fla_btnAbility"];
         m_btnSelect.addEventListener("click",OnSelsectAbility);
         initSelectAbility();
      }
      
      private function OnSelsectAbility(param1:MouseEvent) : void
      {
         isShow = !isShow;
         m_mcSelect.visible = isShow;
         m_mcShowTage.visible = !isShow;
      }
      
      private function initSelectAbility() : void
      {
         AbilityListPanel = new AnimalCampAbilityList(m_mainView["fla_mcSeleTage"]["fla_mcSelect"]["fla_mcOutputLayer"],m_mainView["fla_mcSeleTage"]["fla_mcSelect"]["fla_mcScroll"]);
         AbilityListPanel.itemRenderer = new AnimalCampAbilityRender();
         AbilityListPanel.addEventListener("itemClick",onRenderClickHandler);
      }
      
      public function updateList() : void
      {
         var _loc1_:int = 0;
         m_dataProvider.removeAllItem();
         m_walkedList = AnimalCampControl.getInstance().AbilityList;
         m_mcShowTage.visible = false;
         isShow = false;
         m_mcSelect.visible = isShow;
         _loc1_ = 0;
         while(_loc1_ < m_walkedList.length)
         {
            m_dataProvider.addItem(m_walkedList[_loc1_]);
            _loc1_++;
         }
         AbilityListPanel.dataProvider = m_dataProvider;
         if(AnimalCampDataControl.showTage)
         {
            m_mcShowTage.visible = true;
            m_mcShowTage.gotoAndStop(AnimalCampDataControl.showTage);
         }
      }
      
      private function onRenderClickHandler(param1:ItemClickEvent) : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AnimalCamp";
         mainViewClass = "AnimalCampPanel";
      }
      
      private function onGO(param1:MouseEvent) : void
      {
         hide();
         KingdomModule.getInstance().closePanel();
         BeastWorldControl.getInstance().openPanel();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         isShow = false;
         m_mcSelect.visible = isShow;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
         updateText();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
         updateText();
      }
      
      private function onAbandonShow(param1:MouseEvent) : void
      {
         m_mcAbandon.visible = true;
      }
      
      public function showTime(param1:int) : void
      {
         if(param1 == 103)
         {
            m_chiItem[0].update();
         }
         if(param1 == 104)
         {
            m_chiItem[1].update();
         }
      }
      
      private function onGridDoubleClicked(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param3);
         _loc4_.specId = param2;
         if(_loc4_.ItemKind2 == 188)
         {
            m_selectGrid = param1;
            KingdomModule.getInstance().openBelongSoulPanel(param2,param3);
            refreshGridSelectEffect();
         }
         else if(_loc4_.ItemKind2 == 187)
         {
            _loc5_ = AnimalCampDataControl.getInstance().getBeastData(param2);
            if(_loc5_.curHeapNum == 1)
            {
               if(AnimalCampControl.setIndex == _loc4_.specId)
               {
                  return;
               }
               if(AnimalCampControl.checkChi1)
               {
                  m_chiItem[0].setEgg(_loc4_);
                  AnimalCampControl.setIndex = param2;
               }
               else if(AnimalCampControl.checkChi2)
               {
                  m_chiItem[1].setEgg(_loc4_);
                  AnimalCampControl.setIndex = param2;
               }
            }
            else if(AnimalCampControl.checkChi1)
            {
               m_chiItem[0].setEgg(_loc4_);
            }
            else if(AnimalCampControl.checkChi2)
            {
               m_chiItem[1].setEgg(_loc4_);
            }
         }
      }
      
      private function OnArrange(param1:MouseEvent) : void
      {
         AnimalCampSend.requestBeastBagAllData();
      }
      
      private function OnExchange(param1:MouseEvent) : void
      {
         AnimalCampControl.getInstance().openExchange();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_page > 1)
         {
            m_page = m_page - 1;
         }
         update();
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_page < m_max)
         {
            m_page = m_page + 1;
         }
         update();
      }
      
      public function refreshGridSelectEffect() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 36)
         {
            m_vecItem[_loc1_ - 1].setUnSelectEffect();
            _loc1_++;
         }
         if(m_selectGrid > 0)
         {
            m_vecItem[m_selectGrid - 1].setSelectEffect();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_page = 1;
         this.m_currentPage = this.m_tabBar.selectIndex;
         TurnWasteControl.getInstance().m_currentPage = m_currentPage;
         this.update();
      }
      
      public function update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:F_GridPack = null;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         var _loc4_:int = 0;
         switch(m_currentPage - 1)
         {
            case 0:
               _loc5_ = AnimalCampDataControl.getInstance().g_allBeastBag;
               break;
            case 1:
               _loc5_ = AnimalCampDataControl.getInstance().g_eggBag;
               break;
            case 2:
               _loc5_ = AnimalCampDataControl.getInstance().g_beastBag;
               break;
            case 3:
               _loc5_ = AnimalCampDataControl.getInstance().g_otherBag;
         }
         if(m_currentPage == 1)
         {
            m_max = int(AnimalCampDataControl.getInstance().g_bagNum / 36) + 1;
         }
         else
         {
            m_max = int(_loc5_.length / 36) + 1;
         }
         _loc3_ = 0;
         while(_loc3_ < 36)
         {
            if(_loc3_ < 2)
            {
               m_chiItem[_loc3_].update();
            }
            _loc4_ = (m_page - 1) * 36 + _loc3_;
            _loc1_ = m_vecItem[_loc3_];
            if(_loc4_ < 300 && _loc5_)
            {
               _loc1_.visible = true;
               _loc2_ = _loc5_[_loc4_];
               if(_loc2_)
               {
                  _loc2_.father = 1;
               }
               if(_loc2_ && _loc2_.beastAbility >= 20)
               {
                  _loc2_.quality = 6;
               }
               _loc1_.addOrUpdateIcon(_loc2_,6,true);
            }
            else
            {
               _loc1_.visible = false;
            }
            _loc3_++;
         }
         m_txtPage.text = m_page + "/" + m_max;
         refreshGridSelectEffect();
         updateList();
      }
      
      public function updateText() : void
      {
         m_txt1.htmlText = "橙色：<font color=\'#00FF00\'>" + AnimalCampDataControl.num + "</font>/40";
         m_txt2.htmlText = "完美：<font color=\'#00FF00\'>" + AnimalCampDataControl.greatnum + "</font>/120";
         m_txt1.visible = true;
         m_txt2.visible = true;
      }
   }
}

