package ui.adventure
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.ThirteenHours.TimeTravelCorridor.TimeTravelCorridorControl;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.mission.MissionModule;
   import net.protocol.adventure.Send;
   import newFunc.deityWeapon.DeityWeaponSend;
   import newFunc.worldTreasure.WorldTreasureControl;
   import render.role.PlayerFashion;
   import ui.PopUpControl;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.group.F_goodsGroup;
   import uiComponent.group.F_pageList;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.collections.ArrayCollection;
   import wx.core.IDataRenderer;
   import wx.events.ItemClickEvent;
   
   public class AdventureList extends F_displayPlugin
   {
      
      private var m_slotList:Vector.<MovieClip>;
      
      private var m_mainView:MovieClip;
      
      private var m_passName:F_label;
      
      private var m_adventureName:F_label;
      
      private var m_evaluate:F_label;
      
      private var m_storyBtn:F_button;
      
      private var m_image:ResetBitmap;
      
      private var m_vitNum:F_label;
      
      private var m_txtEnergy:F_label;
      
      private var m_mcStoryModeShining:MovieClip;
      
      private var m_mcShiningEffect:MovieClip;
      
      private var m_txtRest:F_label;
      
      private var m_txtRestNum:F_label;
      
      private var m_itemGroup:F_pageList;
      
      private var m_goodsGroup:F_goodsGroup;
      
      private var m_currGroupData:AdventureGroup;
      
      private var m_currData:AdventureData;
      
      private var m_kQuickItem:AdventureQuickItemList;
      
      private var m_achieve:MovieClip;
      
      private var m_mcStoryMode:MovieClip;
      
      private var m_fashion:PlayerFashion;
      
      private var m_btnCreateStroy:F_button;
      
      private var m_mcCreateNotEnable:F_itemTip;
      
      private var m_expendItem:Vector.<QuickBuySlot>;
      
      private var m_storySelectIndex:int;
      
      private var m_teamSelectIndex:int;
      
      private var m_checkBox:CheckBoxProxy;
      
      private var m_hellBtnList:Array;
      
      private var m_hellGroup:F_pageList;
      
      private var m_curShowGroup:F_pageList;
      
      private var m_matchBattle:AdventureMatchBattle;
      
      private var m_txtProtect:F_label;
      
      private var m_mcWeaponPass:MovieClip;
      
      private var m_mcRewardCanGet:MovieClip;
      
      private var m_mcRewardGet:MovieClip;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_weaponPassCount:F_label;
      
      private var m_rewardTips:F_itemTip;
      
      private var m_helpFuben:F_itemTip;
      
      private var storyTageList:Array = [150,300,450];
      
      private var storyHeroList:Array = [0,0,0];
      
      public function AdventureList(param1:MovieClip)
      {
         m_mainView = param1;
         super(m_mainView);
         iniUI();
         initData();
      }
      
      private function initData() : void
      {
         m_storySelectIndex = 0;
         m_teamSelectIndex = 0;
      }
      
      private function iniUI() : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:AdventureSlot = null;
         m_slotList = new Vector.<MovieClip>();
         var _loc1_:Vector.<IDataRenderer> = new Vector.<IDataRenderer>();
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc4_ = "fla_mcAdventureItem" + _loc3_;
            _loc5_ = new AdventureSlot(m_mainView[_loc4_]);
            _loc1_.push(_loc5_);
            _loc3_++;
         }
         m_itemGroup = new F_pageList(m_mainView);
         m_itemGroup.itemList = _loc1_;
         m_hellBtnList = [];
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnNormal"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnChallenge"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnSpecial"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnGP"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnDifficult"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnChallenge2"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnMatch1"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnMatch2"]));
         m_hellBtnList.push(new AdventureHellBtn(m_mainView["fla_mcHellBtn"]["fla_btnMatch3"]));
         m_hellGroup = new F_pageList(m_mainView["fla_mcHellBtn"]);
         m_goodsGroup = new F_goodsGroup(m_mainView["fla_mcItemList"]);
         m_adventureName = new F_label(m_mainView["fla_mcAdventureName"]);
         m_txtEnergy = new F_label(m_mainView["fla_txtEnergy"]);
         m_storyBtn = new F_button(m_mainView["fla_btnStoryMode"]);
         m_storyBtn.visible = false;
         m_mcStoryMode = m_mainView["fla_mcStoryMode"] as MovieClip;
         m_txtProtect = new F_label(m_mainView["fla_mcStoryMode"]["fla_txtProtext"]);
         m_fashion = new PlayerFashion();
         m_fashion.reset(GameData.me);
         m_fashion.setNationIconPosition(-58,-24);
         (m_mcStoryMode["fla_mcPlayerHolder"] as MovieClip).addChild(m_fashion);
         m_btnCreateStroy = new F_button(m_mcStoryMode["fla_btnCreate"] as SimpleButton);
         m_mcCreateNotEnable = new F_itemTip(m_mcStoryMode["fla_mcCreateNotEnable"] as MovieClip);
         m_mcCreateNotEnable.tipContent = "通关上一个剧情副本后开启";
         m_vitNum = new F_label(m_mainView["fla_textVit"]);
         m_txtRest = new F_label(m_mainView["fla_txtRest"]);
         m_txtRestNum = new F_label(m_mainView["fla_txtRestTimes"]);
         m_mcWeaponPass = m_mainView["fla_mcWeaponPass"];
         m_weaponPassCount = new F_label(m_mcWeaponPass["fla_txtPassCount"]);
         m_mcRewardGet = m_mcWeaponPass["fla_mcRewardGet"];
         m_mcRewardGet.mouseChildren = false;
         m_mcRewardGet.mouseEnabled = false;
         m_mcRewardCanGet = m_mcWeaponPass["fla_mcRewardCanGet"];
         m_btnGetReward = m_mcWeaponPass["fla_btnGetReward"];
         m_rewardTips = new F_itemTip(m_btnGetReward);
         m_rewardTips.tipWidth = 320;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(22240);
         if(_loc2_)
         {
            m_rewardTips.tipContent = _loc2_.remark + "\n\n每周五凌晨至下周四23点为一个周期，每周只能领取一次奖励";
         }
         m_btnGetReward.addEventListener("click",clickGetWeaponPassReward);
         m_passName = new F_label(m_mainView["fla_textPassName"]);
         m_evaluate = new F_label(m_mainView["fla_textEvaluate"]);
         m_mcStoryModeShining = m_mainView["fla_mcStoryModeShining"] as MovieClip;
         m_mcStoryModeShining.mouseEnabled = false;
         m_mcShiningEffect = m_mcStoryModeShining["fla_mcEffect"] as MovieClip;
         m_mcShiningEffect.mouseEnabled = false;
         m_mcShiningEffect.mouseChildren = false;
         m_mcStoryModeShining.visible = false;
         MissionModule.getInstance().pushMissionTip(1,m_mcStoryModeShining);
         m_mcShiningEffect.stop();
         m_image = new ResetBitmap();
         (m_mainView["fla_mcDescImage"] as MovieClip).addChild(m_image);
         m_storyBtn.addEventListener("click",onStoryBtnClick);
         m_btnCreateStroy.addEventListener("click",onStoryBtnClick);
         m_checkBox = new CheckBoxProxy(m_mcStoryMode["fla_checkBox"]);
         m_checkBox.select = CacheData.getInstance().catchLookBattleStory == 0;
         m_checkBox.addEventListener("click",onMusicBtnClick);
         m_matchBattle = new AdventureMatchBattle(m_mainView["fla_mcMatchbattle"]);
         m_kQuickItem = new AdventureQuickItemList(m_mainView["fla_mcItemSlot"]);
         m_helpFuben = new F_itemTip(m_mainView["fla_btnFuben"]);
         m_helpFuben.tipWidth = 400;
         m_helpFuben.tipContent = "<font color=\'#00FF00\'>玩法说明:</font>\n每个玩家进入该副本并通关一个场景都将随机获得一个f技能，f技能为不同的武魂技能。\n每个场景都有一只可被不同武器类型的武魂克制的怪物，其脚下的光环代表其被某个武器类型武魂所克制，不同的武器类型武魂对该怪物的伤害额外造成25%的伤害，在该怪物血量低于30%时，可对其进行斩杀。\n<font color=\'#00FF00\'>光环类型:</font>\n<font color=\'#00FF00\'>1）</font>红色光环：被长兵类型武魂克制，连30次可眩晕该怪物3s；\n<font color=\'#00FF00\'>2）</font>黄色光环：被短兵类型武魂克制，每10次连击可对该怪物造成20%的破甲，可叠加5层；\n<font color=\'#00FF00\'>3）</font>蓝色光环：被远程类型武魂克制，每5次攻击可对该怪物叠加一层爆炸buff，叠至5层时可对其造成12w爆炸伤害；\n<font color=\'#00FF00\'>4）</font>紫色光环：被奇门类型武魂克制，每次使用技能造成伤害后，可对该怪物造成2s沉默效果；\n<font color=\'#00FF00\'>5）</font>淡紫色光环：被法器类型武魂克制，使用技能对怪物造成任意伤害可减少自身技能0.5s冷却；\n<font color=\'#00FF00\'>6）</font>白色光环：被刀剑类型武魂克制，每击杀一只怪物可提高自身20%攻击力，最高可叠加5层（对全队武魂生效）。";
      }
      
      private function clickGetWeaponPassReward(param1:MouseEvent) : void
      {
         trace("clickGetWeaponPassReward");
         if(WorldTreasureControl.getInstance().weaponPassCount < 10)
         {
            PromptControl.getInstance().autoDestroyText("进度未完成");
            return;
         }
         if(WorldTreasureControl.getInstance().weaponPassReward == 1)
         {
            return;
         }
         DeityWeaponSend.sendGetWeaponPassReward();
      }
      
      public function updateWeaponPassInfo() : void
      {
         var _loc1_:AdventureData = AdventureModel.getInstance().curTarget;
         this.m_mcWeaponPass.visible = _loc1_.passId == 171001;
         this.m_helpFuben.visible = _loc1_.passId == 181082;
         if(_loc1_.passId == 171001)
         {
            this.m_mcRewardCanGet.visible = WorldTreasureControl.getInstance().weaponPassCount >= 10 && WorldTreasureControl.getInstance().weaponPassReward == 0;
            this.m_mcRewardGet.visible = WorldTreasureControl.getInstance().weaponPassReward == 1;
            this.m_weaponPassCount.text = WorldTreasureControl.getInstance().weaponPassCount + "/" + 10;
         }
         if(AdventureMapContorl.getInstance().checkIsWorldTreasure(0))
         {
            WorldTreasureControl.getInstance().openPanel();
            if(RoomControl.getInstance().passRoomList && RoomControl.getInstance().passRoomList.isPopUp)
            {
               PopUpControl.switchWindowToTop(RoomControl.getInstance().passRoomList);
            }
         }
         if(_loc1_.passId == 181401 || _loc1_.passId == 181411 || _loc1_.passId == 181421)
         {
            TimeTravelCorridorControl.getInstance().openPanel();
            if(RoomControl.getInstance().passRoomList && RoomControl.getInstance().passRoomList.isPopUp)
            {
               PopUpControl.switchWindowToTop(RoomControl.getInstance().passRoomList);
            }
         }
      }
      
      public function openInit(param1:int = -1) : void
      {
         var _loc2_:AdventureData = null;
         var _loc4_:Array = null;
         var _loc5_:AdventureGroup = AdventureModel.getInstance().curGroup;
         var _loc3_:AdventureData = AdventureModel.getInstance().curTarget;
         if(_loc3_)
         {
            param1 = int(_loc5_.getDataIndex(_loc3_));
         }
         if(param1 == -1)
         {
            _loc4_ = _loc5_.getList();
            for each(_loc2_ in _loc4_)
            {
               if(_loc2_ && _loc2_.enabled)
               {
                  _loc3_ = _loc2_;
               }
            }
            param1 = int(_loc5_.getDataIndex(_loc3_));
         }
         if(m_currGroupData != _loc5_)
         {
            m_currGroupData = _loc5_;
         }
         resetShowGroup();
         resetButton(param1);
         Global.g_LocalEvents.addEventListener("ADVENTURE_TARGET_CHANGE",onTargetChange);
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onMapTypeChange);
         Global.g_LocalEvents.addEventListener("ADVENTURE_UPDATE_LISET",updateAdventureList);
         if(AdventureModel.getInstance().curTarget)
         {
            RoomControl.getInstance().setRoomType(AdventureModel.getInstance().curTarget.id);
         }
      }
      
      private function onMapTypeChange(param1:GameEvent) : void
      {
         if(staticCFG.GameArea != 1)
         {
            return;
         }
         Send.getAdventureList();
      }
      
      private function updateAdventureList(param1:LocalEvent) : void
      {
         resetButton();
      }
      
      private function onTargetChange(param1:GameEvent) : void
      {
         var _loc2_:AdventureGroup = AdventureModel.getInstance().curGroup;
         if(!_loc2_)
         {
            PromptControl.getInstance().debugText("更新副本目标时目标为空");
            return;
         }
         if(m_currGroupData != _loc2_)
         {
            m_currGroupData = _loc2_;
         }
         resetButton(m_currGroupData.getDataIndex(AdventureModel.getInstance().curTarget));
         RoomControl.getInstance().setRoomType(AdventureModel.getInstance().curTarget.id);
      }
      
      private function resetButton(param1:int = -1) : void
      {
         var _loc3_:AdventureData = null;
         var _loc6_:* = null;
         var _loc5_:int = 0;
         var _loc2_:Array = m_currGroupData.getList();
         var _loc4_:ArrayCollection = new ArrayCollection();
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc4_.addItem(_loc3_);
            _loc5_++;
         }
         if(_loc4_.length == 0)
         {
            clearView();
            return;
         }
         m_curShowGroup.dataList = _loc4_.source;
         if(param1 >= 0)
         {
            m_curShowGroup.selectedIndex = param1;
         }
         else
         {
            resetView();
         }
      }
      
      private function resetShowGroup() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Vector.<IDataRenderer> = undefined;
         var _loc3_:int = 0;
         if(m_curShowGroup)
         {
            m_curShowGroup.removeEventListener("itemClick",onItemClickHandler);
         }
         if(m_currGroupData.buttonType == 0)
         {
            m_curShowGroup = m_itemGroup;
            m_hellGroup.visible = false;
         }
         else
         {
            m_curShowGroup = m_hellGroup;
            m_itemGroup.dataList = [];
            m_hellGroup.visible = true;
            switch(int(m_currGroupData.buttonType) - 1)
            {
               case 0:
                  _loc2_ = [1,1,1,0,0,0,0,0,0];
                  break;
               case 1:
                  _loc2_ = [1,1,0,1,0,0,0,0,0];
                  break;
               case 3:
                  _loc2_ = [1,1,0,0,0,1,0,0,0];
                  break;
               case 4:
                  _loc2_ = [1,1,0,0,0,0,0,0,1];
                  break;
               case 5:
                  _loc2_ = [0,0,0,0,0,0,1,1,1];
                  break;
               default:
                  _loc2_ = [1,1,0,0,1,0,0,0,0];
            }
            _loc1_ = new Vector.<IDataRenderer>();
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_] == 1)
               {
                  m_hellBtnList[_loc3_].visible = true;
                  _loc1_.push(m_hellBtnList[_loc3_]);
               }
               else
               {
                  m_hellBtnList[_loc3_].visible = false;
               }
               _loc3_++;
            }
            m_hellGroup.itemList = _loc1_;
         }
         m_curShowGroup.addEventListener("itemClick",onItemClickHandler);
      }
      
      private function clearView() : void
      {
         m_image.getBitmapDataByStr("empty");
      }
      
      private function resetView() : void
      {
         var _loc3_:int = 0;
         var _loc2_:AdventureData = null;
         var _loc4_:String = null;
         var _loc1_:AdventureData = AdventureModel.getInstance().curTarget;
         m_vitNum.text = _loc1_.vit.toString();
         MissionModule.getInstance().hideMissionGuideTip(1);
         if(_loc1_.protectNum)
         {
            _loc3_ = int(AdventureModel.getInstance().getProtectRewardById(_loc1_.passId));
            if(_loc3_ >= _loc1_.protectNum)
            {
               m_txtProtect.htmlText = "<font color=\'#FF6600\'>材料保底：" + _loc3_ + "/" + _loc1_.protectNum + "</font>";
            }
            else
            {
               m_txtProtect.htmlText = "<font color=\'#660000\'>材料保底：" + _loc3_ + "/" + _loc1_.protectNum + "</font>";
            }
            m_txtProtect.visible = true;
         }
         else
         {
            m_txtProtect.visible = false;
         }
         if(m_matchBattle)
         {
            m_matchBattle.setVisible(false);
         }
         if(_loc1_.iAdvenMatch == 1)
         {
            m_matchBattle.setVisible(true);
            m_mcStoryMode.visible = false;
            m_mcCreateNotEnable.visible = false;
         }
         else if(_loc1_.id % 10 == 1)
         {
            m_mcStoryMode.visible = true;
            if(_loc1_.enabled)
            {
               m_storyBtn.enabled = true;
               m_btnCreateStroy.enabled = true;
               m_mcCreateNotEnable.visible = false;
               if(MissionModule.getInstance().hasUnfinishSubTaskTypeAndParam(7,_loc1_.passId))
               {
                  MissionModule.getInstance().showMissionGuideTip(1);
               }
            }
            else
            {
               m_storyBtn.enabled = false;
               m_btnCreateStroy.enabled = false;
               m_mcCreateNotEnable.visible = true;
               _loc2_ = _loc1_.getLimitAdventure();
               if(_loc2_ != null)
               {
                  _loc4_ = "通关副本：Lv" + _loc2_.Level.toString();
                  if(_loc2_.id % 10 == 1)
                  {
                     _loc4_ += "剧情，";
                  }
                  else
                  {
                     _loc4_ += "挑战，";
                  }
                  _loc4_ += _loc2_.title;
               }
               else if(_loc1_.timeOver)
               {
                  _loc4_ = "副本已过期";
               }
               else
               {
                  _loc4_ = "无";
               }
               m_mcCreateNotEnable.tipContent = _loc4_;
            }
         }
         else
         {
            m_mcStoryMode.visible = false;
         }
         if(_loc1_.id == 200411)
         {
            if(!(AdventureModel.getInstance().checkAdventureOpenStatus(181232) && Boolean(AdventureModel.getInstance().checkAdventureOpenStatus(181222)) && DriveYearBeastControl.getInstance().m_isPlay))
            {
               m_mcCreateNotEnable.visible = true;
               m_mcCreateNotEnable.tipWidth = 320;
               m_mcCreateNotEnable.tipContent = "请通关过活动副本【异族军营】【兵器库】且至少完成一次森林采集";
            }
         }
         m_evaluate.text = AdventureModel.EVALUATE_MAP[_loc1_.evaluate];
         m_image.getBitmapDataByStr(_loc1_.image);
         m_goodsGroup.update(_loc1_.itemList);
         m_kQuickItem.updateItemList();
         var _loc5_:AdventureGroup = AdventureModel.getInstance().curGroup;
         m_passName.text = _loc5_.groupName;
         m_adventureName.text = _loc1_.title;
         var _loc6_:PassData = GameData.g_passKeyBox.getValue(_loc1_.passId);
         m_txtEnergy.htmlText = _loc6_.rewardExp.toString();
         m_kQuickItem.OpenInit();
         updateRestTimes();
         this.updateWeaponPassInfo();
      }
      
      private function updateRestTimes() : void
      {
         var _loc3_:int = 0;
         var _loc1_:AdventureData = AdventureModel.getInstance().curTarget;
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(_loc1_.passId);
         if(!_loc2_ || _loc2_.isLimit != 1)
         {
            m_txtRest.visible = false;
            m_txtRestNum.visible = false;
            return;
         }
         var _loc4_:int = 0;
         _loc4_ = int(AdventureModel.getInstance().getLeaveEnterTime(_loc1_.passId));
         _loc3_ = int(AdventureModel.getInstance().getLimitCount(_loc1_.passId));
         m_txtRest.visible = true;
         m_txtRestNum.visible = true;
         m_txtRestNum.text = _loc4_ + "/" + _loc3_;
      }
      
      private function onStoryBtnClick(param1:MouseEvent) : void
      {
         if(m_currData.vit > GameData.me.nowVit)
         {
            HintTextControl.getInstance().showMsgById(1606);
            return;
         }
         if(m_currData.id == 128501 || m_currData.groupId == 19511)
         {
            if(RoomControl.getInstance().getAdventuneTime(m_currData.id) == 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的副本挑战次数不足");
               return;
            }
         }
         RoomControl.getInstance().requestAccessToOnePass(m_currData.id);
      }
      
      private function onItemClickHandler(param1:ItemClickEvent) : void
      {
         var _loc2_:AdventureData = param1.item as AdventureData;
         if(!_loc2_)
         {
            return;
         }
         m_currData = _loc2_;
         AdventureModel.getInstance().setTargetId(_loc2_.id);
         RoomControl.getInstance().setRoomType(_loc2_.id);
         resetView();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_kQuickItem.destroy();
         Global.g_LocalEvents.removeEventListener("ADVENTURE_TARGET_CHANGE",onTargetChange);
         Global.g_NetEvents.removeEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onMapTypeChange);
         Global.g_LocalEvents.removeEventListener("ADVENTURE_UPDATE_LISET",updateAdventureList);
      }
      
      private function onMusicBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = Boolean(m_checkBox.select);
         CacheData.getInstance().catchLookBattleStory = _loc2_ ? 0 : 1;
      }
      
      public function onCancelMatch() : void
      {
         if(m_matchBattle)
         {
            m_matchBattle.onCancelGame();
         }
      }
   }
}

