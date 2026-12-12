package ui.godSelected.panel.search
{
   import cfg.Global;
   import control.TweenControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.godSelected.Send;
   import ui.commonComponent.CommonWindow;
   import ui.godSelected.GodSelectedControl;
   import ui.godSelected.panel.synth.WeaponGhostSynthBag;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class WeaponGhostSearch extends CommonWindow
   {
      
      private const bless_status_degree:Array = [0,51,81,100];
      
      private const bless_status_color:Array = ["White","Green","Blue","Purple"];
      
      private const bless_status_name:Array = ["普通","小吉","吉","大吉"];
      
      private var m_ghostBag:WeaponGhostSynthBag;
      
      private var m_power:WeaponGhostPower;
      
      private var m_tip:F_itemTip;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_btnAdd1:SimpleButton;
      
      private var m_btnAdd2:SimpleButton;
      
      private var m_icon1:F_absGrid;
      
      private var m_icon2:F_absGrid;
      
      private var m_selectFiveBoxIndex:int;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      private var m_selectSkipBoxIndex:int;
      
      private var m_checkboxGroup1:MovieClip;
      
      private var m_normal1:MovieClip;
      
      private var m_select1:MovieClip;
      
      private var m_searchButton:Vector.<WeaponGhostSearchButton>;
      
      public function WeaponGhostSearch()
      {
         super();
      }
      
      private function checkStatus(param1:int) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < bless_status_degree.length)
         {
            if(param1 < bless_status_degree[_loc2_])
            {
               break;
            }
            _loc2_++;
         }
         return _loc2_ - 1;
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "WeaponGhostSearch";
         mainViewClass = "SJ_WeaponGhost_Search";
      }
      
      override protected function abs_initChildrenName() : void
      {
         m_searchButton = new Vector.<WeaponGhostSearchButton>();
         m_searchButton.push(new WeaponGhostSearchButton(m_mainView["fla_mcGoldSearch"] as MovieClip,1));
         m_searchButton.push(new WeaponGhostSearchButton(m_mainView["fla_mcCopperSearch"] as MovieClip,3));
         m_ghostBag = new WeaponGhostSynthBag(m_mainView["fla_mcBag"] as MovieClip,true);
         m_power = new WeaponGhostPower(m_mainView["fla_mcPower"]);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动说明：</font>\n<font color=\'#00FF00\'>1.</font>普通器魂召唤，单次消耗50灵石；高级器魂召唤，单次消耗1灵玉\n<font color=\'#00FF00\'>2.</font>普通器魂累计召唤20次，必出紫色器魂；高级器魂累计召唤20次，必出金色器魂\n<font color=\'#00FF00\'>3.</font>若未达到保底次数时，已提前抽取到紫色或金色器魂，则对应的保底次数重置\n\n<font color=\'#00FF00\'>普通召唤概率说明：</font>\n1、绿色品质器魂：<font color=\'#00FF00\'>65%</font>\n2、蓝色品质器魂：<font color=\'#00FF00\'>33%</font>\n3、紫色品质器魂：<font color=\'#00FF00\'>2%</font>\n\n<font color=\'#00FF00\'>高级召唤概率说明：</font>\n1、绿色品质器魂：<font color=\'#00FF00\'>40%</font>\n2、蓝色品质器魂：<font color=\'#00FF00\'>50%</font>\n3、紫色品质器魂：<font color=\'#00FF00\'>8%</font>\n4、金色品质器魂：<font color=\'#00FF00\'>2%</font>";
         m_txtMaterial1 = m_mainView["fla_txtMaterial1"];
         m_txtMaterial1.text = "0";
         m_txtMaterial2 = m_mainView["fla_txtMaterial2"];
         m_txtMaterial2.text = "0";
         m_btnAdd1 = m_mainView["fla_btnAdd1"];
         m_btnAdd1.addEventListener("click",onAdd1);
         m_btnAdd2 = m_mainView["fla_btnAdd2"];
         m_btnAdd2.addEventListener("click",onAdd2);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(100000);
         m_icon1 = new F_absGrid(0,m_mainView["fla_mcIcon1"]);
         m_icon1.addOrUpdateIcon(_loc1_);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(100001);
         m_icon2 = new F_absGrid(0,m_mainView["fla_mcIcon2"]);
         m_icon2.addOrUpdateIcon(_loc2_);
         m_checkboxGroup = m_mainView["fla_checkBoxFive"] as MovieClip;
         m_checkboxGroup.addEventListener("click",onSelect);
         m_normal = m_checkboxGroup["normal"];
         m_normal.visible = false;
         m_select = m_checkboxGroup["select"];
         m_select.visible = false;
         m_checkboxGroup1 = m_mainView["fla_checkBoxSkip"] as MovieClip;
         m_checkboxGroup1.addEventListener("click",onSelect1);
         m_normal1 = m_checkboxGroup1["normal"];
         m_normal1.visible = false;
         m_select1 = m_checkboxGroup1["select"];
         m_select1.visible = false;
         m_selectFiveBoxIndex = 0;
         m_selectSkipBoxIndex = 0;
      }
      
      override protected function updateWhenShow() : void
      {
         Send.requestWeaponGhostSearchData();
         this.onUpdate();
         this.abs_addInit();
         updateWhenMainDataChange();
      }
      
      override protected function abs_addInit() : void
      {
         Global.g_LocalEvents.addEventListener("WeaponGhostSearchResult",onSearchResult);
         Global.g_LocalEvents.addEventListener("WeaponGhostSearchTimes",onUpdate);
         Global.g_LocalEvents.addEventListener("WeaponGhostBagChange",onUpdateBag);
         TweenControl.getInstance().addTween(m_ghostBag);
         m_power.addInit();
      }
      
      override protected function abs_removeInit() : void
      {
         Global.g_LocalEvents.removeEventListener("WeaponGhostSearchResult",onSearchResult);
         Global.g_LocalEvents.removeEventListener("WeaponGhostSearchTimes",onUpdate);
         Global.g_LocalEvents.removeEventListener("WeaponGhostBagChange",onUpdateBag);
         TweenControl.getInstance().removeTween(m_ghostBag);
         m_power.removeInit();
         onStop();
      }
      
      private function onBless(param1:MouseEvent) : void
      {
         if(!GodSelectedControl.getInstance().isSearching)
         {
            GodSelectedControl.getInstance().useBless = !GodSelectedControl.getInstance().useBless;
            if(GodSelectedControl.getInstance().useBless)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("使用猫猫的祝福，可以提升获得稀有器灵的获得概率");
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("关闭猫猫的祝福");
            }
            this.updateBlessStatus();
         }
      }
      
      private function onSearchResult(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter) - 1;
         if(_loc2_ == 2)
         {
            _loc2_ = 1;
         }
         if(m_searchButton[_loc2_])
         {
            m_searchButton[_loc2_].startMC_Open();
         }
      }
      
      private function updateBlessStatus() : void
      {
         var _loc1_:WeaponGhostSearchButton = null;
         for each(_loc1_ in m_searchButton)
         {
            _loc1_.playMC_Idle();
         }
      }
      
      private function onStop() : void
      {
         var _loc1_:WeaponGhostSearchButton = null;
         for each(_loc1_ in m_searchButton)
         {
            _loc1_.stopMC_Idle();
         }
      }
      
      private function onUpdate(param1:LocalEvent = null) : void
      {
         this.updateBlessStatus();
         for each(var _loc2_:WeaponGhostSearchButton in m_searchButton)
         {
            _loc2_.updateLotteryText();
         }
         m_txtMaterial1.text = GodSelectedControl.getInstance().m_stone1;
         m_txtMaterial2.text = GodSelectedControl.getInstance().m_stone2;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         onUpdateBag(null);
         for each(var _loc1_:WeaponGhostSearchButton in m_searchButton)
         {
            _loc1_.setSearchMode(m_selectFiveBoxIndex == 1);
         }
         if(m_selectFiveBoxIndex)
         {
            m_select.visible = true;
            m_normal.visible = false;
         }
         else
         {
            m_select.visible = false;
            m_normal.visible = true;
         }
         if(m_selectSkipBoxIndex)
         {
            m_select1.visible = true;
            m_normal1.visible = false;
         }
         else
         {
            m_select1.visible = false;
            m_normal1.visible = true;
         }
         GodSelectedControl.getInstance().searchSkipAnim = m_selectSkipBoxIndex;
      }
      
      private function onUpdateBag(param1:LocalEvent) : void
      {
         m_ghostBag.refreshAll();
         m_power.updatePower();
      }
      
      private function onAdd1(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByPropId(100002);
         if(_loc2_)
         {
            _loc3_ = GameData.g_propList.getProp(_loc2_.prop.itemId);
            ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
         }
      }
      
      private function onAdd2(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByPropId(100001);
         if(_loc2_)
         {
            _loc3_ = GameData.g_propList.getProp(_loc2_.prop.itemId);
            ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
         }
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectFiveBoxIndex = m_selectFiveBoxIndex == 1 ? 0 : 1;
         updateWhenMainDataChange();
      }
      
      private function onSelect1(param1:MouseEvent) : void
      {
         m_selectSkipBoxIndex = m_selectSkipBoxIndex == 1 ? 0 : 1;
         updateWhenMainDataChange();
      }
      
      public function setSearchFinish() : void
      {
         var _loc1_:WeaponGhostSearchButton = null;
         for each(_loc1_ in m_searchButton)
         {
            _loc1_.setSearchBtn(true);
         }
      }
   }
}

