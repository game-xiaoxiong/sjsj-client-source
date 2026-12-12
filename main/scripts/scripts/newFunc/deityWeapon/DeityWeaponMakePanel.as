package newFunc.deityWeapon
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.DeityWeaponXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_godWeaponFrame;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class DeityWeaponMakePanel extends CommonWindow
   {
      
      public static var HOLE_STONE_ITEM:int = 540025;
      
      private static var LIST_NUM:int = 4;
      
      public static var HOLE_SUCCSE_RATE:Array = [0,100,70,30];
      
      public static var HOLE_STONE_COST:Array = [0,1,2,3];
      
      public static var HOLE_WEAPON_COST:Array = [0,1,2,2];
      
      public static var HOLE_NEED_QUALITY:Array = [0,3,3,4];
      
      private var m_btnMake:SimpleButton;
      
      private var m_btnBag:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_mcWeaponShow:F_godWeaponFrame;
      
      private var m_materialVec:Vector.<F_absGrid>;
      
      private var m_paperItem:F_absGrid;
      
      private var m_luckItem:F_absGrid;
      
      private var m_weaponVec:Vector.<DeityWeaponMakeGrid>;
      
      private var m_weaponList:Array;
      
      private var m_weaponXml:DeityWeaponXmlData;
      
      private var m_weaponData:DeityWeaponData;
      
      public var soulId:int;
      
      private var m_luckItemId:int = 0;
      
      public var _materialEnough:Boolean;
      
      public var _luckEnough:Boolean;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_mcMake:MovieClip;
      
      private var m_mcHole:MovieClip;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_txtRate:F_label;
      
      private var m_weaponItem:F_absGrid;
      
      private var m_stonItem:F_absGrid;
      
      private var m_holeVec:Vector.<DeityWeaponHoleGrid>;
      
      public var _stoneEnough:Boolean;
      
      public var _weaponEnough:Boolean;
      
      private var m_holeWeaponAlert:Boolean;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_tabIndex:int = 1;
      
      private var kSoulData:SoulSlotData;
      
      private var soulXmlData:SoulSlotXmlData;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_pageSize:int = 4;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_selectIndex:int = 0;
      
      private var m_mcTab:MovieClip;
      
      private var m_mcEffect:MovieClip;
      
      private var m_materialCostMoney:int;
      
      private var m_luckCostMoney:int;
      
      private var m_txtCostMoney:F_label;
      
      private var m_quickCheckboxGroup:F_checkBoxGroup;
      
      private var m_selectQuickBoxIndex:int;
      
      private var m_mcQuick:MovieClip;
      
      private var m_isQuickMake:Boolean;
      
      private var m_txtBlueProtect:F_label;
      
      private var m_txtPurPleProtect:F_label;
      
      public function DeityWeaponMakePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:F_absGrid = null;
         var _loc3_:int = 0;
         var _loc2_:DeityWeaponMakeGrid = null;
         _loc3_ = 0;
         var _loc4_:DeityWeaponHoleGrid = null;
         _loc3_ = 0;
         _loc3_ = 0;
         super.abs_initChildrenName();
         m_mainView.x = 205;
         m_mainView.y = 55;
         m_mcMake = m_mainView["fla_mcMake"];
         m_mcHole = m_mainView["fla_mcOpenHole"];
         m_mcHole.visible = false;
         m_txtName = new F_label(m_mainView["fla_txtSoulName"]);
         m_btnMake = m_mcMake["fla_btnMake"] as SimpleButton;
         m_btnBag = m_mainView["fla_btnBag"] as SimpleButton;
         m_btnMake.addEventListener("click",this.onMakeClick);
         m_btnBag.addEventListener("click",onBagClick);
         m_mcWeaponShow = new F_godWeaponFrame(m_mainView["fla_mcAvatarHolder"]);
         m_mcTab = m_mainView["fla_mcTab"];
         m_mcTab.gotoAndStop(2);
         m_mcEffect = m_mainView["fla_mcEffect"];
         m_mcEffect.visible = false;
         var _loc5_:MovieClip = m_mainView["fla_mcPage"] as MovieClip;
         m_btnPre = _loc5_["fla_btnPrePage"] as SimpleButton;
         m_btnNext = _loc5_["fla_btnNextPage"] as SimpleButton;
         m_txtPageNum = new F_label(_loc5_["fla_textPage"] as TextField);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         var _loc1_:MovieClip = m_mcMake["fla_mcMaterial"];
         m_materialVec = new Vector.<F_absGrid>();
         _loc3_ = 1;
         while(_loc3_ < 4)
         {
            _loc6_ = new F_absGrid(_loc3_,_loc1_["fla_mcMaterialItem" + _loc3_]);
            m_materialVec.push(_loc6_);
            _loc3_++;
         }
         m_paperItem = new F_absGrid(1,m_mcMake["fla_mcPaperItem"]);
         m_luckItem = new F_absGrid(1,m_mcMake["fla_mcLuckItem"]);
         m_weaponVec = new Vector.<DeityWeaponMakeGrid>();
         _loc3_ = 1;
         while(_loc3_ < 5)
         {
            _loc2_ = new DeityWeaponMakeGrid(_loc3_,m_mainView["fla_mcWeapon" + _loc3_]);
            m_weaponVec.push(_loc2_);
            _loc3_++;
         }
         m_checkboxGroup = new F_checkBoxGroup();
         m_checkboxGroup.pushCheckBoxMc(m_mcMake["fla_checkBox"] as MovieClip);
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.cleanSelected();
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         this.m_mcQuick = m_mcMake["fla_mcQuick"];
         this.m_mcQuick.visible = false;
         this.m_txtCostMoney = new F_label(m_mcQuick["fla_txtCostMoney"] as TextField);
         m_quickCheckboxGroup = new F_checkBoxGroup();
         m_quickCheckboxGroup.pushCheckBoxMc(m_mcQuick["fla_quickCheckBox"] as MovieClip);
         m_quickCheckboxGroup.selectLimit = 1;
         m_quickCheckboxGroup.cleanSelected();
         m_quickCheckboxGroup.addEventListener("click",onQuickCheckBoxClick);
         m_txtBlueProtect = new F_label(m_mcMake["fla_mcProtect"]["fla_txtBlueProtect"] as TextField);
         m_txtPurPleProtect = new F_label(m_mcMake["fla_mcProtect"]["fla_txtPurpleProtect"] as TextField);
         m_holeVec = new Vector.<DeityWeaponHoleGrid>();
         _loc3_ = 1;
         while(_loc3_ < 4)
         {
            _loc4_ = new DeityWeaponHoleGrid(_loc3_,m_mcHole["fla_mcHole" + _loc3_]);
            m_holeVec.push(_loc4_);
            _loc3_++;
         }
         m_vecTabBtn = new Vector.<F_button>();
         _loc3_ = 1;
         while(_loc3_ < 3)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_tabBtn" + _loc3_]));
            m_vecTabBtn[_loc3_ - 1].index = _loc3_;
            m_vecTabBtn[_loc3_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc3_++;
         }
         refreshTabStatus();
         m_weaponItem = new F_absGrid(1,m_mcHole["fla_weaponItem"]);
         m_stonItem = new F_absGrid(1,m_mcHole["fla_stonItem"]);
         m_btnOpen = m_mcHole["fla_btnOpen"] as SimpleButton;
         m_btnOpen.addEventListener("click",onOpenClick);
         m_txtRate = new F_label(m_mcHole["fla_txtRate"]);
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 400;
      }
      
      private function changeTips() : void
      {
         if(this.m_tabIndex == 1)
         {
            m_tip.tipWidth = 390;
            m_tip.tipContent = "1、神兵开孔：极神兵最多可开3孔，优+神兵最多开2孔，其它品质神兵不可开孔\n2、开孔需要消耗神兵和开孔石，开孔失败神兵不消失，开孔石消失\n开1孔成功率：100% 消耗优＋神兵：1把，开孔石1颗\n开2孔成功率：70%  消耗优＋神兵：2把，开孔石2颗\n开3孔成功率：30%  消耗极神兵：2把，开孔石3颗\n3、本命神兵开孔，使用同武魂的任何一把对应品质神兵都可\n4、神兵有镶嵌星魂石，不能用来做开孔材料\n\n镶嵌和拆卸说明：\n1、未满100级武魂佩戴镶嵌星魂石的神兵无属性加成\n2、神兵开孔后可镶嵌星魂石，1-5级都可以镶嵌\n3、镶嵌的星魂石属性会附加到神兵上，佩戴后生效\n4、星魂石拆卸需要消耗魂石拆卸符";
         }
         else
         {
            m_tip.tipWidth = 320;
            m_tip.tipContent = "1、天地宝鉴和远航副本可收集打造材料，在此处打造神兵\n2、勾选使用专属幸运道具可提升打造极神兵的概率（+5%）\n3、具体概率：\n60%--一般\n30.5%--良\n6.5%--优\n3%（幸运道具+5%）--极\n\n打造保底\n1、同一把优+神兵每打造15次保底出1个\n2、同一把极神兵每打造33次保底出1个\n3、打造成功对应品质神兵保底从新开始计算\n4、打造出极神兵优+保底也会从新开始计算\n5、使用幸运道具增加极的打造概率，增加1点幸运\n6、幸运达到13，使用幸运材料打造必定出极神兵";
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(_loc2_ == m_selectBoxIndex)
         {
            m_selectBoxIndex = 0;
            m_checkboxGroup.cleanSelected();
         }
         else
         {
            m_selectBoxIndex = _loc2_;
         }
         this.refreshMakeProtect();
         this.showLuckCostMoney();
         this.showTotalCostMoney();
      }
      
      private function onQuickCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_quickCheckboxGroup.firstSelectedItem());
         if(_loc2_ == this.m_selectQuickBoxIndex)
         {
            m_selectQuickBoxIndex = 0;
            m_quickCheckboxGroup.cleanSelected();
         }
         else
         {
            m_selectQuickBoxIndex = _loc2_;
         }
         this.showTotalCostMoney();
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchTab(_loc2_.index);
      }
      
      public function switchTab(param1:int) : void
      {
         if(param1 == 1)
         {
            this.kSoulData = SoulModel.getInstance().curShowSoul;
            m_weaponList = DeityWeaponControl.getInstance().getHoleDeityWeaponList(this.kSoulData);
            if(m_weaponList.length == 0)
            {
               PromptControl.getInstance().autoDestroyText("当前没有符合开孔的神兵");
               return;
            }
         }
         this.m_curPage = 1;
         this.m_tabIndex = param1;
         if(m_vecTabBtn)
         {
            refreshTabStatus();
            this.update();
         }
      }
      
      private function refreshTabStatus() : void
      {
         for each(var _loc1_:F_button in m_vecTabBtn)
         {
            _loc1_.selected = false;
         }
         m_vecTabBtn[this.m_tabIndex - 1].selected = true;
      }
      
      private function onMakeClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(this.m_isQuickMake)
         {
            _loc2_ = "将消耗<font color=\'#ff0000\'>" + (this.m_luckCostMoney + this.m_materialCostMoney) + "元宝</font>直接购买打造材料，确认进行神兵打造？";
            _loc3_ = new PromptMsgCanCallBack(_loc2_,"提示",4);
            _loc3_.yesLabel = "确定";
            _loc3_.yesCallBack = playEffect;
            _loc3_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else
         {
            if(!_materialEnough)
            {
               PromptControl.getInstance().autoDestroyText("材料道具不足");
               return;
            }
            if(this.m_checkboxGroup.getSelectedArr().length > 0 && !this._luckEnough)
            {
               PromptControl.getInstance().autoDestroyText("幸运道具不足");
               return;
            }
            this.playEffect();
         }
      }
      
      private function playEffect() : void
      {
         var onHiden:*;
         var onSend:*;
         if(this.m_mcEffect && !this.m_mcEffect.visible)
         {
            onHiden = function():void
            {
               m_mcEffect.visible = false;
               m_mcEffect.gotoAndStop(1);
            };
            onSend = function():void
            {
               var _loc1_:int = 0;
               if(m_tabIndex == 1)
               {
                  DeityWeaponSend.sendHoleOpen(m_weaponData.specId,kSoulData.slotId);
               }
               else
               {
                  _loc1_ = m_luckCostMoney + m_materialCostMoney;
                  if(m_selectBoxIndex > 0)
                  {
                     DeityWeaponSend.sendWeaponMake(m_weaponXml.weaponId,m_luckItemId,_loc1_);
                  }
                  else
                  {
                     DeityWeaponSend.sendWeaponMake(m_weaponXml.weaponId,0,_loc1_);
                  }
               }
            };
            m_mcEffect.addFrameScript(m_mcEffect.totalFrames - 1,onHiden);
            m_mcEffect.visible = true;
            m_mcEffect.gotoAndPlay(1);
            m_mcEffect.addFrameScript(m_mcEffect.totalFrames - 8,onSend);
         }
      }
      
      private function onOpenClick(param1:MouseEvent) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc2_:MallData = null;
         var _loc3_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         if(this.m_weaponData.quality == 3 && this.m_weaponData.holeOpenCount == 2 || this.m_weaponData.holeOpenCount == 3)
         {
            PromptControl.getInstance().autoDestroyText("神兵开孔数量已达上限");
            return;
         }
         if(!_weaponEnough)
         {
            PromptControl.getInstance().autoDestroyText("神兵道具不足");
            return;
         }
         if(!_stoneEnough)
         {
            PromptControl.getInstance().autoDestroyText("开孔石道具不足");
            _loc5_ = GameData.g_propList.getProp(HOLE_STONE_ITEM);
            _loc2_ = MallDataControl.getInstance().getMallDataById(HOLE_STONE_ITEM);
            ShopControl.getInstance().openBuyWindow(_loc5_,0,0,_loc2_,true);
            return;
         }
         if(this.m_holeWeaponAlert)
         {
            _loc3_ = "你消耗的神兵已开过孔了，是否确认当开孔材料吗？确认则消失，取消则不开孔？";
            _loc4_ = new PromptMsgCanCallBack(_loc3_,"提示",4);
            _loc4_.yesLabel = "确定";
            _loc4_.yesCallBack = doOpenHole;
            _loc4_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
         else
         {
            doOpenHole();
         }
      }
      
      private function doOpenHole() : void
      {
         playEffect();
      }
      
      private function onBagClick(param1:MouseEvent) : void
      {
         DeityWeaponControl.getInstance().openBagPanel();
      }
      
      private function setDefaultHoleWeaponData() : void
      {
         var _loc1_:DeityWeaponData = null;
         var _loc2_:int = 0;
         if(m_weaponList && m_weaponList.length > 0)
         {
            this.m_weaponData = m_weaponList[0];
         }
         _loc2_ = 0;
         while(_loc2_ < m_weaponList.length)
         {
            _loc1_ = m_weaponList[_loc2_];
            if(_loc1_.isWear == 1)
            {
               this.m_weaponData = _loc1_;
               break;
            }
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:SoulSlotXmlData = null;
         if(m_mainView)
         {
            switch(this.m_tabIndex - 1)
            {
               case 0:
                  this.kSoulData = SoulModel.getInstance().curShowSoul;
                  soulXmlData = GameData.g_soulKeyBox.getValue(this.kSoulData.itemId);
                  m_weaponList = DeityWeaponControl.getInstance().getHoleDeityWeaponList(this.kSoulData);
                  this.setDefaultHoleWeaponData();
                  this.refreshSelectHoleWeapon();
                  this.refreshDeityWeaponList();
                  this.selectHoleWeapon(this.m_selectIndex);
                  break;
               case 1:
                  m_weaponList = DeityWeaponControl.getInstance().getMakeWeaponList(soulId);
                  _materialEnough = true;
                  m_luckItemId = 0;
                  _luckEnough = false;
                  this.m_luckCostMoney = 0;
                  this.m_materialCostMoney = 0;
                  m_checkboxGroup.cleanSelected();
                  this.m_quickCheckboxGroup.cleanSelected();
                  refreshDeityWeaponList();
                  this.showMakeWeaponInfo(1);
                  m_selectBoxIndex = 0;
            }
            _loc1_ = GameData.g_soulKeyBox.getValue(soulId);
            m_txtName.text = _loc1_.name;
            this.m_mcMake.visible = this.m_tabIndex == 2;
            this.m_mcHole.visible = this.m_tabIndex == 1;
            this.changeTips();
            m_mcTab.gotoAndStop(this.m_tabIndex);
         }
      }
      
      private function refreshDeityWeaponList() : void
      {
         if(m_weaponList.length % this.m_pageSize == 0)
         {
            this.m_maxPage = m_weaponList.length / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(m_weaponList.length / this.m_pageSize) + 1;
         }
         if(this.m_curPage > this.m_maxPage)
         {
            this.m_curPage = this.m_maxPage;
         }
         this.refreshPage();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
            selectFirstGrid();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
            selectFirstGrid();
         }
      }
      
      private function selectFirstGrid() : void
      {
         var _loc1_:DeityWeaponMakeGrid = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_weaponVec.length)
         {
            _loc1_ = m_weaponVec[_loc2_];
            if(_loc1_)
            {
               if(_loc2_ == 0)
               {
                  _loc1_.updateClickStatus(true);
                  _loc1_.onMouseClick(null);
               }
               else
               {
                  _loc1_.updateClickStatus(false);
               }
            }
            _loc2_++;
         }
      }
      
      private function refreshPage() : void
      {
         var _loc1_:DeityWeaponMakeGrid = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= this.m_pageSize)
         {
            _loc3_ = (this.m_curPage - 1) * this.m_pageSize + _loc2_ - 1;
            _loc1_ = m_weaponVec[_loc2_ - 1];
            if(this.m_tabIndex == 1)
            {
               _loc1_.setDeityWeapon(this.m_weaponList[_loc3_]);
            }
            else
            {
               _loc1_.setData(this.m_weaponList[_loc3_]);
            }
            _loc2_++;
         }
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
      }
      
      public function updateMaterial() : void
      {
         if(this.m_tabIndex == 1)
         {
            this.refreshHoleStoneCost();
         }
         else
         {
            this.m_luckCostMoney = 0;
            this.m_materialCostMoney = 0;
            this._luckEnough = false;
            this._materialEnough = true;
            refreshCostItemCount();
            this.showAbsGrid(m_weaponXml.makePaper[0],this.m_paperItem);
            this.showLuckItem();
            this.refreshMakeProtect();
         }
      }
      
      public function selectMakeWeapon(param1:int) : void
      {
         var _loc3_:DeityWeaponMakeGrid = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < LIST_NUM)
         {
            _loc3_ = this.m_weaponVec[_loc2_];
            _loc3_.updateClickStatus(param1 == _loc2_ + 1);
            _loc2_++;
         }
         this.showMakeWeaponInfo(param1);
      }
      
      public function showMakeWeaponInfo(param1:int) : void
      {
         m_weaponXml = this.m_weaponList[param1 - 1];
         if(m_weaponXml)
         {
            m_mcWeaponShow.setAvatar(m_weaponXml.avatarRes,43,10);
            DeityWeaponSend.sendGetWeaponMakeProtect(m_weaponXml.weaponId);
            this.updateMaterial();
         }
      }
      
      public function refreshCostItemCount() : void
      {
         var _loc5_:F_absGrid = null;
         var _loc2_:* = null;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc5_ = m_materialVec[_loc3_];
            _loc1_ = m_weaponXml.makeMaterial[_loc3_];
            this.showAbsGrid(_loc1_,_loc5_);
            _loc3_++;
         }
      }
      
      private function showLuckItem() : void
      {
         var _loc1_:int = DeityWeaponControl.getInstance().checkCanUseLuckItem(m_weaponXml.weaponId);
         if(_loc1_ > 0)
         {
            m_luckItemId = _loc1_;
            this.showAbsGrid([_loc1_,1],this.m_luckItem,true);
         }
         this.m_luckItem.visible = _loc1_ > 0;
         this.showLuckCostMoney();
         this.showTotalCostMoney();
      }
      
      private function showLuckCostMoney() : void
      {
         var _loc1_:MallData = null;
         this.m_luckCostMoney = 0;
         if(this.m_checkboxGroup.getSelectedArr().length > 0)
         {
            if(!this._luckEnough)
            {
               _loc1_ = MallDataControl.getInstance().getMallDataById(m_luckItemId);
               if(_loc1_)
               {
                  this.m_luckCostMoney = _loc1_.price;
               }
            }
         }
      }
      
      private function showTotalCostMoney() : void
      {
         this.m_isQuickMake = false;
         this.m_mcQuick.visible = this.m_luckCostMoney + this.m_materialCostMoney > 0;
         if(this.m_mcQuick.visible)
         {
            this.m_txtCostMoney.htmlText = "消耗<font color=\'#ff0000\'>" + (this.m_luckCostMoney + this.m_materialCostMoney) + "元宝</font>进行快捷打造";
            this.m_isQuickMake = this.m_quickCheckboxGroup.getSelectedArr().length > 0;
         }
      }
      
      private function showAbsGrid(param1:Array, param2:F_absGrid, param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:PropBaseData = null;
         if(param1)
         {
            _loc5_ = 0;
            _loc4_ = GameData.g_propList.getProp(param1[0]);
            _loc5_ = WeaponMaterialDataControl.getInstance().getItemCount(_loc4_.itemId);
            if(param3)
            {
               _loc4_.curHeapNum = _loc5_;
               param2.addOrUpdateIcon(_loc4_);
            }
            else
            {
               param2.addOrUpdateIcon(_loc4_);
               param2.setForceIconText(_loc5_ + "/" + param1[1]);
            }
            if(_loc5_ >= int(param1[1]))
            {
               param2.content.filters = null;
               if(param3)
               {
                  _luckEnough = true;
               }
            }
            else
            {
               param2.content.filters = ColorTool.FILTER_GREY_COLOR;
               if(!param3)
               {
                  _materialEnough = false;
                  this.refreshCostMoney(_loc4_.itemId,int(param1[1]) - _loc5_);
               }
            }
         }
         else
         {
            param2.addOrUpdateIcon(null);
         }
      }
      
      private function refreshCostMoney(param1:int, param2:*) : void
      {
         var _loc3_:MallData = null;
         _loc3_ = MallDataControl.getInstance().getMallDataById(param1);
         if(_loc3_)
         {
            this.m_materialCostMoney += _loc3_.price * param2;
         }
      }
      
      public function selectHoleWeapon(param1:int, param2:Boolean = false) : void
      {
         var _loc4_:DeityWeaponMakeGrid = null;
         var _loc3_:int = 0;
         var _loc5_:int = (param1 - 1) % 4;
         _loc3_ = 0;
         while(_loc3_ < LIST_NUM)
         {
            _loc4_ = this.m_weaponVec[_loc3_];
            _loc4_.updateClickStatus(_loc5_ == _loc3_);
            _loc3_++;
         }
         if(param2)
         {
            param1 = (this.m_curPage - 1) * LIST_NUM + param1;
         }
         this.showHoleWeapon(param1);
      }
      
      public function showHoleWeapon(param1:int) : void
      {
         m_weaponData = this.m_weaponList[param1 - 1];
         refreshHoleWeaponInfo();
      }
      
      public function refreshHoleWeaponInfo() : void
      {
         if(this.m_weaponData)
         {
            m_weaponXml = SoulModel.getInstance().getDeityWeapon().getValue(this.m_weaponData.itemId);
            if(m_weaponXml)
            {
               m_mcWeaponShow.setAvatar(m_weaponXml.avatarRes,43,10);
            }
            else if((soulXmlData.awakeType == 2 || soulXmlData.awakeMode == 2) && kSoulData.ball.awakeLevel >= 0)
            {
               m_mcWeaponShow.resetSoul(kSoulData.itemId * 100 + 10,kSoulData.ball.activeDoubleShape == 1);
            }
            else
            {
               m_mcWeaponShow.resetSoul(kSoulData.itemId,kSoulData.ball.activeDoubleShape == 1);
            }
            this.refreshHoleStoneCost();
            this.refreshHoleWeaponCost();
            this.refreshHoleList();
            m_txtRate.text = "开孔成功率：" + HOLE_SUCCSE_RATE[this.getNextHole()] + "%";
         }
      }
      
      public function refreshHoleWeaponList() : void
      {
         m_weaponList = DeityWeaponControl.getInstance().getHoleDeityWeaponList(this.kSoulData);
         this.refreshSelectHoleWeapon();
         this.refreshDeityWeaponList();
         this.selectHoleWeapon(this.m_selectIndex);
      }
      
      private function refreshSelectHoleWeapon() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_weaponList.length)
         {
            if(this.m_weaponData.specId == (m_weaponList[_loc1_] as DeityWeaponData).specId)
            {
               this.m_selectIndex = _loc1_ + 1;
               this.m_curPage = _loc1_ / LIST_NUM + 1;
               break;
            }
            _loc1_++;
         }
      }
      
      private function getNextHole() : int
      {
         var _loc1_:int = this.m_weaponData.holeOpenCount + 1;
         var _loc2_:int = 3;
         if(this.m_weaponData.quality == 3)
         {
            _loc2_ = 2;
         }
         if(_loc1_ > _loc2_)
         {
            return _loc2_;
         }
         return _loc1_;
      }
      
      public function refreshHoleStoneCost() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(HOLE_STONE_COST[getNextHole()]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(HOLE_STONE_ITEM);
         this.m_stonItem.addOrUpdateIcon(_loc1_);
         if(_loc1_)
         {
            _loc2_ = WeaponMaterialDataControl.getInstance().getItemCount(HOLE_STONE_ITEM);
            m_stonItem.setForceIconText(_loc2_ + "/" + _loc3_);
         }
         if(_loc2_ >= _loc3_)
         {
            _stoneEnough = true;
            m_stonItem.content.filters = null;
         }
         else
         {
            _stoneEnough = false;
            m_stonItem.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function refreshHoleWeaponCost() : void
      {
         this.m_holeWeaponAlert = false;
         var _loc4_:int = DeityWeaponControl.getInstance().getHoleWeaponItemId(this.m_weaponData,this.kSoulData);
         var _loc2_:int = DeityWeaponControl.getInstance().getHoleWeaponItemCount(_loc4_,HOLE_NEED_QUALITY[getNextHole()],this.m_weaponData.specId);
         var _loc3_:int = int(HOLE_WEAPON_COST[getNextHole()]);
         if(_loc2_ < _loc3_)
         {
            this.m_holeWeaponAlert = true;
            _loc2_ = DeityWeaponControl.getInstance().getHoleWeaponItemCount(_loc4_,HOLE_NEED_QUALITY[getNextHole()],this.m_weaponData.specId,true);
         }
         var _loc1_:PropBaseData = GameData.g_propList.getProp(_loc4_);
         if(_loc1_)
         {
            _loc1_.quality = HOLE_NEED_QUALITY[getNextHole()];
            this.m_weaponItem.addOrUpdateIcon(_loc1_);
            m_weaponItem.setForceIconText(_loc2_ + "/" + _loc3_);
         }
         if(_loc2_ >= _loc3_)
         {
            _weaponEnough = true;
            m_weaponItem.content.filters = null;
         }
         else
         {
            _weaponEnough = false;
            m_weaponItem.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function refreshHoleList() : void
      {
         var _loc2_:DeityWeaponHoleGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_holeVec.length)
         {
            _loc2_ = m_holeVec[_loc1_];
            _loc2_.setData(this.m_weaponData);
            _loc1_++;
         }
      }
      
      public function refreshMakeProtect() : void
      {
         if(this.m_mainView)
         {
            if(this.m_checkboxGroup.getSelectedArr().length == 0)
            {
               this.m_txtBlueProtect.text = DeityWeaponControl.getInstance().blueProtect + "/15";
               this.m_txtPurPleProtect.text = DeityWeaponControl.getInstance().purpleProtect + "/33";
            }
            else
            {
               this.m_txtBlueProtect.text = DeityWeaponControl.getInstance().luckBlueProtect + "/7";
               this.m_txtPurPleProtect.text = DeityWeaponControl.getInstance().luckPurpleProtect + "/13";
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DeityWeaponMake";
         mainViewClass = "DeityWeaponMakePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         this.m_curPage = 0;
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

