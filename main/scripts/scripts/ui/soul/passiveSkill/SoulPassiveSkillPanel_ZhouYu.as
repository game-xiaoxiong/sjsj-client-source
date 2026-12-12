package ui.soul.passiveSkill
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import net.protocol.passiveskill.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.StringUtil;
   import utils.easing.TweenUtil;
   
   public class SoulPassiveSkillPanel_ZhouYu extends CommonWindow
   {
      
      private var m_mcBg:MovieClip;
      
      private var m_mcModel:MovieClip;
      
      private var m_mcPhase:MovieClip;
      
      private var m_mcLevel:MovieClip;
      
      private var m_phaseVec:Vector.<MovieClip>;
      
      private var m_mcTime:MovieClip;
      
      private var m_mcBar:MovieClip;
      
      private var m_txtTime:F_label;
      
      private var m_mcMaxLvl:MovieClip;
      
      private var m_btnSpeed:SimpleButton;
      
      private var m_mcIngest:MovieClip;
      
      private var m_material:F_absGrid;
      
      private var m_skill:F_absGrid;
      
      private var m_btnIngest:SimpleButton;
      
      private var m_txtNum:F_label;
      
      private var m_useItemPanel:SelectSpeedItemPanel;
      
      private var m_needBuy:Boolean;
      
      private var m_totalCDTime:int;
      
      private var m_deltaTime:int = 0;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_btnBackPack:SimpleButton;
      
      private var m_effectVec:Vector.<MovieClip>;
      
      private var m_effectVec1:Vector.<MovieClip>;
      
      private var m_shopId:int;
      
      public function SoulPassiveSkillPanel_ZhouYu()
      {
         super();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function onSpeedClick(param1:MouseEvent) : void
      {
         this.m_useItemPanel.refresh();
         this.m_useItemPanel.visible = true;
      }
      
      private function onSmallComplete(param1:*) : void
      {
         TweenUtil.tweenTo(m_mcModel,0.8,{
            "delay":0.3,
            "scaleX":1,
            "scaleY":1,
            "onComplete":onBigComplete
         });
      }
      
      private function onBigComplete(param1:*) : void
      {
         TweenUtil.tweenTo(m_mcModel,0.8,{
            "delay":0.3,
            "scaleX":0.95,
            "scaleY":0.95,
            "onComplete":onSmallComplete
         });
      }
      
      private function onIngestClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         if(PassiveSkillControl.getInstance().currLvl == 4)
         {
            PromptControl.getInstance().autoDestroyText("已满级");
            return;
         }
         if(this.m_needBuy)
         {
            PromptControl.getInstance().autoDestroyText("道具不足");
            _loc2_ = MallDataControl.getInstance().getMallDataByIdAndMoney(m_shopId,3);
            ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
            return;
         }
         Send.sendIngestAwakePassiveSkill(SoulModel.getInstance().curShowSoul);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         this.x = 295;
         this.y = 25;
         m_mcBg = m_mainView["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcModel = m_mainView["fla_mcModel"];
         m_mcModel.gotoAndStop(1);
         m_mcPhase = m_mainView["fla_mcPhase"];
         m_phaseVec = new Vector.<MovieClip>();
         m_effectVec = new Vector.<MovieClip>();
         m_effectVec1 = new Vector.<MovieClip>();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc1_ = m_mcPhase["fla_mcProgress" + _loc3_];
            _loc1_.gotoAndStop(1);
            m_phaseVec.push(_loc1_);
            _loc4_ = m_mainView["fla_mcEffect" + _loc3_];
            m_effectVec.push(_loc4_);
            _loc2_ = m_mainView["fla_mcEffectDown" + _loc3_];
            m_effectVec1.push(_loc2_);
            _loc3_++;
         }
         m_mcTime = m_mainView["fla_mcTime"];
         m_mcBar = m_mcTime["fla_mcProgress"];
         m_mcBar.gotoAndStop(0);
         m_txtTime = new F_label(m_mcTime["fla_txtTime"]);
         m_btnSpeed = m_mcTime["fla_btnSpeed"] as SimpleButton;
         m_mcMaxLvl = m_mainView["fla_mcMaxLvl"];
         m_mcMaxLvl.visible = false;
         m_mcLevel = m_mainView["fla_mcLevel"];
         m_mcLevel.gotoAndStop(1);
         m_mcIngest = m_mainView["fla_mcIngest"];
         m_btnIngest = m_mcIngest["fla_btnIngest"] as SimpleButton;
         m_txtNum = new F_label(m_mcIngest["fla_txtItemNum"]);
         m_material = new F_absGrid(1,m_mcIngest["fla_mcItem"]);
         m_skill = new F_absGrid(1,m_mainView["fla_mcSkill"]);
         m_btnSpeed.addEventListener("click",onSpeedClick);
         m_btnIngest.addEventListener("click",onIngestClick);
         m_btnBackPack = m_mainView["fla_btnBag"];
         m_btnBackPack.addEventListener("click",onBackPackClick);
         m_useItemPanel = new SelectSpeedItemPanel(null,this);
         m_useItemPanel.visible = false;
         m_useItemPanel.x = 113;
         m_useItemPanel.y = -30;
         addElement(m_mainView);
         m_mainView.addChild(m_useItemPanel.content);
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1.放入所需宝珠可升级雪残月，将获得周瑜被动技能的提升\n2. 每次升级需要一定的时间，可以通过”凝滞之水“和”凝滞之水（大）“减少时间；\n3. 雪残月共4级，初始等级为0，升1级后可激活被动技能，材料可从神秘商店获得";
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function updateGold(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onBackPackClick(param1:MouseEvent) : void
      {
         WeaponSystemControl.getInstance().openBackPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "PassiveSkill_RES_ZhouYu";
         mainViewClass = "SJ_PassiveSkillMain_ZhouYu";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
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
         onBigComplete(null);
      }
      
      private function showEffectMC(param1:int, param2:Array) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.m_effectVec.length)
         {
            if(this.m_effectVec[_loc3_])
            {
               this.m_effectVec[_loc3_].visible = param1 == _loc3_ + 1;
               this.m_effectVec1[_loc3_].visible = param1 == _loc3_ + 1;
               if(_loc3_ + 1 == param1)
               {
                  this.m_effectVec[_loc3_].visible = true;
                  this.m_effectVec[_loc3_].filters = param2;
                  this.m_effectVec1[_loc3_].visible = true;
                  this.m_effectVec1[_loc3_].filters = param2;
               }
               else
               {
                  this.m_effectVec[_loc3_].visible = false;
                  this.m_effectVec1[_loc3_].visible = false;
               }
            }
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            if(PassiveSkillControl.getInstance().currLvl == 0)
            {
               this.m_mcBg.gotoAndStop(1);
               this.m_mcModel.gotoAndStop(1);
               this.m_mcModel.filters = ColorTool.FILTER_GREY_COLOR;
               m_skill.content.filters = ColorTool.FILTER_GREY_COLOR;
               showEffectMC(1,ColorTool.FILTER_GREY_COLOR);
            }
            else
            {
               this.m_mcBg.gotoAndStop(PassiveSkillControl.getInstance().currLvl);
               this.m_mcModel.gotoAndStop(PassiveSkillControl.getInstance().currLvl);
               m_skill.content.filters = null;
               this.m_mcModel.filters = null;
               showEffectMC(PassiveSkillControl.getInstance().currLvl,null);
            }
            this.m_mcLevel.gotoAndStop(PassiveSkillControl.getInstance().currLvl + 1);
            this.m_mcTime.visible = PassiveSkillControl.getInstance().cdTime != 0;
            this.m_mcMaxLvl.visible = PassiveSkillControl.getInstance().currLvl == 4;
            this.m_skill.addOrUpdateIcon(GameData.g_skillAll.getSkill(PassiveSkillControl.getInstance().getShowSkill()));
            _loc1_ = 0;
            while(_loc1_ < this.m_phaseVec.length)
            {
               if(PassiveSkillControl.getInstance().currLvl >= _loc1_ + 1)
               {
                  m_phaseVec[_loc1_].gotoAndStop(1);
               }
               else
               {
                  m_phaseVec[_loc1_].gotoAndStop(2);
               }
               _loc1_++;
            }
            refreshCostItem();
            if(PassiveSkillControl.getInstance().cdTime > 0)
            {
               m_totalCDTime = PassiveSkillControl.getInstance().getCDTime();
               PassiveSkillControl.getInstance().refreshTime();
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refreshCDTime(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         if(param1 > 0)
         {
            _loc2_ = Math.floor((this.m_totalCDTime - param1) * 100 / this.m_totalCDTime);
            this.m_mcBar.gotoAndStop(_loc2_);
            _loc3_ = DateManage.getInstance().getChangeTimeFormat(param1);
            _loc4_ = _loc3_.split(":");
            this.m_txtTime.htmlText = "雪残月还需<font size=\'14\' color=\'#ff0000\'> " + _loc4_[0] + " </font>小时<font size=\'14\' color=\'#ff0000\'> " + _loc4_[1] + " </font>分完成进化至<font size=\'14\' color=\'#ff0000\'> " + (PassiveSkillControl.getInstance().currLvl + 1) + "</font> 阶";
         }
         else
         {
            this.m_mcTime.visible = false;
         }
      }
      
      private function refreshCostItem() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         m_needBuy = false;
         if(PassiveSkillControl.getInstance().awakeCfg)
         {
            m_btnIngest.filters = [];
            this.m_material.visible = true;
            this.m_txtNum.visible = true;
            _loc1_ = StringUtil.extractStringToArray(PassiveSkillControl.getInstance().awakeCfg["UpRule"],";");
            _loc2_ = (_loc1_[0] as String).split(",");
            _loc4_ = GameData.g_propList.getProp(_loc2_[0]);
            _loc3_ = WeaponMaterialDataControl.getInstance().getItemCount(_loc4_.itemId);
            m_shopId = _loc4_.itemId;
            m_material.addOrUpdateIcon(_loc4_);
            if(_loc3_ < int(_loc2_[1]))
            {
               m_needBuy = true;
               m_txtNum.htmlText = "<font color=\'#ff0000\'>" + _loc3_ + "/" + _loc2_[1] + "</font>";
            }
            else
            {
               m_txtNum.htmlText = "<font color=\'#00ff00\'>" + _loc3_ + "/" + _loc2_[1] + "</font>";
            }
         }
         else
         {
            m_btnIngest.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_material.visible = false;
            this.m_txtNum.visible = false;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

