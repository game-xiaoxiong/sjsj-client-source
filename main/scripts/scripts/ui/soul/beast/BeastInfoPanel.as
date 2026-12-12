package ui.soul.beast
{
   import Loading.LoadingConf;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.beast.BeastIntXmlData;
   import data.beast.BeastXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.soul.Send;
   import newFunc.animalCamp.AnimalCampControl;
   import newFunc.beastWordMap.BeastWorldControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newGuide.panel.Monster4StoryAnimation;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import ui.soul.SoulControl;
   import ui.soul.rebirth.SoulSealPanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.group.F_numGroup;
   import uiComponent.text.F_label;
   import uiComponent.text.F_textInput;
   import utils.ColorTool;
   import utils.StringUtil;
   import utils.TextFieldUtil;
   
   public class BeastInfoPanel extends F_displayPlugin
   {
      
      public static const ELEMETN_NAME:Array = ["","地","水","火","风","暗","雷","冰"];
      
      private var m_content:MovieClip;
      
      private var m_mcBase:MovieClip;
      
      private var m_mcAttr:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtAbility:F_label;
      
      private var m_btnRelease:SimpleButton;
      
      private var m_txtLvl:F_label;
      
      private var m_expBar:MovieClip;
      
      private var m_combatEff:F_numGroup;
      
      private var m_skillGrid:F_absGrid;
      
      private var m_mcTotalAttr:BeastAttrGrid;
      
      private var m_mcPvpRate:BeastAttrGrid;
      
      private var m_mcPvpAttr:BeastAttrGrid;
      
      private var m_btnLvl:SimpleButton;
      
      private var m_btnBroken:SimpleButton;
      
      private var m_sealPanel:SoulSealPanel;
      
      private var m_txtDesc:F_label;
      
      private var m_mcRebirth:MovieClip;
      
      private var m_txtCount:F_label;
      
      private var m_btnRebirth:SimpleButton;
      
      private var m_btnBattle:SimpleButton;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_own:int;
      
      private var m_need:int = 1;
      
      private var m_alert:Boolean;
      
      private var _soulSlotData:SoulSlotData;
      
      private var m_monsterAnimation:Monster4StoryAnimation;
      
      private var m_mcParam:MovieClip;
      
      private var m_btnSaveParam:SimpleButton;
      
      private var m_txtParam:F_textInput;
      
      private var _beastXmlData:BeastXmlData;
      
      private var _beastIntXmlData:BeastIntXmlData;
      
      private var _beastSlot:int;
      
      private var _beastData:Array;
      
      private var m_vecBattle:Vector.<MovieClip>;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_mcTips:MovieClip;
      
      private var m_mcInfo:MovieClip;
      
      private var m_btnPass:SimpleButton;
      
      private var m_btnAnimal:SimpleButton;
      
      private var m_btnShop:SimpleButton;
      
      public function BeastInfoPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcTips = m_content["fla_mcTips"];
         m_mcInfo = m_content["fla_mcInfo"];
         m_mcBase = m_mcInfo["fla_mcBase"];
         m_mcAttr = m_mcInfo["fla_mcAttr"];
         m_txtName = new F_label(m_mcBase["fla_nameTxt"]);
         m_txtAbility = new F_label(m_mcAttr["fla_txtAbility"]);
         m_txtAbility.textField.filters = TextFieldUtil.FontBorder;
         m_txtLvl = new F_label(m_mcBase["fla_lvlTxt"]);
         m_btnRelease = m_mcBase["fla_btnRelease"] as SimpleButton;
         m_combatEff = new F_numGroup(m_mcBase["fla_mcCombatEff"]);
         m_expBar = m_mcBase["fla_mcLvlBar"];
         m_expBar.gotoAndStop(0);
         m_skillGrid = new F_absGrid(1,m_mcAttr["fla_skillGrid"]);
         this.m_mcTotalAttr = new BeastAttrGrid(m_mcAttr["fla_mcTotalAttr"]);
         this.m_mcPvpRate = new BeastAttrGrid(m_mcAttr["fla_mcPvpRate"]);
         this.m_mcPvpAttr = new BeastAttrGrid(m_mcAttr["fla_mcPvpAttr"]);
         m_btnBroken = m_mcInfo["fla_btnBroken"] as SimpleButton;
         m_btnLvl = m_mcInfo["fla_btnLvelUp"] as SimpleButton;
         m_btnBattle = m_mcInfo["fla_btnBattle"] as SimpleButton;
         m_btnExchange = m_mcInfo["fla_btnExchange"] as SimpleButton;
         m_btnPass = m_mcTips["fla_mcGetWay"]["fla_btnPass"] as SimpleButton;
         m_btnAnimal = m_mcTips["fla_mcGetWay"]["fla_btnAnimal"] as SimpleButton;
         m_btnShop = m_mcTips["fla_mcGetWay"]["fla_btnShop"] as SimpleButton;
         var _loc2_:MovieClip = m_mcBase["fla_mcContainer"];
         m_monsterAnimation = new Monster4StoryAnimation();
         _loc2_.addChild(m_monsterAnimation);
         m_mcParam = m_mcInfo["fla_mcParam"];
         m_txtParam = new F_textInput(m_mcParam["fla_txtParam"]);
         m_btnSaveParam = m_mcParam["fla_btnSaveParam"] as SimpleButton;
         m_mcParam.visible = false;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            m_mcParam.visible = true;
            m_btnSaveParam.addEventListener("click",onSaveParamClick);
         }
         m_btnRelease.addEventListener("click",onReleaseClick);
         m_btnBroken.addEventListener("click",onBrokenClick);
         m_btnLvl.addEventListener("click",onlvlClick);
         m_btnBattle.addEventListener("click",onBattleClick);
         m_btnExchange.addEventListener("click",onExchangeClick);
         m_btnPass.addEventListener("click",onPassClick);
         m_btnAnimal.addEventListener("click",onAnimalClick);
         m_btnShop.addEventListener("click",onShopClick);
         m_vecChannelBtn = new Vector.<F_button>();
         m_vecBattle = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            m_vecChannelBtn.push(new F_button(m_mcInfo["fla_tabBtn" + _loc1_]));
            m_vecChannelBtn[_loc1_ - 1].index = _loc1_;
            m_vecChannelBtn[_loc1_ - 1].addEventListener("click",OnBtnChannelClicked);
            m_vecBattle.push(m_mcInfo["fla_mcBattle" + _loc1_]);
            _loc1_++;
         }
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchChannel(_loc2_.index);
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this._soulSlotData)
         {
            if(this._beastSlot != param1)
            {
               if(this._soulSlotData.ball.checkBeastBySlot(param1))
               {
                  this._beastSlot = param1;
                  this.refresh();
                  this.refreshBattleStatus();
               }
               else if(param1 > 1 && param1 + 1 > this._soulSlotData.ball.quality)
               {
                  switch(param1 - 2)
                  {
                     case 0:
                        PromptControl.getInstance().autoDestroyText("优+武魂开启魂契");
                        break;
                     case 1:
                        PromptControl.getInstance().autoDestroyText("极武魂开启血契");
                  }
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("当前没有认主天命兽");
               }
            }
         }
         m_vecChannelBtn[this._beastSlot - 1].selected = true;
      }
      
      private function onSaveParamClick(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         if(m_txtParam.text != "")
         {
            _loc2_ = m_txtParam.text.split(",");
            if(_loc2_ && _loc2_.length > 2)
            {
               m_monsterAnimation.setPosition(_loc2_);
            }
         }
      }
      
      private function onReleaseClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         _loc3_ = null;
         if(_beastData[1] == 20 && (_beastData[0] == 620011 || _beastData[0] == 620021 || _beastData[0] == 620031 || _beastData[0] == 620012 || _beastData[0] == 620033 || _beastData[0] == 620022 || _beastData[0] == 620013 || _beastData[0] == 620032 || _beastData[0] == 620023))
         {
            _loc3_ = "天命兽会被回收掉，培养材料道具返回一半，并获得<font color=\'#ff0063\'>异兽核心*100</font>，确认放生？";
         }
         else
         {
            _loc3_ = "天命兽会被回收掉，培养材料道具返回一半，确认放生？";
         }
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
         _loc2_.yesLabel = "确定";
         _loc2_.noLabel = "取消";
         _loc2_.yesCallBack = doRelease;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function doRelease() : void
      {
         Send.sendBeastRelease(SoulModel.getInstance().getCurSoulId(),_soulSlotData.ball.itemId);
      }
      
      private function onBrokenClick(param1:MouseEvent) : void
      {
         SoulControl.getInstance().getSoulPanel().openBeastBrokenPanel(_beastData);
      }
      
      private function onBattleClick(param1:MouseEvent) : void
      {
         if(this._beastSlot != this._soulSlotData.ball.beastSlot)
         {
            Send.sendBeastBattle(SoulModel.getInstance().getCurSoulId(),_soulSlotData.ball.itemId);
         }
      }
      
      private function onExchangeClick(param1:MouseEvent) : void
      {
         AnimalCampControl.getInstance().openExchange();
      }
      
      private function onlvlClick(param1:MouseEvent) : void
      {
         SoulControl.getInstance().getSoulPanel().openBeastLevelPanel(_beastData);
      }
      
      private function onPassClick(param1:MouseEvent) : void
      {
         BeastWorldControl.getInstance().openPanel();
         SoulControl.getInstance().closePanel();
      }
      
      private function onAnimalClick(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().openPanel();
         KingdomModule.getInstance().openAnimalCampPanel();
         SoulControl.getInstance().closePanel();
      }
      
      private function onShopClick(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(4,1);
         SoulControl.getInstance().closePanel();
      }
      
      public function update(param1:Boolean = false) : void
      {
         _soulSlotData = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
         if(_soulSlotData.ball.getDefaultBeastSlot() > 0)
         {
            this.refresh(param1);
            this.refreshChannel();
            this.m_mcTips.visible = false;
            this.m_mcInfo.visible = true;
         }
         else
         {
            this.m_mcTips.visible = true;
            this.m_mcInfo.visible = false;
         }
      }
      
      public function refresh(param1:Boolean = false) : void
      {
         if(_beastSlot == 0 || param1)
         {
            _beastSlot = _soulSlotData.ball.getDefaultBeastSlot();
            refreshChannelSelected();
         }
         SoulControl.getInstance().beastSlot = _beastSlot;
         _beastData = _soulSlotData.ball.getBeastInfo(_beastSlot);
         _beastXmlData = SoulModel.getInstance().getBeastBase().getValue(_beastData[0]);
         if(_beastXmlData)
         {
            this.m_monsterAnimation.resetMonsterData(_beastData[0]);
            m_skillGrid.addOrUpdateIcon(GameData.g_skillAll.getSkill(_beastXmlData.skillId));
            _beastIntXmlData = SoulModel.getInstance().getBeastInt().getValue(_beastData[2]);
            this.m_txtParam.text = _beastXmlData.scalePosition[0] + "," + _beastXmlData.scalePosition[1] + "," + _beastXmlData.scalePosition[2];
            this.refreshLvl();
         }
      }
      
      private function refreshChannelSelected() : void
      {
         for each(var _loc1_:F_button in m_vecChannelBtn)
         {
            _loc1_.selected = false;
         }
         this.m_vecChannelBtn[this._beastSlot - 1].selected = true;
      }
      
      public function refreshChannel() : void
      {
         refreshBattleMC();
         refreshChannelStatus();
         refreshBattleStatus();
      }
      
      public function refreshBattleStatus() : void
      {
         this.m_btnBattle.filters = null;
         if(this._beastSlot == this._soulSlotData.ball.beastSlot)
         {
            this.m_btnBattle.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function refreshBattleMC() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_vecBattle.length)
         {
            m_vecBattle[_loc1_].visible = _soulSlotData.ball.beastSlot == _loc1_ + 1;
            _loc1_++;
         }
      }
      
      private function refreshChannelStatus() : void
      {
         if(this._soulSlotData)
         {
            for each(var _loc1_:F_button in m_vecChannelBtn)
            {
               _loc1_.button.filters = null;
            }
            if(this._soulSlotData.ball.quality < 3)
            {
               m_vecChannelBtn[1].button.filters = ColorTool.FILTER_GREY_COLOR;
            }
            if(this._soulSlotData.ball.quality < 4)
            {
               m_vecChannelBtn[2].button.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
      
      public function refreshLvl() : void
      {
         this.m_txtLvl.text = "LV." + _beastData[3];
         var _loc1_:String = "";
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_beastData[0]);
         if(_loc2_)
         {
            _loc1_ = _loc2_.name;
         }
         var _loc5_:String = "[" + ELEMETN_NAME[_beastXmlData.element] + "]·" + _loc1_;
         this.m_txtName.htmlText = TypeSetting.nameQuality(_loc5_,_beastData[2]);
         this.m_txtAbility.htmlText = TypeSetting.nameQuality(_beastData[1].toString(),_beastData[2]);
         var _loc4_:Object = SoulControl.getInstance().getBeastLvlXml(_beastData[3] + 1);
         var _loc3_:Object = SoulControl.getInstance().getBeastLvlXml(_beastData[3]);
         var _loc6_:Array = StringUtil.extractStringToArrayWithoutEmpty(_loc3_["BreakthroughCost"]);
         if(_loc4_)
         {
            this.m_expBar.gotoAndStop(int(_beastData[4] / int(_loc3_["Exp"]) * 100));
            if(_loc6_ && _loc6_.length > 0 && _beastData[3] > _beastData[5])
            {
               this.m_btnBroken.visible = true;
               this.m_btnLvl.visible = false;
            }
            else
            {
               this.m_btnLvl.visible = true;
               this.m_btnBroken.visible = false;
            }
         }
         else
         {
            this.m_expBar.gotoAndStop(100);
            this.m_btnBroken.visible = false;
            this.m_btnLvl.visible = false;
         }
         refreshAttr();
      }
      
      private function refreshAttr() : void
      {
         var _loc3_:Number = 0;
         var _loc2_:Number = 0;
         var _loc5_:Number = 0;
         if(_beastXmlData)
         {
            _loc3_ = _beastXmlData.startParam[0] + (_beastData[3] - 1) * _beastXmlData.attrInt[0] * SoulModel.SOUL_BEAST_ABILITY[_beastData[1]];
            _loc2_ = _beastXmlData.startParam[1] + (_beastData[3] - 1) * _beastXmlData.attrInt[1] * SoulModel.SOUL_BEAST_ABILITY[_beastData[1]];
            _loc5_ = _beastXmlData.startParam[2] + (_beastData[3] - 1) * _beastXmlData.attrInt[2] * SoulModel.SOUL_BEAST_ABILITY[_beastData[1]];
         }
         var _loc6_:Number = 2000 * _beastData[1] / 20 * _beastData[3] / 20;
         var _loc7_:Number = Number(_beastIntXmlData.rate);
         var _loc4_:int = _loc7_ * 1000;
         var _loc1_:String = _loc4_ / 10 + "%";
         m_mcTotalAttr.setData([int(_loc3_),int(_loc2_),int(_loc5_),int(_loc6_)]);
         m_mcPvpAttr.setData([(int(_loc3_ * _loc7_)).toString(),(int(_loc2_ * _loc7_)).toString(),(int(_loc5_ * _loc7_)).toString(),_loc6_.toString()]);
         m_mcPvpRate.setData([_loc1_,_loc1_,_loc1_]);
         var _loc8_:int = (_loc3_ * _beastIntXmlData.rate + _loc6_ + _loc2_ * _beastIntXmlData.rate * 40 + _loc5_ * _beastIntXmlData.rate * 8) / 15;
         m_combatEff.NumValue = _loc8_;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

