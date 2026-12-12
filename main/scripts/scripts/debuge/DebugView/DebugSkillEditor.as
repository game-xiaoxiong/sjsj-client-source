package debuge.DebugView
{
   import cfg.Global;
   import cfg.GlobalResource;
   import control.data.DataActionControl;
   import control.data.DataMonsterControl;
   import control.data.DataSkillControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import data.ActionData;
   import data.GameData;
   import data.MonsterData;
   import data.ShootData;
   import data.boss.BossConfig;
   import data.boss.config.BigBossAction;
   import data.boss.config.BigBossSkill;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import event.GameEvent;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.FileReference;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import net.protocol.debug.DebugSend;
   import net.protocol.game.CallbackReceiver;
   import render.IRenderItem;
   import render.role.Monster;
   import ui.base.XyCheckBox;
   import ui.base.XyTextButton;
   import ui.base.XyTextInput;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import wx.component.Label;
   import wx.component.Panel;
   
   public class DebugSkillEditor extends Panel
   {
      
      public static var instance:DebugSkillEditor = null;
      
      private var m_roleData:Object = {"monsterId":0};
      
      private var m_monsterChecked:Boolean = false;
      
      private var m_otherClassChecked:Boolean = false;
      
      private var m_actionDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_actionDatakeysArr:Array = ["id","suitID","nameH","rID","fNum","witdh","x","y","dStiff","dIval","cName","dJump"];
      
      private var m_weaponDatakeysArr:Array = ["fNum","witdh","x","y","dIval","cName"];
      
      private var m_weaponEffDatakeysArr:Array = ["fNum","witdh","x","y","dIval","cName"];
      
      private var m_weaponDatakeyToValueDic:Object = {
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         }
      };
      
      private var m_weaponEffDatakeyToValueDic:Object = {
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         }
      };
      
      private var m_weaponDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_weaponEffDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_actionDatakeyToValueDic:Object = {
         "nameH":{
            "name":"m_nameH",
            "type":"int",
            "skip":true
         },
         "suitID":{
            "name":"m_suitId",
            "type":"int",
            "skip":true
         },
         "id":{
            "name":"m_id",
            "type":"int",
            "skip":false
         },
         "rID":{
            "name":"m_rid",
            "type":"int",
            "skip":false
         },
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dStiff":{
            "name":"m_dStiff",
            "type":"int",
            "skip":false
         },
         "dJump":{
            "name":"dJump",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         }
      };
      
      private var m_skillDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_skillDatakeysArr:Array = ["id","name","prevAction","attackActions","attackMoveLens","attackMoveTime","attackMoveType","hurtMoveLen","hurtMoveTime","isEffectByGravity","hitDelay","hitStop","damageDelay","hitTestMode","hitTestOffset","hitTestRange","skillItemid"];
      
      private var m_skillDatakeyToValueDic:Object = {
         "id":{
            "name":"id",
            "type":"int",
            "skip":false
         },
         "name":{
            "name":"name",
            "type":"str",
            "skip":false
         },
         "prevAction":{
            "name":"prevAction",
            "type":"arr",
            "skip":false
         },
         "attackActions":{
            "name":"attackActions",
            "type":"arr",
            "skip":false
         },
         "attackMoveLens":{
            "name":"attackMoveLens",
            "type":"tbl",
            "skip":false
         },
         "attackMoveTime":{
            "name":"attackMoveTimes",
            "type":"tbl",
            "skip":false
         },
         "attackMoveType":{
            "name":"attackMoveTypes",
            "type":"tbl",
            "skip":false
         },
         "hurtAction":{
            "name":"hurtAction",
            "type":"int",
            "skip":false
         },
         "hurtMoveLen":{
            "name":"hurtMoveLens",
            "type":"arr",
            "skip":false
         },
         "hurtMoveTime":{
            "name":"hurtMoveTimes",
            "type":"arr",
            "skip":false
         },
         "hurtMoveType":{
            "name":"hurtMoveTypes",
            "type":"arr",
            "skip":false
         },
         "hitDelay":{
            "name":"hitDelay",
            "type":"int",
            "skip":false
         },
         "isEffectByGravity":{
            "name":"isEffectByGravity",
            "type":"int",
            "skip":false
         },
         "hitStop":{
            "name":"hitStop",
            "type":"int",
            "skip":false
         },
         "damageDelay":{
            "name":"damageDelay",
            "type":"arr",
            "skip":false
         },
         "hitTestMode":{
            "name":"hitTestMethod",
            "type":"int",
            "skip":false
         },
         "hitTestOffset":{
            "name":"hitTestOffset",
            "type":"spe",
            "skip":false
         },
         "hitTestRange":{
            "name":"hitTestRange",
            "type":"spe",
            "skip":false
         },
         "skillItemid":{
            "name":"skillItemid",
            "type":"arr",
            "skip":true
         }
      };
      
      private var m_shootDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_shootDatakeysArr:Array = ["id","movieId","lifecycle","duration","speedXYZ","showDelayTime","placeOffset","hitTestRange","disappearMode","isAttackOne","hitTestMode","hitSpace","hurtMoveLen","isHang","throwSubItem","hitStop","damageDelay"];
      
      private var m_shootDatakeyToValueDic:Object = {
         "id":{
            "name":"shootid",
            "type":"int",
            "skip":false
         },
         "movieId":{
            "name":"shootMovieID",
            "type":"int",
            "skip":false
         },
         "lifecycle":{
            "name":"lifecycle",
            "type":"int",
            "skip":false
         },
         "duration":{
            "name":"duration",
            "type":"arr",
            "skip":false
         },
         "showDelayTime":{
            "name":"showDelayTime",
            "type":"int",
            "skip":false
         },
         "speedXYZ":{
            "name":"speedXYZ",
            "type":"spe",
            "skip":false
         },
         "placeOffset":{
            "name":"placeOffset",
            "type":"spe",
            "skip":false
         },
         "hitTestRange":{
            "name":"hitTestRange",
            "type":"spe",
            "skip":false
         },
         "disappearMode":{
            "name":"disappearMoed",
            "type":"int",
            "skip":false
         },
         "isAttackOne":{
            "name":"attackOne",
            "type":"int",
            "skip":false
         },
         "hitTestMode":{
            "name":"hitTestMode",
            "type":"int",
            "skip":false
         },
         "hitSpace":{
            "name":"hitSpace",
            "type":"int",
            "skip":false
         },
         "isHang":{
            "name":"isHung",
            "type":"int",
            "skip":false
         },
         "throwSubItem":{
            "name":"throwSubItem",
            "type":"int",
            "skip":false
         },
         "hurtMoveLen":{
            "name":"hurtMoveLens",
            "type":"arr",
            "skip":false
         },
         "hitStop":{
            "name":"hitStop",
            "type":"int",
            "skip":false
         },
         "damageDelay":{
            "name":"damageDelay",
            "type":"arr",
            "skip":false
         }
      };
      
      private var m_actionDataTextInput2Dic:Dictionary = new Dictionary();
      
      private var m_actionData2keysArr:Array = ["id","rID","fNum","isVertical","witdh","x","y","dStiff","dIval","cName","filterColor"];
      
      private var m_actionData2keyToValueDic:Object = {
         "id":{
            "name":"m_id",
            "type":"int",
            "skip":false
         },
         "rID":{
            "name":"m_rid",
            "type":"int",
            "skip":false
         },
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dStiff":{
            "name":"m_dStiff",
            "type":"int",
            "skip":false
         },
         "isVertical":{
            "name":"m_isVertical",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         },
         "filterColor":{
            "name":"m_filterColor",
            "type":"int",
            "skip":false
         }
      };
      
      private var m_effectDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_effectDatakeysArr:Array = ["id","rID","fNum","witdh","x","y","dStiff","isflip","dIval","cName","filterColor"];
      
      private var m_effectDatakeyToValueDic:Object = {
         "id":{
            "name":"m_id",
            "type":"int",
            "skip":false
         },
         "rID":{
            "name":"m_rid",
            "type":"int",
            "skip":false
         },
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dStiff":{
            "name":"m_dStiff",
            "type":"int",
            "skip":false
         },
         "isflip":{
            "name":"m_isFlip",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         },
         "filterColor":{
            "name":"m_filterColor",
            "type":"int",
            "skip":false
         }
      };
      
      private var m_effectDataTextInputDicE:Dictionary = new Dictionary();
      
      private var m_effectDatakeysArrE:Array = ["id","rID","fNum","witdh","x","y","dStiff","isflip","dIval","cName","filterColor"];
      
      private var m_effectDatakeyToValueDicE:Object = {
         "id":{
            "name":"m_id",
            "type":"int",
            "skip":false
         },
         "rID":{
            "name":"m_rid",
            "type":"int",
            "skip":false
         },
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dStiff":{
            "name":"m_dStiff",
            "type":"int",
            "skip":false
         },
         "isflip":{
            "name":"m_isFlip",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         },
         "filterColor":{
            "name":"m_filterColor",
            "type":"int",
            "skip":false
         }
      };
      
      private var m_bossDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_bossDatakeysArr:Array = ["actionId","monId","animationId","positionX","positionY","offsetX","offsetY","scaleX","scaleY","beginTime","endTime","playSpeed","hurtCube"];
      
      private var m_bossDatakeyToValueDic:Object = {
         "actionId":{
            "name":"id",
            "type":"int",
            "skip":false
         },
         "monId":{
            "name":"monId",
            "type":"int",
            "skip":false
         },
         "animationId":{
            "name":"animationId",
            "type":"int",
            "skip":false
         },
         "positionX":{
            "name":"positionX",
            "type":"int",
            "skip":false
         },
         "positionY":{
            "name":"positionY",
            "type":"int",
            "skip":false
         },
         "offsetX":{
            "name":"offsetX",
            "type":"int",
            "skip":false
         },
         "offsetY":{
            "name":"offsetY",
            "type":"int",
            "skip":false
         },
         "scaleX":{
            "name":"scaleX",
            "type":"num",
            "skip":false
         },
         "scaleY":{
            "name":"scaleY",
            "type":"num",
            "skip":false
         },
         "beginTime":{
            "name":"beginTime",
            "type":"int",
            "skip":false
         },
         "endTime":{
            "name":"endTime",
            "type":"int",
            "skip":false
         },
         "playSpeed":{
            "name":"defaultPlaySpeed",
            "type":"num",
            "skip":false
         },
         "hurtCube":{
            "name":"hurtCube",
            "type":"spe",
            "skip":false
         }
      };
      
      private var m_bossSkillTextInputDic:Dictionary = new Dictionary();
      
      private var m_bossSkillkeysArr:Array = ["skillId","monId","prepareList","releaseList"];
      
      private var m_bossSkillkeyToValueDic:Object = {
         "skillId":{
            "name":"skillId",
            "type":"int",
            "skip":false
         },
         "monId":{
            "name":"monId",
            "type":"int",
            "skip":false
         },
         "prepareList":{
            "name":"prepareList",
            "type":"tbl",
            "skip":false
         },
         "releaseList":{
            "name":"releaseList",
            "type":"tbl",
            "skip":false
         }
      };
      
      private var m_monAITextInputDic:Dictionary = new Dictionary();
      
      private var m_monAIKeysArr:Array = ["MonID","ObjId","AppearAIList","HitAIList","UnFightAIList","FightAIList","SpeedX","SpeedY"];
      
      private var m_monAIHeight:Array = [20,20,60,60,60,60,20,20];
      
      private var m_monAIkeyToValueDic:Object = {
         "MonID":{
            "name":"MonID",
            "type":"int",
            "skip":false
         },
         "ObjId":{
            "name":"ObjId",
            "type":"int",
            "skip":false
         },
         "AppearAIList":{
            "name":"AppearAIList",
            "type":"str",
            "skip":false
         },
         "HitAIList":{
            "name":"HitAIList",
            "type":"str",
            "skip":false
         },
         "UnFightAIList":{
            "name":"UnFightAIList",
            "type":"str",
            "skip":false
         },
         "FightAIList":{
            "name":"FightAIList",
            "type":"str",
            "skip":false
         },
         "SpeedX":{
            "name":"SpeedX",
            "type":"int",
            "skip":false
         },
         "SpeedY":{
            "name":"SpeedY",
            "type":"int",
            "skip":false
         }
      };
      
      private var m_actionDataPanel:Panel;
      
      private var m_skillDataPanel:Panel;
      
      private var m_skillListPanel:Panel;
      
      private var m_shootDataPanel:Panel;
      
      private var m_bossDataPanel:Panel;
      
      private var m_bossSkillPanel:Panel;
      
      private var m_weaponPanel:Panel;
      
      private var m_weaponEffPanel:Panel;
      
      private var m_monAIpanel:Panel;
      
      private var m_effectPanel:Panel;
      
      private var m_footPanel:Panel;
      
      private var m_txtSkillList:TextField;
      
      private var m_btnShootList:Array;
      
      private var m_saveActionDic:Dictionary = new Dictionary();
      
      private var m_shootActionDic:Dictionary = new Dictionary();
      
      private var m_effectActionDic:Dictionary = new Dictionary();
      
      private var m_actionDataList:Array = [];
      
      private var m_shootActionDataList:Array = [];
      
      private var m_effectActionDataList:Array = [];
      
      public function DebugSkillEditor()
      {
         super();
         instance = this;
         var _loc6_:XyTextButton = new XyTextButton();
         _loc6_.labelText = "ActionData面板";
         _loc6_.x = 10;
         _loc6_.y = 30;
         _loc6_.addEventListener("click",onBtnActionDataClicked);
         addChild(_loc6_);
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = "SkillData面板";
         _loc4_.x = 10;
         _loc4_.y = 60;
         _loc4_.addEventListener("click",onBtnSkillDataClicked);
         addChild(_loc4_);
         var _loc8_:XyTextButton = new XyTextButton();
         _loc8_.labelText = "技能列表";
         _loc8_.x = 10 + _loc4_.width;
         _loc8_.y = 60;
         _loc8_.addEventListener("click",onBtnSkillListClicked);
         addChild(_loc8_);
         var _loc9_:XyTextButton = new XyTextButton();
         _loc9_.labelText = "飞行器面板";
         _loc9_.x = 10;
         _loc9_.y = 90;
         _loc9_.addEventListener("click",onBtnShootListClicked);
         addChild(_loc9_);
         var _loc1_:XyTextButton = new XyTextButton();
         _loc1_.labelText = "Boss动作面板";
         _loc1_.x = 10;
         _loc1_.y = 120;
         _loc1_.addEventListener("click",onBtnBossActionClicked);
         addChild(_loc1_);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "Boss技能面板";
         _loc2_.x = 10;
         _loc2_.y = 150;
         _loc2_.addEventListener("click",onBtnBossSkillClicked);
         addChild(_loc2_);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "怪物AI";
         _loc3_.x = 10;
         _loc3_.y = 180;
         _loc3_.addEventListener("click",onBtnMonAIClicked);
         addChild(_loc3_);
         var _loc7_:XyTextButton = new XyTextButton();
         _loc7_.labelText = "特效面板";
         _loc7_.x = 80;
         _loc7_.y = 180;
         _loc7_.addEventListener("click",onBtnEffectDataClicked);
         addChild(_loc7_);
         var _loc5_:XyTextButton = new XyTextButton();
         _loc5_.labelText = "脚印面板";
         _loc5_.x = 115;
         _loc5_.y = 150;
         _loc5_.addEventListener("click",onBtnFootDataClicked);
         addChild(_loc5_);
         createBossSkillPanel();
         createBossActionPanel();
         createActionDataPanel();
         createSkillDataPanel();
         createSkillListPanel();
         createShootDataPanel();
         createMonAIDataPanel();
         createEffectDataPanel();
         createWeaponPanel();
         createWeaponEffPanel();
         createFootDataPanel();
         Global.g_LocalEvents.addEventListener("DEBUG_KEY_NUM4",onKeyNum4Clicked);
      }
      
      private static function showPanel(param1:DisplayObject) : void
      {
         var _loc2_:int = param1.parent.getChildIndex(param1);
         if(_loc2_ != param1.parent.numChildren - 1)
         {
            param1.parent.setChildIndex(param1,param1.parent.numChildren - 1);
            param1.visible = true;
         }
         else
         {
            param1.visible = !param1.visible;
         }
      }
      
      private function onKeyNum4Clicked(param1:GameEvent) : void
      {
         onBtnSkillListClicked(null);
      }
      
      private function onWeaponBtnClick(param1:MouseEvent) : void
      {
         showPanel(m_weaponPanel);
         showPanel(m_weaponEffPanel);
      }
      
      private function createWeaponPanel() : void
      {
         m_weaponPanel = createPanel(-200,-100,200,160);
         var _loc1_:int = createLabelAndButtons(m_weaponPanel,m_weaponDatakeysArr,m_weaponDataTextInputDic,20,50);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "提交";
         _loc3_.addEventListener("click",onBtnWeaponActionDataSubmitClicked);
         m_weaponPanel.addChild(_loc3_);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "播放";
         _loc2_.addEventListener("click",onBtnActionDataPlayClicked);
         m_weaponPanel.addChild(_loc2_);
         setCtrlsPos(m_weaponPanel,[_loc3_,_loc2_],_loc1_);
      }
      
      private function createWeaponEffPanel() : void
      {
         m_weaponEffPanel = createPanel(-200,60,200,160);
         var _loc1_:int = createLabelAndButtons(m_weaponEffPanel,m_weaponEffDatakeysArr,m_weaponEffDataTextInputDic,20,50);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "提交";
         _loc3_.addEventListener("click",onBtnWeaponEffActionDataSubmitClicked);
         m_weaponEffPanel.addChild(_loc3_);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "播放";
         _loc2_.addEventListener("click",onBtnActionDataPlayClicked);
         m_weaponEffPanel.addChild(_loc2_);
         setCtrlsPos(m_weaponEffPanel,[_loc3_,_loc2_],_loc1_);
      }
      
      private function onBtnWeaponActionDataSubmitClicked(param1:MouseEvent) : void
      {
         var _loc3_:ActionData = null;
         var _loc4_:String = null;
         var _loc2_:BitmapData = null;
         _loc3_ = DataActionControl.getInstance().getPlayerActionData("ACT_weapon",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
         if(_loc3_)
         {
            _loc4_ = writeData(m_weaponDataTextInputDic,m_weaponDatakeysArr,m_weaponDatakeyToValueDic,_loc3_);
            _loc2_ = Global.g_ResourcesManager.getResForBitmap(_loc3_.m_cName,3);
            if(_loc2_)
            {
               _loc3_.m_width = _loc2_.width / _loc3_.m_fNum;
            }
            readData(m_weaponDataTextInputDic,m_weaponDatakeysArr,m_weaponDatakeyToValueDic,_loc3_);
         }
      }
      
      private function onBtnWeaponEffActionDataSubmitClicked(param1:MouseEvent) : void
      {
         var _loc3_:ActionData = null;
         var _loc4_:String = null;
         var _loc2_:BitmapData = null;
         _loc3_ = DataActionControl.getInstance().getPlayerActionData("ACT_weaponEff",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
         if(_loc3_)
         {
            _loc4_ = writeData(m_weaponEffDataTextInputDic,m_weaponEffDatakeysArr,m_weaponEffDatakeyToValueDic,_loc3_);
            _loc2_ = Global.g_ResourcesManager.getResForBitmap(_loc3_.m_cName,3);
            if(_loc2_)
            {
               _loc3_.m_width = _loc2_.width / _loc3_.m_fNum;
            }
            readData(m_weaponEffDataTextInputDic,m_weaponEffDatakeysArr,m_weaponEffDatakeyToValueDic,_loc3_);
         }
      }
      
      private function createBossSkillPanel() : void
      {
         m_bossSkillPanel = createPanel(-230,-120,230,320);
         var _loc1_:int = createLabelAndButtons(m_bossSkillPanel,m_bossSkillkeysArr,m_bossSkillTextInputDic,20,80);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "读取";
         _loc3_.addEventListener("click",onBtnBossSkillRead);
         m_bossSkillPanel.addChild(_loc3_);
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = "提交";
         _loc4_.addEventListener("click",onBtnBossSkillSubmit);
         m_bossSkillPanel.addChild(_loc4_);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "播放";
         _loc2_.addEventListener("click",onBtnBossSkillPlay);
         m_bossSkillPanel.addChild(_loc2_);
         setCtrlsPos(m_bossSkillPanel,[_loc3_,_loc4_,_loc2_],_loc1_);
      }
      
      private function onBtnBossSkillPlay(param1:MouseEvent) : void
      {
      }
      
      private function onBtnBossSkillSubmit(param1:MouseEvent) : void
      {
         var _loc3_:BigBossSkill = BossConfig.getInstance().getSkillInfo(int(m_bossSkillTextInputDic["skillId"].text));
         if(!_loc3_)
         {
            return;
         }
         writeData(m_bossSkillTextInputDic,m_bossSkillkeysArr,m_bossSkillkeyToValueDic,_loc3_);
         for each(var _loc2_:Array in _loc3_.releaseList)
         {
            RoleMonsterControl.getInstance().removeMonster(_loc2_[0]);
         }
      }
      
      private function onBtnBossSkillRead(param1:MouseEvent) : void
      {
         var _loc2_:BigBossSkill = BossConfig.getInstance().getSkillInfo(int(m_bossSkillTextInputDic["skillId"].text));
         if(!_loc2_)
         {
            return;
         }
         readData(m_bossSkillTextInputDic,m_bossSkillkeysArr,m_bossSkillkeyToValueDic,_loc2_);
      }
      
      private function onBtnBossSkillClicked(param1:MouseEvent) : void
      {
         showPanel(m_bossSkillPanel);
      }
      
      private function createBossActionPanel() : void
      {
         m_bossDataPanel = createPanel(-460,-120,230,320);
         var _loc1_:int = createLabelAndButtons(m_bossDataPanel,m_bossDatakeysArr,m_bossDataTextInputDic,20,80);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "读取";
         _loc2_.addEventListener("click",onBtnBossActionRead);
         m_bossDataPanel.addChild(_loc2_);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "提交";
         _loc3_.addEventListener("click",onBtnBossActionSubmit);
         m_bossDataPanel.addChild(_loc3_);
         setCtrlsPos(m_bossDataPanel,[_loc2_,_loc3_],_loc1_);
      }
      
      private function onBtnBossActionClicked(param1:MouseEvent) : void
      {
         showPanel(m_bossDataPanel);
      }
      
      private function onBtnBossActionRead(param1:MouseEvent) : void
      {
         var _loc2_:BigBossAction = BossConfig.getInstance().getAction(int(m_bossDataTextInputDic["actionId"].text));
         if(!_loc2_)
         {
            return;
         }
         readData(m_bossDataTextInputDic,m_bossDatakeysArr,m_bossDatakeyToValueDic,_loc2_);
      }
      
      private function onBtnBossActionSubmit(param1:MouseEvent) : void
      {
         var _loc2_:BigBossAction = BossConfig.getInstance().getAction(int(m_bossDataTextInputDic["actionId"].text));
         if(!_loc2_)
         {
            return;
         }
         writeData(m_bossDataTextInputDic,m_bossDatakeysArr,m_bossDatakeyToValueDic,_loc2_);
      }
      
      private function createActionDataPanel() : void
      {
         m_actionDataPanel = createPanel(0,-100,200,400);
         var _loc11_:int = createLabelAndButtons(m_actionDataPanel,m_actionDatakeysArr,m_actionDataTextInputDic,20,50);
         var _loc12_:XyTextButton = new XyTextButton();
         _loc12_.labelText = "播放";
         _loc12_.addEventListener("click",onBtnActionDataPlayClicked);
         m_actionDataPanel.addChild(_loc12_);
         var _loc15_:XyTextButton = new XyTextButton();
         _loc15_.labelText = "提交";
         _loc15_.addEventListener("click",onBtnActionDataSubmitClicked);
         m_actionDataPanel.addChild(_loc15_);
         var _loc14_:XyTextButton = new XyTextButton();
         _loc14_.labelText = "读取";
         _loc14_.addEventListener("click",onBtnActionDataReadClicked);
         m_actionDataPanel.addChild(_loc14_);
         setCtrlsPos(m_actionDataPanel,[_loc12_,_loc15_,_loc14_],_loc11_);
         var _loc1_:XyTextButton = new XyTextButton();
         _loc1_.labelText = "关闭";
         _loc1_.addEventListener("click",onBtnActionDataCloseClicked);
         m_actionDataPanel.addChild(_loc1_);
         _loc1_.x = _loc12_.x + 68;
         _loc1_.y = _loc12_.y + 90;
         var _loc7_:XyTextButton = new XyTextButton();
         _loc7_.labelText = "替换";
         _loc7_.addEventListener("click",onSkillBtnClick);
         m_actionDataPanel.addChild(_loc7_);
         _loc7_.x = _loc12_.x;
         _loc7_.y = _loc12_.y + 120;
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "武器";
         _loc2_.addEventListener("click",onWeaponBtnClick);
         m_actionDataPanel.addChild(_loc2_);
         _loc2_.x = _loc12_.x;
         _loc2_.y = _loc12_.y + 90;
         var _loc9_:XyTextButton = new XyTextButton();
         _loc9_.labelText = "保存";
         _loc9_.addEventListener("click",onSkillActionSaveBtnClick);
         m_actionDataPanel.addChild(_loc9_);
         _loc9_.x = _loc12_.x + 68;
         _loc9_.y = _loc12_.y + 120;
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "导出";
         _loc3_.addEventListener("click",onSkillActionExportBtnClick);
         m_actionDataPanel.addChild(_loc3_);
         _loc3_.x = _loc12_.x + 136;
         _loc3_.y = _loc12_.y + 120;
         var _loc4_:Label = new Label();
         _loc4_.fontColor = 0;
         _loc4_.text = "怪物ID：";
         m_actionDataPanel.addChild(_loc4_);
         var _loc10_:XyTextInput = new XyTextInput();
         _loc10_.fontColor = 16777215;
         _loc10_.setActualSize(80,20);
         m_actionDataPanel.addChild(_loc10_);
         m_actionDataTextInputDic["classId"] = _loc10_;
         var _loc8_:Label = new Label();
         _loc8_.fontColor = 0;
         _loc4_.text = "动作ID：";
         m_actionDataPanel.addChild(_loc4_);
         var _loc13_:XyTextInput = new XyTextInput();
         _loc13_.fontColor = 16777215;
         _loc13_.setActualSize(80,20);
         m_actionDataPanel.addChild(_loc13_);
         m_actionDataTextInputDic["inputActionId"] = _loc13_;
         var _loc6_:XyCheckBox = new XyCheckBox();
         _loc6_.label = "使用";
         _loc6_.buttonMode = true;
         _loc6_.addEventListener("click",onMonsterChecked);
         m_actionDataPanel.addChild(_loc6_);
         var _loc5_:XyCheckBox = new XyCheckBox();
         _loc5_.label = "使用动作";
         _loc5_.buttonMode = true;
         _loc5_.addEventListener("click",onUseAction);
         m_actionDataPanel.addChild(_loc5_);
         setCtrlsPos(m_actionDataPanel,[_loc4_,_loc10_,_loc6_],_loc11_ + 30);
         setCtrlsPos(m_actionDataPanel,[_loc8_,_loc13_,_loc5_],_loc11_ + 70);
      }
      
      private function onBtnActionDataClicked(param1:MouseEvent) : void
      {
         showPanel(m_actionDataPanel);
      }
      
      private function onBtnActionDataPlayClicked(param1:MouseEvent) : void
      {
         var _loc2_:MonsterData = null;
         if(m_monsterChecked == false)
         {
            GameData.me.isEditor = true;
            GameData.me.actID = int(m_actionDataTextInputDic["id"].text);
            GameData.me.suitSoulId = int(m_actionDataTextInputDic["suitID"].text);
            GameData.me.isEditor = false;
         }
         else
         {
            _loc2_ = GameData.g_monsterList.getMonster(m_roleData.monsterId);
            if(m_roleData.actID == 2)
            {
               _loc2_.desPos.x = GameData.me.x;
               _loc2_.dir = _loc2_.desPos.x - _loc2_.x < 0 ? 8 : 10;
            }
            _loc2_.actID = m_roleData.actID;
         }
      }
      
      private function onBtnActionDataSubmitClicked(param1:MouseEvent) : void
      {
         var _loc3_:ActionData = null;
         if(m_monsterChecked == false)
         {
            _loc3_ = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
         }
         else
         {
            _loc3_ = DataActionControl.getInstance().getMonsterActionData("ACT_monster",m_roleData.classID,m_roleData.actID);
         }
         var _loc4_:String = writeData(m_actionDataTextInputDic,m_actionDatakeysArr,m_actionDatakeyToValueDic,_loc3_);
         var _loc2_:BitmapData = Global.g_ResourcesManager.getResForBitmap(_loc3_.m_cName,3);
         if(_loc2_)
         {
            _loc3_.m_width = _loc2_.width / _loc3_.m_fNum;
         }
         readData(m_actionDataTextInputDic,m_actionDatakeysArr,m_actionDatakeyToValueDic,_loc3_);
         System.setClipboard(_loc4_);
      }
      
      private function onSkillActionSaveBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:ActionData = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("当前没有保存的动作ID");
            return;
         }
         this.m_saveActionDic[m_roleData.classID + m_roleData.suitID.toString() + m_roleData.actID] = _loc2_;
         PromptControl.getInstance().autoDestroyText("保存当前动作ID配置成功");
      }
      
      private function onSkillActionExportBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:FileReference = new FileReference();
         var _loc3_:XML = genActionDataXml();
         _loc2_.save(_loc3_,"ACT_body.xml");
         _loc2_.addEventListener("complete",onSaveComplete);
      }
      
      private function onSaveComplete(param1:Event) : void
      {
         PromptControl.getInstance().autoDestroyText("导出配置成功");
      }
      
      private function genActionDataXml() : XML
      {
         var _loc6_:Array = null;
         var _loc3_:int = 0;
         var _loc9_:Object = null;
         var _loc7_:XML = null;
         var _loc10_:XML = null;
         var _loc8_:Object = null;
         var _loc4_:XML = null;
         var _loc12_:Object = null;
         var _loc2_:ActionData = null;
         var _loc13_:XML = <ACT_body name="ACT_body">
				</ACT_body>;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("ACT_body");
         if(_loc1_)
         {
            _loc6_ = [];
            if(m_actionDataList.length == 0)
            {
               for each(_loc8_ in _loc1_)
               {
                  if(_loc8_)
                  {
                     if(!(_loc8_ is String))
                     {
                        m_actionDataList[_loc8_.id] = _loc8_;
                     }
                  }
               }
            }
            _loc3_ = 0;
            while(_loc3_ < m_actionDataList.length)
            {
               _loc9_ = m_actionDataList[_loc3_];
               if(_loc9_)
               {
                  _loc7_ = <item></item>;
                  if(!(_loc9_ is String))
                  {
                     _loc7_.@id = _loc9_.id;
                     trace("id =" + _loc9_.id);
                     _loc7_.@name = _loc9_.name;
                     _loc7_.@nameH = _loc9_.nameH;
                     for(var _loc5_:Object in _loc9_)
                     {
                        _loc10_ = <suit></suit>;
                        if(_loc5_ is int)
                        {
                           _loc8_ = _loc9_[_loc5_];
                           _loc10_.@id = _loc8_.id;
                           if(_loc8_.name)
                           {
                              _loc10_.@name = _loc8_.name;
                           }
                           for(var _loc11_:Object in _loc8_)
                           {
                              _loc4_ = <action></action>;
                              if(_loc11_ is int)
                              {
                                 _loc12_ = _loc8_[_loc11_];
                                 _loc4_.@id = _loc12_.id;
                                 if(this.m_saveActionDic[_loc9_.id + _loc8_.id + _loc12_.id])
                                 {
                                    _loc2_ = this.m_saveActionDic[_loc9_.id + _loc8_.id + _loc12_.id];
                                    _loc4_.@rID = _loc2_.m_rid;
                                    _loc4_.@fNum = _loc2_.m_fNum;
                                    _loc4_.@witdh = _loc2_.m_width;
                                    _loc4_.@x = _loc2_.m_x;
                                    _loc4_.@y = _loc2_.m_y;
                                    _loc4_.@dStiff = _loc2_.m_dStiff;
                                    if(_loc2_.dJump > 0)
                                    {
                                       _loc4_.@dJump = _loc2_.dJump;
                                    }
                                    _loc4_.@dIval = _loc2_.m_dIval;
                                 }
                                 else
                                 {
                                    _loc4_.@rID = _loc12_.rID;
                                    _loc4_.@fNum = _loc12_.fNum;
                                    _loc4_.@witdh = _loc12_.witdh;
                                    _loc4_.@x = _loc12_.x;
                                    _loc4_.@y = _loc12_.y;
                                    _loc4_.@dStiff = _loc12_.dStiff;
                                    if(_loc12_.dJump)
                                    {
                                       _loc4_.@dJump = _loc12_.dJump;
                                    }
                                    _loc4_.@dIval = _loc12_.dIval;
                                 }
                                 _loc4_.@cName = _loc12_.cName;
                                 _loc10_.appendChild(_loc4_);
                              }
                           }
                           _loc7_.appendChild(_loc10_);
                        }
                     }
                     _loc13_.appendChild(_loc7_);
                  }
               }
               _loc3_++;
            }
         }
         return _loc13_;
      }
      
      private function onBtnActionDataCloseClicked(param1:MouseEvent) : void
      {
         m_actionDataPanel.visible = false;
         this.m_weaponPanel.visible = false;
         this.m_weaponEffPanel.visible = false;
      }
      
      private function onSkillBtnClick(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().openPanel();
         SoulSkillControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
      }
      
      private function onBtnActionDataReadClicked(param1:MouseEvent) : void
      {
         var _loc4_:ActionData = null;
         var _loc6_:ActionData = null;
         var _loc5_:ActionData = null;
         var _loc7_:MonsterData = null;
         var _loc2_:MonsterInfo = null;
         var _loc3_:ByteArray = null;
         var _loc8_:Monster = null;
         m_roleData.actID = int(m_actionDataTextInputDic["id"].text);
         m_roleData.suitID = int(m_actionDataTextInputDic["suitID"].text);
         if(m_roleData.actID == 0)
         {
            m_roleData.actID = 1;
         }
         if(m_monsterChecked == false)
         {
            if(m_otherClassChecked)
            {
               m_roleData.classID = m_actionDataTextInputDic["inputActionId"].text;
            }
            else
            {
               m_roleData.classID = GameData.me.classID;
            }
            _loc4_ = DataActionControl.getInstance().getPlayerActionData("ACT_body",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
            _loc6_ = DataActionControl.getInstance().getPlayerActionData("ACT_weapon",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
            _loc5_ = DataActionControl.getInstance().getPlayerActionData("ACT_weaponEff",m_roleData.classID,m_roleData.suitID,m_roleData.actID);
         }
         else
         {
            m_roleData.classID = int(m_actionDataTextInputDic["classId"].text);
            _loc4_ = DataActionControl.getInstance().getMonsterActionData("ACT_monster",m_roleData.classID,m_roleData.actID);
            _loc7_ = GameData.g_monsterList.getMonster(m_roleData.monsterId);
            _loc2_ = DataMonsterControl.getInstance().getMonInfo(m_roleData.classID);
            if(!_loc2_)
            {
               PromptControl.getInstance().autoDestroyText("配置不存在");
               return;
            }
            if(!_loc7_ || m_roleData.monsterId != 109527)
            {
               m_roleData.monsterId = 109527;
               _loc3_ = new ByteArray();
               _loc3_.writeInt(m_roleData.monsterId);
               _loc3_.writeUTF("测试怪物");
               _loc3_.writeInt(400);
               _loc3_.writeInt(400);
               _loc3_.writeShort(68);
               _loc3_.writeShort(40);
               _loc3_.writeByte(1);
               _loc3_.writeByte(1);
               _loc3_.writeInt(m_roleData.classID);
               _loc3_.writeShort(0);
               _loc3_.writeShort(0);
               _loc3_.writeByte(m_roleData.actID);
               _loc3_.writeInt(10000);
               _loc3_.writeInt(10000);
               _loc3_.writeInt(0);
               _loc3_.position = 0;
               CallbackReceiver.monsterEnter(_loc3_);
            }
            else
            {
               _loc7_.classID = m_roleData.classID;
               _loc7_.actID = m_roleData.actID;
               _loc8_ = RoleMonsterControl.getInstance().getMonster(m_roleData.monsterId) as Monster;
               _loc8_.reset(_loc7_);
            }
         }
         if(_loc4_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该动作不存在！");
            return;
         }
         readData(m_actionDataTextInputDic,m_actionDatakeysArr,m_actionDatakeyToValueDic,_loc4_);
         readData(m_weaponDataTextInputDic,m_weaponDatakeysArr,m_weaponDatakeyToValueDic,_loc6_);
         readData(m_weaponEffDataTextInputDic,m_weaponEffDatakeysArr,m_weaponEffDatakeyToValueDic,_loc5_);
      }
      
      private function createSkillDataPanel() : void
      {
         var _loc8_:XyTextButton = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         m_skillDataPanel = createPanel(-260,-200,260,500);
         var _loc3_:int = createLabelAndButtons(m_skillDataPanel,m_skillDatakeysArr,m_skillDataTextInputDic,20,110);
         var _loc7_:XyTextButton = new XyTextButton();
         _loc7_.labelText = "提交";
         _loc7_.addEventListener("click",onBtnSkillDataSubmitClicked);
         m_skillDataPanel.addChild(_loc7_);
         var _loc6_:XyTextButton = new XyTextButton();
         _loc6_.labelText = "读取";
         _loc6_.addEventListener("click",onBtnSkillDataReadClicked);
         m_skillDataPanel.addChild(_loc6_);
         setCtrlsPos(m_skillDataPanel,[_loc6_,_loc7_],_loc3_);
         m_btnShootList = [];
         var _loc1_:int = 7;
         var _loc2_:int = _loc3_ + 60;
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc5_ = 0;
            while(_loc5_ < 3)
            {
               _loc8_ = new XyTextButton();
               _loc8_.labelText = "2570020532";
               _loc8_.x = _loc1_;
               _loc8_.y = _loc2_;
               _loc8_.setActualSize(80,_loc8_.height);
               _loc8_.visible = false;
               _loc8_.addEventListener("click",onBtnSelectSkillItem);
               m_skillDataPanel.addChild(_loc8_);
               m_btnShootList.push(_loc8_);
               _loc1_ += _loc8_.width + 3;
               _loc5_++;
            }
            _loc1_ = 7;
            _loc2_ += 30;
            _loc4_++;
         }
      }
      
      private function onBtnSkillDataClicked(param1:MouseEvent) : void
      {
         showPanel(m_skillDataPanel);
      }
      
      private function createSkillListPanel() : void
      {
         m_skillListPanel = createPanel(-130,-100,130,300);
         m_txtSkillList = new TextField();
         m_txtSkillList.x = 10;
         m_txtSkillList.y = 20;
         m_txtSkillList.autoSize = "left";
         m_skillListPanel.addChild(m_txtSkillList);
      }
      
      private function onBtnSkillListClicked(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:String = null;
         var _loc4_:int = 0;
         showPanel(m_skillListPanel);
         if(m_skillListPanel.visible == true)
         {
            _loc3_ = GameData.g_skillList.getValues();
            _loc2_ = "";
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ += _loc3_[_loc4_].name + "：" + _loc3_[_loc4_].id + "\n";
               _loc4_++;
            }
            m_txtSkillList.text = _loc2_;
         }
      }
      
      private function onBtnSkillDataReadClicked(param1:MouseEvent) : void
      {
         var _loc4_:XyTextButton = null;
         var _loc2_:int = 0;
         m_roleData.skillID = int(m_skillDataTextInputDic["id"].text);
         var _loc3_:SkillData = GameData.g_skillList.getSkill(m_roleData.skillID);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该技能不存在！");
            return;
         }
         readData(m_skillDataTextInputDic,m_skillDatakeysArr,m_skillDatakeyToValueDic,_loc3_);
         _loc2_ = 0;
         while(_loc2_ < m_btnShootList.length)
         {
            m_btnShootList[_loc2_].visible = false;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc3_.skillItemid.length)
         {
            _loc4_ = m_btnShootList[_loc2_] as XyTextButton;
            _loc4_.labelText = String(_loc3_.skillItemid[_loc2_]);
            _loc4_.visible = true;
            _loc2_++;
         }
      }
      
      private function onBtnSkillDataSubmitClicked(param1:MouseEvent) : void
      {
         var _loc2_:SkillData = GameData.g_skillList.getSkill(m_roleData.skillID);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该技能不存在！");
            return;
         }
         var _loc3_:String = writeData(m_skillDataTextInputDic,m_skillDatakeysArr,m_skillDatakeyToValueDic,_loc2_);
         _loc2_ = GameData.g_skillAll.getSkill(m_roleData.skillID);
         writeData(m_skillDataTextInputDic,m_skillDatakeysArr,m_skillDatakeyToValueDic,_loc2_);
      }
      
      private function onBtnSelectSkillItem(param1:MouseEvent) : void
      {
         var _loc2_:int = int((param1.target as XyTextButton).labelText);
         onBtnShootListClicked(null);
         onBtnShootDataReadClicked(param1,_loc2_);
      }
      
      private function createShootDataPanel() : void
      {
         m_shootDataPanel = createPanel(-260,-220,260,600);
         var _loc3_:int = createLabelAndButtons(m_shootDataPanel,m_shootDatakeysArr,m_shootDataTextInputDic,20,110);
         var _loc6_:XyTextButton = new XyTextButton();
         _loc6_.labelText = "提交";
         _loc6_.addEventListener("click",onBtnShootDataSubmitClicked);
         m_shootDataPanel.addChild(_loc6_);
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = "读取";
         _loc4_.addEventListener("click",onBtnShootDataReadClicked);
         m_shootDataPanel.addChild(_loc4_);
         setCtrlsPos(m_shootDataPanel,[_loc4_,_loc6_],_loc3_);
         _loc3_ = createLabelAndButtons(m_shootDataPanel,m_actionData2keysArr,m_actionDataTextInput2Dic,_loc3_ + 30,110);
         var _loc5_:XyTextButton = new XyTextButton();
         _loc5_.labelText = "提交";
         _loc5_.addEventListener("click",onBtnShootDataSubmit2Clicked);
         m_shootDataPanel.addChild(_loc5_);
         var _loc7_:XyTextButton = new XyTextButton();
         _loc7_.labelText = "读取";
         _loc7_.addEventListener("click",onBtnShootDataRead2Clicked);
         m_shootDataPanel.addChild(_loc7_);
         var _loc1_:XyTextButton = new XyTextButton();
         _loc1_.labelText = "保存";
         _loc1_.addEventListener("click",onBtnShootDataSaveClicked);
         m_shootDataPanel.addChild(_loc1_);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "导出";
         _loc2_.addEventListener("click",onShootActionDataExportBtnClick);
         m_shootDataPanel.addChild(_loc2_);
         setCtrlsPos(m_shootDataPanel,[_loc7_,_loc5_,_loc1_,_loc2_],_loc3_);
         m_shootDataPanel.addEventListener("mouseDown",onMouseDown);
         m_shootDataPanel.addEventListener("mouseUp",onMouseUp);
      }
      
      private function onBtnShootListClicked(param1:MouseEvent) : void
      {
         showPanel(m_shootDataPanel);
      }
      
      private function onBtnShootDataSubmitClicked(param1:MouseEvent) : void
      {
         var _loc2_:ShootData = DataSkillControl.getInstance()._getShootSkillData2(m_roleData.shootID);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该飞行器不存在！");
            return;
         }
         var _loc3_:String = writeData(m_shootDataTextInputDic,m_shootDatakeysArr,m_shootDatakeyToValueDic,_loc2_);
      }
      
      private function onBtnShootDataReadClicked(param1:MouseEvent, param2:int = 0) : void
      {
         if(param2 != 0)
         {
            m_roleData.shootID = param2;
         }
         else
         {
            m_roleData.shootID = int(m_shootDataTextInputDic["id"].text);
         }
         var _loc3_:ShootData = DataSkillControl.getInstance()._getShootSkillData2(m_roleData.shootID);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该飞行器不存在！");
            return;
         }
         readData(m_shootDataTextInputDic,m_shootDatakeysArr,m_shootDatakeyToValueDic,_loc3_);
         onBtnShootDataRead2Clicked(param1,2);
      }
      
      private function onBtnShootDataSubmit2Clicked(param1:MouseEvent) : void
      {
         var _loc2_:ShootData = DataSkillControl.getInstance()._getShootSkillData2(m_roleData.shootID);
         var _loc3_:ActionData = DataActionControl.getInstance().getActionData("ACT_shootCfg",_loc2_.shootMovieID,m_roleData.shootActID);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该飞行器ActionData不存在！");
            return;
         }
         var _loc4_:String = writeData(m_actionDataTextInput2Dic,m_actionData2keysArr,m_actionData2keyToValueDic,_loc3_);
      }
      
      private function onBtnShootDataSaveClicked(param1:MouseEvent) : void
      {
         var _loc2_:ShootData = DataSkillControl.getInstance()._getShootSkillData2(m_roleData.shootID);
         var _loc3_:ActionData = DataActionControl.getInstance().getActionData("ACT_shootCfg",_loc2_.shootMovieID,m_roleData.shootActID);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该飞行器ActionData不存在！");
            return;
         }
         this.m_shootActionDic[_loc2_.shootMovieID + _loc3_.m_id.toString()] = _loc3_;
         PromptControl.getInstance().autoDestroyText("保存该飞行器ActionData配置成功");
      }
      
      private function onShootActionDataExportBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:FileReference = new FileReference();
         var _loc3_:XML = genShootActionDataXml();
         _loc2_.save(_loc3_,"ACT_shootCfg.xml");
         _loc2_.addEventListener("complete",onSaveShootActionDataComplete);
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return int(param1.id) - int(param2.id);
      }
      
      private function genShootActionDataXml() : XML
      {
         var _loc10_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:XML = null;
         var _loc6_:XML = null;
         var _loc8_:Object = null;
         var _loc4_:ActionData = null;
         var _loc9_:XML = <ACT_shootCfg name="ACT_shootCfg">
				</ACT_shootCfg>;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("ACT_shootCfg");
         if(_loc2_)
         {
            _loc10_ = [];
            if(m_shootActionDataList.length == 0)
            {
               for each(_loc3_ in _loc2_)
               {
                  if(_loc3_)
                  {
                     if(!(_loc3_ is String))
                     {
                        m_shootActionDataList.push(_loc3_);
                     }
                  }
               }
               m_shootActionDataList.sort(compare);
            }
            _loc5_ = 0;
            while(_loc5_ < m_shootActionDataList.length)
            {
               _loc3_ = m_shootActionDataList[_loc5_];
               if(_loc3_)
               {
                  _loc1_ = <item></item>;
                  if(!(_loc3_ is String))
                  {
                     _loc1_.@id = _loc3_.id;
                     trace("id =" + _loc3_.id);
                     _loc1_.@name = _loc3_.name;
                     for(var _loc7_:Object in _loc3_)
                     {
                        _loc6_ = <action></action>;
                        if(_loc7_ is int)
                        {
                           _loc8_ = _loc3_[_loc7_];
                           _loc6_.@id = _loc8_.id;
                           if(this.m_shootActionDic[_loc3_.id + _loc8_.id])
                           {
                              _loc4_ = this.m_shootActionDic[_loc3_.id + _loc8_.id];
                              _loc6_.@rID = _loc4_.m_rid;
                              _loc6_.@fNum = _loc4_.m_fNum;
                              _loc6_.@isVertical = _loc4_.m_isVertical;
                              _loc6_.@witdh = _loc4_.m_width;
                              _loc6_.@x = _loc4_.m_x;
                              _loc6_.@y = _loc4_.m_y;
                              _loc6_.@dStiff = _loc4_.m_dStiff;
                              if(_loc4_.m_startFrame > 0)
                              {
                                 _loc6_.@startFrame = _loc4_.m_startFrame;
                              }
                              _loc6_.@dIval = _loc4_.m_dIval;
                              _loc6_.@cName = _loc8_.cName;
                              _loc6_.@filterColor = _loc4_.m_filterColor;
                           }
                           else
                           {
                              _loc6_.@rID = _loc8_.rID;
                              _loc6_.@fNum = _loc8_.fNum;
                              _loc6_.@isVertical = _loc8_.isVertical;
                              _loc6_.@witdh = _loc8_.witdh;
                              _loc6_.@x = _loc8_.x;
                              _loc6_.@y = _loc8_.y;
                              _loc6_.@dStiff = _loc8_.dStiff;
                              if(_loc8_.startFrame)
                              {
                                 _loc6_.@startFrame = _loc8_.startFrame;
                              }
                              _loc6_.@dIval = _loc8_.dIval;
                              _loc6_.@cName = _loc8_.cName;
                              _loc6_.@filterColor = _loc8_.filterColor;
                           }
                           _loc1_.appendChild(_loc6_);
                        }
                     }
                     _loc9_.appendChild(_loc1_);
                  }
               }
               _loc5_++;
            }
         }
         return _loc9_;
      }
      
      private function onSaveShootActionDataComplete(param1:Event) : void
      {
         PromptControl.getInstance().autoDestroyText("导出配置成功");
      }
      
      private function onBtnShootDataRead2Clicked(param1:MouseEvent, param2:int = 0) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ShootData = DataSkillControl.getInstance()._getShootSkillData2(m_roleData.shootID);
         if(param2 != 0)
         {
            m_roleData.shootActID = param2;
         }
         else
         {
            m_roleData.shootActID = int(m_actionDataTextInput2Dic["id"].text);
         }
         if(m_roleData.shootActID == 0)
         {
            m_roleData.shootActID = 1;
         }
         if(GameData.me.skinItem > 0)
         {
            _loc4_ = 0;
            _loc4_ = int(_loc3_.getSkinMovieId(GameData.me.skinItem));
            _loc3_.shootMovieID = _loc4_;
         }
         var _loc5_:ActionData = DataActionControl.getInstance().getActionData("ACT_shootCfg",_loc3_.shootMovieID,m_roleData.shootActID);
         if(_loc5_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该飞行器ActionData不存在！");
            return;
         }
         readData(m_actionDataTextInput2Dic,m_actionData2keysArr,m_actionData2keyToValueDic,_loc5_);
      }
      
      private function onMonsterChecked(param1:MouseEvent) : void
      {
         m_monsterChecked = (param1.target as XyCheckBox).selected;
      }
      
      private function onUseAction(param1:MouseEvent) : void
      {
         m_otherClassChecked = (param1.target as XyCheckBox).selected;
         if((param1.target as XyCheckBox).selected)
         {
            m_roleData["classID"] = m_actionDataTextInputDic["inputActionId"].text;
         }
      }
      
      private function createPanel(param1:int = -200, param2:int = -100, param3:int = 200, param4:int = 400) : Panel
      {
         var _loc6_:Panel = new Panel();
         _loc6_.setActualSize(param3,param4);
         _loc6_.x = param1;
         _loc6_.y = param2;
         addChild(_loc6_);
         _loc6_.visible = false;
         var _loc5_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         if(_loc5_)
         {
            _loc5_.y = 20;
            _loc5_.width = param3;
            _loc5_.height = param4;
            _loc6_.addChild(_loc5_);
         }
         return _loc6_;
      }
      
      private function createLabelAndButtons(param1:Panel, param2:Array, param3:Dictionary, param4:int = 20, param5:int = 50, param6:Array = null) : int
      {
         var _loc10_:Label = null;
         var _loc7_:XyTextInput = null;
         var _loc9_:int = 0;
         var _loc8_:int = 5;
         _loc9_ = 0;
         while(_loc9_ < param2.length)
         {
            _loc10_ = new Label();
            _loc10_.fontColor = 0;
            _loc10_.text = param2[_loc9_] + "：";
            _loc10_.x = _loc8_;
            _loc10_.y = param4;
            _loc10_.setActualSize(param5,20);
            param1.addChild(_loc10_);
            _loc7_ = new XyTextInput();
            _loc7_.fontColor = 16777215;
            if(param6)
            {
               _loc7_.setActualSize(140,param6[_loc9_]);
               _loc7_.textField.wordWrap = true;
               _loc7_.textField.width = 140;
               _loc7_.textField.height = param6[_loc9_];
               _loc7_.textField.multiline = true;
            }
            else
            {
               _loc7_.setActualSize(140,20);
            }
            _loc7_.x = _loc8_ + _loc10_.width;
            _loc7_.y = param4;
            param1.addChild(_loc7_);
            param3[param2[_loc9_]] = _loc7_;
            if(param6)
            {
               param4 += param6[_loc9_];
            }
            else
            {
               param4 += 20;
            }
            _loc9_++;
         }
         return param4;
      }
      
      private function readData(param1:Dictionary, param2:Array, param3:Object, param4:Object) : void
      {
         var _loc5_:XyTextInput = null;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc5_ = param1[param2[_loc7_]];
            _loc6_ = param3[param2[_loc7_]];
            if(param4)
            {
               if(_loc6_.type == "arr")
               {
                  _loc5_.text = String(param4[_loc6_.name]);
               }
               else if(_loc6_.type == "tbl")
               {
                  _loc5_.text = numberTableToString(param4[_loc6_.name] as Array);
               }
               else if(_loc6_.type == "str")
               {
                  _loc5_.text = param4[_loc6_.name];
               }
               else if(_loc6_.type == "int")
               {
                  _loc5_.text = String(param4[_loc6_.name]);
               }
               else if(_loc6_.type == "num")
               {
                  _loc5_.text = String(param4[_loc6_.name]);
               }
               else if(_loc6_.type == "spe")
               {
                  if(_loc6_.name == "hitTestOffset")
                  {
                     _loc5_.text = param4.x + "," + param4.y + "," + param4.z;
                  }
                  else if(_loc6_.name == "hitTestRange")
                  {
                     _loc5_.text = param4.rangeX + "," + param4.rangeY + "," + param4.rangeZ + "," + param4.rangeR;
                  }
                  else if(_loc6_.name == "speedXYZ")
                  {
                     _loc5_.text = param4.speedX + "," + param4.speedY + "," + param4.speedZ;
                  }
                  else if(_loc6_.name == "placeOffset")
                  {
                     _loc5_.text = param4.placeX + "," + param4.placeY + "," + param4.placeZ;
                  }
                  else if(_loc6_.name == "hurtCube")
                  {
                     _loc5_.text = param4.rangX + "," + param4.rangY + "," + param4.rangZ;
                  }
               }
            }
            else
            {
               _loc5_.text = "";
            }
            _loc7_++;
         }
      }
      
      private function writeData(param1:Dictionary, param2:Array, param3:Object, param4:Object) : String
      {
         var _loc9_:XyTextInput = null;
         var _loc11_:Object = null;
         var _loc7_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:Array = null;
         var _loc10_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc8_:String = "<action";
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc9_ = param1[param2[_loc7_]];
            switch((_loc11_ = param3[param2[_loc7_]]).type)
            {
               case "arr":
                  param4[_loc11_.name] = ToNumberArray(_loc9_.text);
                  break;
               case "tbl":
                  param4[_loc11_.name] = ToNumberTable(_loc9_.text);
                  break;
               case "int":
                  param4[_loc11_.name] = int(_loc9_.text);
                  break;
               case "str":
                  param4[_loc11_.name] = _loc9_.text;
                  break;
               case "num":
                  param4[_loc11_.name] = Number(_loc9_.text);
                  break;
               case "spe":
                  if(_loc11_.name == "hitTestOffset")
                  {
                     _loc6_ = ToNumberArray(_loc9_.text);
                     param4.x = _loc6_[0];
                     param4.y = _loc6_[1];
                     param4.z = _loc6_[2];
                  }
                  else if(_loc11_.name == "hitTestRange")
                  {
                     _loc5_ = ToNumberArray(_loc9_.text);
                     param4.rangeX = _loc5_[0];
                     param4.rangeY = _loc5_[1];
                     param4.rangeZ = _loc5_[2];
                     param4.rangeR = _loc5_[3];
                  }
                  else if(_loc11_.name == "speedXYZ")
                  {
                     _loc10_ = ToNumberArray(_loc9_.text);
                     param4.speedX = _loc10_[0];
                     param4.speedY = _loc10_[1];
                     param4.speedZ = _loc10_[2];
                  }
                  else if(_loc11_.name == "placeOffset")
                  {
                     _loc12_ = ToNumberArray(_loc9_.text);
                     param4.placeX = _loc12_[0];
                     param4.placeY = _loc12_[1];
                     param4.placeZ = _loc12_[2];
                  }
                  else if(_loc11_.name == "hurtCube")
                  {
                     _loc13_ = ToNumberArray(_loc9_.text);
                     param4.rangX = _loc13_[0];
                     param4.rangY = _loc13_[1];
                     param4.rangZ = _loc13_[2];
                  }
            }
            if(_loc11_.skip == false)
            {
               _loc8_ = _loc8_ + " " + param2[_loc7_] + "=" + "\"" + _loc9_.text + "\"";
            }
            _loc7_++;
         }
         return _loc8_ + "/>";
      }
      
      private function setCtrlsPos(param1:DisplayObject, param2:Array, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = param1.width / param2.length;
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            param2[_loc6_].x = (_loc5_ - param2[_loc6_].width) / 2 + _loc4_;
            param2[_loc6_].y = param3;
            _loc4_ += _loc5_;
            _loc6_++;
         }
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc4_:Array = param1.split(param2);
         var _loc3_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_.push(Number(_loc4_[_loc5_]));
            _loc5_++;
         }
         return _loc3_;
      }
      
      private function ToNumberTable(param1:String) : Array
      {
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         if(param1.length == 0)
         {
            return [];
         }
         var _loc7_:Array = param1.split(";");
         var _loc6_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc4_].toString().split(",");
            _loc2_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_.push(Number(_loc3_[_loc5_]));
               _loc5_++;
            }
            _loc6_.push(_loc2_);
            _loc4_++;
         }
         return _loc6_;
      }
      
      private function numberTableToString(param1:Array) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "";
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ += param1[_loc2_].toString();
            if(_loc2_ != param1.length - 1)
            {
               _loc3_ += ";";
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = param1.currentTarget as Sprite;
         _loc2_.startDrag();
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = param1.currentTarget as Sprite;
         _loc2_.stopDrag();
      }
      
      private function createFootDataPanel() : void
      {
         m_footPanel = createPanel(-260,-200,260,280);
         var _loc2_:int = createLabelAndButtons(m_footPanel,m_effectDatakeysArr,m_effectDataTextInputDic,25,110);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "读取";
         _loc3_.addEventListener("click",onBtnFootDataReadClicked);
         m_footPanel.addChild(_loc3_);
         var _loc1_:XyTextButton = new XyTextButton();
         _loc1_.labelText = "保存";
         _loc1_.addEventListener("click",onBtnFootDataSaveClicked);
         m_footPanel.addChild(_loc1_);
         setCtrlsPos(m_effectPanel,[_loc3_,_loc1_],_loc2_ + 10);
      }
      
      private function onBtnFootDataSaveClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = int(m_effectDataTextInputDic["id"].text);
         var _loc2_:ActionData = DataActionControl.getInstance().getActionData("ACT_movie",-1,_loc3_);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该特效不存在！");
            return;
         }
         var _loc4_:String = writeData(m_effectDataTextInputDic,m_effectDatakeysArr,m_effectDatakeyToValueDic,_loc2_);
      }
      
      private function onBtnFootDataReadClicked(param1:MouseEvent, param2:int = 0) : void
      {
         var _loc4_:int = int(m_effectDataTextInputDic["id"].text);
         var _loc3_:ActionData = DataActionControl.getInstance().getActionData("ACT_movie",-1,_loc4_);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该特效不存在！");
            return;
         }
         readData(m_effectDataTextInputDic,m_effectDatakeysArr,m_effectDatakeyToValueDic,_loc3_);
      }
      
      private function onBtnFootDataClicked(param1:MouseEvent) : void
      {
         showPanel(m_footPanel);
      }
      
      private function onBtnEffectDataClicked(param1:MouseEvent) : void
      {
         showPanel(m_effectPanel);
      }
      
      private function createEffectDataPanel() : void
      {
         m_effectPanel = createPanel(-260,-200,260,280);
         var _loc3_:int = createLabelAndButtons(m_effectPanel,m_effectDatakeysArrE,m_effectDataTextInputDicE,25,110);
         var _loc5_:XyTextButton = new XyTextButton();
         _loc5_.labelText = "播放";
         _loc5_.addEventListener("click",onBtnEffectDataPlayClicked);
         m_effectPanel.addChild(_loc5_);
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = "读取";
         _loc4_.addEventListener("click",onBtnEffectDataReadClicked);
         m_effectPanel.addChild(_loc4_);
         var _loc1_:XyTextButton = new XyTextButton();
         _loc1_.labelText = "保存";
         _loc1_.addEventListener("click",onBtnEffectDataSaveClicked);
         m_effectPanel.addChild(_loc1_);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "导出";
         _loc2_.addEventListener("click",onBtnEffectDataExportBtnClick);
         m_effectPanel.addChild(_loc2_);
         setCtrlsPos(m_effectPanel,[_loc4_,_loc5_,_loc1_,_loc2_],_loc3_ + 10);
         m_effectPanel.addEventListener("mouseDown",onMouseDown);
         m_effectPanel.addEventListener("mouseUp",onMouseUp);
      }
      
      private function onBtnEffectDataReadClicked(param1:MouseEvent, param2:int = 0) : void
      {
         if(param2 != 0)
         {
            m_roleData.effectID = param2;
         }
         else
         {
            m_roleData.effectID = int(m_effectDataTextInputDicE["id"].text);
         }
         var _loc3_:ActionData = DataActionControl.getInstance().getActionData("ACT_buff",-1,m_roleData.effectID);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该特效不存在！");
            return;
         }
         readData(m_effectDataTextInputDicE,m_effectDatakeysArrE,m_effectDatakeyToValueDicE,_loc3_);
      }
      
      private function onBtnEffectDataPlayClicked(param1:MouseEvent) : void
      {
         var m_displayRole:IRenderItem;
         var layer:int;
         var e:MouseEvent = param1;
         var actionData:ActionData = DataActionControl.getInstance().getActionData("ACT_buff",-1,m_roleData.effectID);
         if(actionData == null)
         {
            PromptControl.getInstance().autoDestroyText("该特效不存在！");
            return;
         }
         m_displayRole = RolePlayerControl.getInstance().getPlayer(GameData.me.id);
         layer = 1;
         m_displayRole.addEffect(m_roleData.effectID,m_roleData.effectID,layer);
         setTimeout(function():void
         {
            m_displayRole.removeEffect(m_roleData.effectID);
         },5000);
      }
      
      private function onBtnEffectDataSaveClicked(param1:MouseEvent) : void
      {
         var _loc2_:ActionData = DataActionControl.getInstance().getActionData("ACT_buff",-1,m_roleData.effectID);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该特效不存在！");
            return;
         }
         var _loc3_:String = writeData(m_effectDataTextInputDicE,m_effectDatakeysArrE,m_effectDatakeyToValueDicE,_loc2_);
         this.m_effectActionDic[m_roleData.effectID] = _loc2_;
         PromptControl.getInstance().autoDestroyText("保存特效配置成功");
      }
      
      private function onBtnEffectDataExportBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:FileReference = new FileReference();
         var _loc3_:XML = genEffectActionDataXml();
         _loc2_.save(_loc3_,"ACT_buff.xml");
         _loc2_.addEventListener("complete",onSaveShootActionDataComplete);
      }
      
      private function genEffectActionDataXml() : XML
      {
         var _loc8_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc3_:ActionData = null;
         var _loc7_:XML = <ACT_buff name="ACT_buff">
				</ACT_buff>;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("ACT_buff");
         if(_loc1_)
         {
            _loc8_ = [];
            if(m_effectActionDataList.length == 0)
            {
               for each(_loc2_ in _loc1_)
               {
                  if(_loc2_)
                  {
                     if(!(_loc2_ is String))
                     {
                        m_effectActionDataList.push(_loc2_);
                     }
                  }
               }
               m_effectActionDataList.sort(compare);
            }
            _loc4_ = 0;
            while(_loc4_ < m_effectActionDataList.length)
            {
               _loc2_ = m_effectActionDataList[_loc4_];
               if(_loc2_)
               {
                  _loc5_ = <action></action>;
                  _loc6_ = _loc2_;
                  _loc5_.@id = _loc6_.id;
                  if(this.m_effectActionDic[_loc6_.id])
                  {
                     _loc3_ = this.m_effectActionDic[_loc6_.id];
                     _loc5_.@rID = _loc3_.m_rid;
                     _loc5_.@fNum = _loc3_.m_fNum;
                     _loc5_.@witdh = _loc3_.m_width;
                     _loc5_.@x = _loc3_.m_x;
                     _loc5_.@y = _loc3_.m_y;
                     _loc5_.@dStiff = _loc3_.m_dStiff;
                     if(_loc3_.m_isFlip > 0)
                     {
                        _loc5_.@isflip = _loc3_.m_isFlip;
                     }
                     else if(_loc6_.isflip)
                     {
                        _loc5_.@isflip = _loc6_.isflip;
                     }
                     _loc5_.@dIval = _loc3_.m_dIval;
                     _loc5_.@cName = _loc6_.cName;
                     _loc5_.@filterColor = _loc3_.m_filterColor;
                  }
                  else
                  {
                     _loc5_.@rID = _loc6_.rID;
                     _loc5_.@fNum = _loc6_.fNum;
                     _loc5_.@witdh = _loc6_.witdh;
                     _loc5_.@x = _loc6_.x;
                     _loc5_.@y = _loc6_.y;
                     _loc5_.@dStiff = _loc6_.dStiff;
                     if(_loc6_.isflip)
                     {
                        _loc5_.@isflip = _loc6_.isflip;
                     }
                     _loc5_.@dIval = _loc6_.dIval;
                     _loc5_.@cName = _loc6_.cName;
                     _loc5_.@filterColor = _loc6_.filterColor;
                  }
                  _loc7_.appendChild(_loc5_);
               }
               _loc4_++;
            }
         }
         return _loc7_;
      }
      
      private function onBtnMonAIClicked(param1:MouseEvent) : void
      {
         showPanel(m_monAIpanel);
      }
      
      private function createMonAIDataPanel() : void
      {
         m_monAIpanel = createPanel(-230,-120,230,380);
         var _loc1_:int = createLabelAndButtons(m_monAIpanel,m_monAIKeysArr,m_monAITextInputDic,20,80,m_monAIHeight);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "读取";
         _loc2_.x = 10;
         _loc2_.y = 360;
         _loc2_.addEventListener("click",onBtnMonAISkillRead);
         m_monAIpanel.addChild(_loc2_);
         var _loc3_:XyTextButton = new XyTextButton();
         _loc3_.labelText = "提交";
         _loc3_.x = 90;
         _loc3_.y = 360;
         _loc3_.addEventListener("click",onBtnMonAISkillSubmit);
         m_monAIpanel.addChild(_loc3_);
         var _loc4_:XyTextButton = new XyTextButton();
         _loc4_.labelText = "招怪";
         _loc4_.x = 170;
         _loc4_.y = 360;
         _loc4_.addEventListener("click",onBtnMonAISkillCall);
         m_monAIpanel.addChild(_loc4_);
      }
      
      private function onBtnMonAISkillCall(param1:MouseEvent) : void
      {
         DebugSend.requestCallMon(int(m_monAITextInputDic["MonID"].text));
      }
      
      private function onBtnMonAISkillRead(param1:MouseEvent) : void
      {
         DebugSend.requestMonAIInfo(int(m_monAITextInputDic["MonID"].text));
      }
      
      private function onBtnMonAISkillSubmit(param1:MouseEvent) : void
      {
         var _loc2_:Object = {};
         writeData(m_monAITextInputDic,m_monAIKeysArr,m_monAIkeyToValueDic,_loc2_);
         var _loc3_:String = "{";
         for(var _loc4_:String in _loc2_)
         {
            if(!(_loc4_ == "MonID" || _loc4_ == "ObjId"))
            {
               _loc3_ += _loc4_ + "=" + _loc2_[_loc4_] + ",";
            }
         }
         _loc3_ += "}";
         DebugSend.requestSubmitMonAI(int(m_monAITextInputDic["MonID"].text),_loc3_);
      }
      
      public function updateMonAIData(param1:Object) : void
      {
         readData(m_monAITextInputDic,m_monAIKeysArr,m_monAIkeyToValueDic,param1);
      }
   }
}

