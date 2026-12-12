package render.role
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.IRenderControl;
   import control.TimeManage;
   import control.ai.AIManager;
   import control.data.DataMonsterControl;
   import control.effect.ActDeclayContol;
   import control.events.DataRoleEvent;
   import control.load.IBitmapDataHolder;
   import control.particle.ChakraFactory;
   import control.pass.PassControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.ridePet.RidePetControl;
   import control.room.RoomControl;
   import data.ActionData;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.IActionDataHolder;
   import data.IroleData;
   import data.MonsterData;
   import data.hunterSoul.HunterDataModel;
   import data.map.MonsterInfo;
   import data.taskData.TaskDataUtil;
   import event.CellWrapperEvent;
   import event.LocalEvent;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import func.kingdom.KingdomModule;
   import func.mission.MissionModule;
   import func.sportGameThird.SportGameThirdControl;
   import module.ModuleManager;
   import module.StaticModule;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.worldTreasure.WorldTreasureControl;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.cell.CellGraphicsWrapperPlayer;
   import render.cell.ICell;
   import render.tip.ViewTip;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.footrender.FootRenderController;
   import ui.newGuide.NewGuideControl;
   import ui.properties.TypeSetting;
   import ui.story.StoryShowKeyButton;
   import ui.uiEffect.UIEffectManage;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.TextFieldUtil;
   
   public class Monster extends Sprite implements IRenderItem
   {
      
      protected var m_currHurtTime:int = 0;
      
      protected var m_currPosID:int = 0;
      
      protected var m_currXAdd:int = 0;
      
      protected var m_currYAdd:int = 0;
      
      protected var m_currScale:Number = 0;
      
      protected var m_body:ICell;
      
      protected var m_soulBody:ICell;
      
      protected var m_weapon:ICell;
      
      protected var m_weaponEff:ICell;
      
      protected var m_effect:ICell;
      
      private var m_shadow:ICell;
      
      private var m_renderManager:IRenderControl;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      protected var m_actionDataHolder:IActionDataHolder;
      
      protected var m_shape:Shape;
      
      private var m_drawMatrix:Matrix;
      
      protected var m_data:IroleData;
      
      private var m_bodyChangeReturnID:int = -1;
      
      private var m_nameBitmapData:BitmapData;
      
      protected var lastPlayerActId:int;
      
      private var m_stopRender:Boolean;
      
      private var m_h:int;
      
      protected var m_nameHeight:int;
      
      private var m_effectUPDic:Dictionary;
      
      private var m_effectDownDic:Dictionary;
      
      private var m_shadowType:int;
      
      private var debugText:TextField;
      
      private var m_debugShape:Shape;
      
      private var m_sayTip:ViewTip;
      
      private var m_cdTip:ViewTip;
      
      private var lastSay:int;
      
      private var m_monInfo:MonsterInfo;
      
      private var _m__aiState:int;
      
      private var m_hasPreLoad:Boolean = false;
      
      private var m_isDraw:Boolean;
      
      private var m_isDrawNextFrame:Boolean;
      
      public var select:Boolean = false;
      
      private var m_sayWords:Array;
      
      private var m_showHPBar:Boolean;
      
      protected var m_roleHpBar:RoleHPBar;
      
      protected var m_classId:int;
      
      protected var m_actId:int;
      
      private var m_mouseOver:Boolean;
      
      private var m_isInitClick:Boolean;
      
      private var m_keyButton:StoryShowKeyButton;
      
      private var m_currentPetSoulId:int = -1;
      
      private var m_textField:TextField;
      
      protected var m_backShadowType:uint = 0;
      
      protected var m_frontShadowType:uint = 0;
      
      protected var m_stopRenderShadowAndName:Boolean;
      
      public function Monster(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super();
         m_renderManager = param3;
         m_bitmapDataHolder = param1;
         m_actionDataHolder = param2;
         aiState = 1;
         init();
      }
      
      public function startSoulBreak() : void
      {
         if(m_soulBody)
         {
            (m_soulBody as CellGraphicsWrapper).startBreakSoul();
         }
      }
      
      public function get aiState() : int
      {
         return _m__aiState;
      }
      
      public function set showHPBar(param1:Boolean) : void
      {
         this.m_showHPBar = param1;
      }
      
      private function onChangeHP(param1:DataRoleEvent) : void
      {
         this.m_isDrawNextFrame = true;
      }
      
      public function set aiState(param1:int) : void
      {
         if(_m__aiState == param1)
         {
            return;
         }
         if(_m__aiState == 1 && param1 == 4)
         {
            if(m_monInfo != null)
            {
               this.say(m_monInfo.atkTalk);
            }
         }
         _m__aiState = param1;
      }
      
      public function onDeath() : void
      {
         if(m_monInfo == null)
         {
            return;
         }
         ChakraFactory.getInstance().popUpChakra(this,RolePlayerControl.getInstance().getPlayer(GameData.g_id));
         m_data.isDead = true;
         if(Math.random() > 0.5)
         {
            return;
         }
         this.m_sayTip.visible = false;
         this.m_sayWords.length = 0;
         this.say(this.m_monInfo.dieTalk);
         PassControl.getInstance().onMonsterDeath(m_monInfo);
      }
      
      private function init() : void
      {
         mouseChildren = false;
         tabEnabled = false;
         m_sayWords = [];
         m_shape = new Shape();
         addChild(m_shape);
         m_body = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics,5);
         m_effect = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics);
         m_shadow = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics);
         m_body.addEventListener("bitmapDataLoadComplete",onCellBitmapDataComplete);
         m_body.addEventListener("ActionChange",onBodyChange);
         m_weapon = new CellGraphicsWrapperPlayer(m_bitmapDataHolder,m_shape.graphics,5);
         m_weaponEff = new CellGraphicsWrapperPlayer(m_bitmapDataHolder,m_shape.graphics,5);
         m_soulBody = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics,5);
         m_soulBody.addEventListener("bitmapDataLoadComplete",onCellBitmapDataComplete);
         m_soulBody.addEventListener("ActionChange",onBodyChange);
         (m_soulBody as CellGraphicsWrapper).soulBodyOffset = 0;
         (m_soulBody as CellGraphicsWrapper).isBreakSoul = true;
         m_drawMatrix = new Matrix();
         m_effectUPDic = new Dictionary(true);
         m_effectDownDic = new Dictionary(true);
         this.m_sayTip = new ViewTip();
         this.m_sayTip.setStyleSheet(TypeSetting.getCSS());
         this.m_sayTip.setTextXY(null);
         this.m_sayTip.visible = false;
         this.addChild(this.m_sayTip);
         TimeManage.getInstance().add(1000,this.sayTimerHander);
      }
      
      private function onCellBitmapDataComplete(param1:CellWrapperEvent) : void
      {
         refresh(0);
      }
      
      private function onBodyChange(param1:Event) : void
      {
         m_isDrawNextFrame = true;
         m_bodyChangeReturnID = m_body.data.m_rid;
      }
      
      private function checkDraw() : Boolean
      {
         var _loc1_:ICell = null;
         if(m_isDrawNextFrame == true)
         {
            m_isDrawNextFrame = false;
            return true;
         }
         if(m_body.isDraw)
         {
            return true;
         }
         if(m_soulBody.isDraw)
         {
            return true;
         }
         if(m_effect.isDraw)
         {
            return true;
         }
         for each(_loc1_ in m_effectUPDic)
         {
            if(_loc1_.isDraw)
            {
               return true;
            }
         }
         for each(_loc1_ in m_effectDownDic)
         {
            if(_loc1_.isDraw)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onActIdChange(param1:Event) : void
      {
         var _loc2_:IroleData = param1.target as IroleData;
         if(lastPlayerActId != _loc2_.actID)
         {
            reset(_loc2_);
         }
         lastPlayerActId = _loc2_.actID;
      }
      
      private function onModelChange(param1:Event) : void
      {
         this.reset(m_data);
      }
      
      public function removeEffect(param1:int) : void
      {
         if(m_effectDownDic == null)
         {
            return;
         }
         var _loc2_:ICell = m_effectUPDic[param1];
         if(_loc2_)
         {
            _loc2_.destroy();
            _loc2_.removeEventListener("ActionChange",onEffectIDChange);
            delete m_effectUPDic[param1];
         }
         _loc2_ = m_effectDownDic[param1];
         if(_loc2_)
         {
            _loc2_.destroy();
            _loc2_.removeEventListener("ActionChange",onEffectIDChange);
            delete m_effectDownDic[param1];
         }
         m_isDrawNextFrame = true;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
         var _loc6_:ICell = new CellGraphicsWrapper(this.m_bitmapDataHolder,this.m_shape.graphics,12);
         _loc6_.id = param2;
         var _loc7_:ActionData = this.m_actionDataHolder.getActionData(param4,-1,param1).clone();
         if(param5 != -1)
         {
            _loc7_.m_y = this.m_body.data.m_nameH + _loc7_.m_height - param5;
         }
         if(m_monInfo)
         {
            if(param2 > 72010017 || param2 < 72010011)
            {
               _loc6_.filterType = m_monInfo.filterType;
            }
         }
         _loc6_.reset(_loc7_);
         if(_loc7_.m_rid != param1)
         {
            _loc6_.addEventListener("ActionChange",this.onEffectIDChange);
         }
         if(param3 == 1)
         {
            this.m_effectUPDic[param2] = _loc6_;
         }
         else
         {
            this.m_effectDownDic[param2] = _loc6_;
         }
      }
      
      private function onEffectIDChange(param1:Event) : void
      {
         var _loc2_:ICell = param1.target as ICell;
         this.removeEffect(_loc2_.id);
      }
      
      protected function renderBuffUp(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc4_:ICell = null;
         for each(_loc4_ in m_effectUPDic)
         {
            _loc4_.render(param1,m_shape.scaleX,param3);
         }
      }
      
      protected function renderBuffDown(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc4_:ICell = null;
         for each(_loc4_ in m_effectDownDic)
         {
            _loc4_.render(param1,m_shape.scaleX,param3);
         }
      }
      
      public function clearAllEffect() : void
      {
         var _loc1_:ICell = null;
         for each(_loc1_ in this.m_effectUPDic)
         {
            this.removeEffect(_loc1_.id);
         }
         for each(_loc1_ in this.m_effectDownDic)
         {
            this.removeEffect(_loc1_.id);
         }
      }
      
      private function resetSay() : void
      {
      }
      
      public function get monsterInfo() : MonsterInfo
      {
         if(m_monInfo == null)
         {
            m_monInfo = DataMonsterControl.getInstance().getMonInfo(m_data.classID);
         }
         return m_monInfo;
      }
      
      public function reset(param1:IroleData) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         if(m_data)
         {
            m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_MODEL,onModelChange);
         }
         m_data = param1;
         m_monInfo = DataMonsterControl.getInstance().getMonInfo(m_data.classID);
         if(m_monInfo)
         {
            m_data.xRange = m_monInfo.xRange;
            m_data.yRange = m_monInfo.yRange;
            this.m_body.filterType = m_monInfo.filterType;
            this.m_weapon.filterType = m_monInfo.filterType;
            this.m_weaponEff.filterType = m_monInfo.filterType;
         }
         else
         {
            m_data.xRange = 0;
            m_data.yRange = 0;
         }
         m_data.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange,false,100);
         m_data.addEventListener(DataRoleEvent.CHANGE_MODEL,onModelChange);
         if(m_data.buffSoulId > 0)
         {
            _loc2_ = int(m_data.buffSoulId);
         }
         else
         {
            _loc2_ = int(m_data.classID);
         }
         if(m_data.buffActId != 0)
         {
            _loc5_ = int(m_data.buffActId);
         }
         else
         {
            _loc5_ = int(m_data.actID);
         }
         m_classId = 0;
         var _loc3_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(_loc2_);
         if(_loc3_)
         {
            m_classId = _loc3_.classId;
         }
         m_actId = _loc5_;
         var _loc4_:ActionData = m_actionDataHolder.getMonsterActionData("ACT_monster",_loc2_,_loc5_);
         if(!_loc4_ && param1.actID == 13)
         {
            _loc4_ = m_actionDataHolder.getMonsterActionData("ACT_monster",param1.classID,12);
         }
         if(_loc4_)
         {
            m_data.waterProof = _loc4_.waterProof;
         }
         if(_loc4_ && _loc4_.m_delayEffect > 0)
         {
            ActDeclayContol.getInstance().addMonsterEff(m_data.id,m_data.actID,_loc4_.m_delayEffect);
         }
         _loc4_ = this.resetBodyAction(_loc4_);
         if(_loc4_)
         {
            m_nameHeight = _loc4_.m_nameH;
         }
         if(m_bodyChangeReturnID != -1)
         {
            m_data.actID = m_bodyChangeReturnID;
            m_bodyChangeReturnID = -1;
         }
         lastPlayerActId = param1.actID;
         m_isDrawNextFrame = true;
         refresh(0);
         m_renderManager.addItem(this);
         if(m_monInfo.bossType == 1 && m_hasPreLoad == false)
         {
            m_hasPreLoad = true;
            preloadAll();
         }
         if(this.m_monInfo)
         {
            if(this.m_monInfo.openPage > 0 && !m_isInitClick)
            {
               m_isInitClick = true;
               this.filters = ColorTool.FILTER_GREY_COLOR;
               this.mouseEnabled = true;
               this.mouseEnabled = true;
               this.buttonMode = true;
               this.addEventListener("click",this.onClick);
               this.addEventListener("mouseOver",this.onMouseOver);
               this.addEventListener("mouseOut",this.onMouseOut);
               Global.g_LocalEvents.addEventListener("UPDATA_S_ATTACK_KEYCODE_DOWN",onQuickKeyClick);
            }
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mouseOver = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mouseOver = false;
      }
      
      private function onQuickKeyClick(param1:LocalEvent) : void
      {
         if(this.m_keyButton && this.m_keyButton.parent)
         {
            this.onClick(null);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         _loc2_ = null;
         if(this.monsterInfo)
         {
            switch(int(this.monsterInfo.openPage) - 1)
            {
               case 0:
                  if(GameData.me.slotID == 0)
                  {
                     _loc2_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂殿。","提示",3,null);
                     PromptWindowControl.getInstance().prompt(_loc2_);
                     return;
                  }
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.HunterSoul]));
                  HunterDataModel.getInstance().selectedPalaceID = 0;
                  ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
                  if(GameData.me.maxSoulLevel > 30)
                  {
                     MissionModule.getInstance().openOrCloseTaskList(false);
                  }
                  break;
               case 1:
                  if(GameData.me.slotID == 0)
                  {
                     _loc2_ = new PromptMsgCanCallBack("需要有武魂出战方能进入猎魂殿。","提示",3,null);
                     PromptWindowControl.getInstance().prompt(_loc2_);
                     return;
                  }
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.CatchSoul]));
                  ModuleManager.getInstance().openOrClosePanel(StaticModule.name_SoulPalace);
                  break;
               case 2:
                  if(!MissionModule.getInstance().getFunctionOpen(1))
                  {
                     MissionModule.getInstance().showFunctionHint(1);
                     if(RoomControl.getInstance().passRoomList)
                     {
                        RoomControl.getInstance().passRoomList.hide();
                     }
                     return;
                  }
                  if(GameData.me.level < 5)
                  {
                     HintTextControl.getInstance().showMsgById(1610,enterAdventureMap);
                     return;
                  }
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Ferry]));
                  AdventureMapContorl.getInstance().openOrClosePanel();
                  break;
               case 3:
                  BeastWorldControl.getInstance().openPanel();
                  break;
               case 4:
                  SportGameThirdControl.getInstance().openPanel(5);
                  break;
               case 5:
                  if(RoomControl.getInstance().open1V1Room())
                  {
                     Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.PK]));
                  }
                  break;
               case 6:
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.PracticeTower]));
                  PracticeTowerControl.getInstance().openPanel();
                  break;
               case 7:
                  KingdomModule.getInstance().openPanel();
                  break;
               case 8:
                  WorldTreasureControl.getInstance().openPanel();
            }
         }
      }
      
      private function enterAdventureMap() : void
      {
         AdventureMapContorl.getInstance().openOrClosePanel();
      }
      
      private function checkDistance() : void
      {
         var _loc1_:Boolean = false;
         if(this.m_monInfo && this.m_monInfo.openPage > 0)
         {
            _loc1_ = AIManager.checkDistance(GameData.me.x,GameData.me.y,this.x,this.y,100);
            if((_loc1_ || m_mouseOver) && !NewGuideControl.getInstance().autoWalk)
            {
               this.filters = null;
               if(_loc1_)
               {
                  addKeyButton();
               }
            }
            else
            {
               this.filters = ColorTool.FILTER_GREY_COLOR;
               removeKeyButton();
            }
         }
      }
      
      public function addKeyButton() : void
      {
         if(!m_keyButton)
         {
            m_keyButton = new StoryShowKeyButton(4);
         }
         if(m_keyButton && !m_keyButton.parent)
         {
            this.addChild(m_keyButton);
            renderKeyButton();
         }
      }
      
      private function renderKeyButton() : void
      {
         if(m_keyButton && m_keyButton.parent)
         {
            this.m_keyButton.y = this.m_shape.y + this.m_body.data.m_nameH - 10 - this.m_keyButton.height - 48;
            this.m_keyButton.x = -7;
         }
      }
      
      public function removeKeyButton() : void
      {
         if(m_keyButton && m_keyButton.parent)
         {
            this.m_keyButton.parent.removeChild(m_keyButton);
         }
      }
      
      public function getMonsterWidthAndHeight() : Array
      {
         return [this.m_shape.width,this.m_shape.height];
      }
      
      private function resetBodyAction(param1:ActionData) : ActionData
      {
         var _loc2_:ActionData = null;
         if(!param1)
         {
            m_body.reset(null);
            m_soulBody.reset(null);
            m_weapon.reset(null);
            m_weaponEff.reset(null);
            return null;
         }
         if(m_data.addHurtTime > 0)
         {
            _loc2_ = param1.clone();
            _loc2_.addHurtTime(m_data.addHurtTime);
         }
         else
         {
            _loc2_ = param1;
         }
         m_body.reset(_loc2_);
         m_soulBody.reset(_loc2_);
         resetWeapon();
         resetWeaponEff();
         return _loc2_;
      }
      
      protected function resetWeapon() : void
      {
         var _loc1_:ActionData = m_actionDataHolder.getPlayerActionData("ACT_weapon",m_classId,0,m_actId);
         m_weapon.reset(_loc1_);
      }
      
      protected function resetWeaponEff() : void
      {
         var _loc1_:ActionData = m_actionDataHolder.getPlayerActionData("ACT_weaponEff",m_classId,0,m_actId);
         m_weaponEff.reset(_loc1_);
      }
      
      private function preloadAll() : void
      {
         var _loc1_:Array = m_actionDataHolder.getAllMonsterActionData("ACT_monster",m_data.classID,m_data.actID);
         for each(var _loc2_:ActionData in _loc1_)
         {
            LoadingConf.g_resManager.getResForBitmap(_loc2_.m_cName,5,null,_loc2_,_loc2_.m_filterColor);
         }
      }
      
      public function resetShadow(param1:int) : void
      {
         var _loc2_:ActionData = null;
         m_shadowType = param1;
         if(m_shadowType != 0)
         {
            _loc2_ = m_actionDataHolder.getActionData("ACT_movie",-1,m_shadowType);
            m_shadow.reset(_loc2_);
         }
         m_isDrawNextFrame = true;
      }
      
      public function set stopRender(param1:Boolean) : void
      {
         m_stopRender = param1;
      }
      
      private function resetWhenRidePetChange() : void
      {
         var _loc2_:int = RidePetControl.getInstance().getWaterProof(m_data);
         var _loc3_:RidePet = RidePetControl.getInstance().getExistedRidePet(m_data.id);
         if(_loc3_)
         {
            m_body.offsetY = _loc3_.floatH;
            if(m_currentPetSoulId != -1 && m_currentPetSoulId != _loc2_)
            {
               m_currentPetSoulId = _loc2_;
               _loc3_.data.soulID = m_currentPetSoulId;
            }
            else
            {
               m_currentPetSoulId = _loc2_;
            }
         }
         var _loc1_:int = 26;
         switch(_loc2_ - 1003)
         {
            case 0:
         }
         this.m_shape.y = this.h - _loc1_;
      }
      
      public function set h(param1:Number) : void
      {
         if(m_h != param1)
         {
            m_isDrawNextFrame = true;
         }
         m_h = param1;
         if(m_data.isRideWater)
         {
            resetWhenRidePetChange();
         }
         else
         {
            this.m_shape.y = param1;
         }
      }
      
      public function get h() : Number
      {
         return m_h;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_stopRender)
         {
            return;
         }
         if(m_data == null)
         {
            return;
         }
         if(m_data.pauseTime > 0 || m_data.buffContainer && m_data.buffContainer.pauseSkill())
         {
            updateXYH();
            m_shape.graphics.clear();
            renderShadow(0,1,true);
            renderBuffDown(param1,1,true);
            m_body.render(0);
            m_weapon.render(0);
            m_weaponEff.render(0);
            m_effect.render(0);
            renderFontShadow(0,1,true);
            renderDirection();
            renderBuffUp(param1,1,true);
            renderName();
            renderHPBar();
            escapeTime();
            return;
         }
         updateXYH();
         m_isDraw = checkDraw();
         if(m_isDraw)
         {
            m_shape.graphics.clear();
            renderShadow(param1,1,m_isDraw);
         }
         renderBuffDown(param1,1,m_isDraw);
         if(staticCFG.regionType == 1)
         {
            m_body.drawUp(1,m_isDraw);
            m_body.drawDown(1,m_isDraw,1);
            m_body.render(param1,1,false);
            m_weapon.drawUp(1,m_isDraw);
            m_weapon.drawDown(1,m_isDraw,1);
            m_weapon.render(param1,1,false);
            m_weaponEff.drawUp(1,m_isDraw);
            m_weaponEff.drawDown(1,m_isDraw,1);
            m_weaponEff.render(param1,1,false);
         }
         else
         {
            m_body.render(param1,1,m_isDraw);
            m_weapon.render(param1,1,m_isDraw);
            m_weaponEff.render(param1,1,m_isDraw);
         }
         m_soulBody.render(param1,1,m_isDraw);
         m_effect.render(param1,1,m_isDraw);
         renderBuffUp(param1,1,m_isDraw);
         renderDirection();
         if(m_isDraw)
         {
            renderFontShadow(param1,1,m_isDraw);
         }
         if(m_isDraw)
         {
            renderName();
         }
         renderHPBar();
         escapeTime();
         if(staticCFG.isShowHurtArea == 2)
         {
            if(m_debugShape == null)
            {
               m_debugShape = new Shape();
               addChild(m_debugShape);
            }
            m_debugShape.graphics.clear();
            m_debugShape.graphics.lineStyle(1,16777215,0.5);
            m_debugShape.graphics.beginFill(0);
            if(m_data.xRange > 0 && m_data.yRange > 0)
            {
               m_debugShape.graphics.drawRect(-m_data.xRange / 2,-m_data.yRange / 2,m_data.xRange,m_data.yRange);
            }
            else
            {
               m_debugShape.graphics.drawCircle(0,0,5);
            }
            m_debugShape.graphics.endFill();
         }
         else if(staticCFG.isShowHurtArea == 1)
         {
            if(m_debugShape)
            {
               m_debugShape.graphics.clear();
            }
         }
         if(m_bodyChangeReturnID != -1)
         {
            m_data.actID = m_bodyChangeReturnID;
            m_bodyChangeReturnID = -1;
         }
         checkDistance();
         renderKeyButton();
         if(this.monsterInfo && this.monsterInfo.clientAI)
         {
            if(this.m_data.actID == 3 || this.m_data.actID == 2 || this.m_data.actID == 1)
            {
               if((this.m_data as MonsterData).monsetAIData.checkDoTrace(DateManage.getInstance().getTime().time))
               {
                  movePoint(GameData.me.x,GameData.me.y,GameData.me.id);
               }
            }
         }
      }
      
      public function movePoint(param1:Number, param2:Number, param3:int = 0) : void
      {
         if(int(this.m_data.x) == int(param1) && int(this.m_data.y) == int(param2))
         {
            return;
         }
         var _loc7_:int = this.m_data.x - param1 > 0 ? -1 : 1;
         var _loc5_:int = this.m_data.y - param2 > 0 ? -1 : 1;
         var _loc6_:int = 0;
         if(_loc7_ == 1)
         {
            if(_loc5_ == 1)
            {
               _loc6_ = 13;
            }
            else
            {
               _loc6_ = 12;
            }
         }
         else if(_loc5_ == 1)
         {
            _loc6_ = 15;
         }
         else
         {
            _loc6_ = 14;
         }
         var _loc4_:Array = [];
         _loc4_.push(this.m_data.id);
         _loc4_.push(param1);
         _loc4_.push(param2);
         _loc4_.push(180);
         _loc4_.push(140);
         _loc4_.push(_loc6_);
         _loc4_.push(_loc7_);
         _loc4_.push(2);
         _loc4_.push(1);
         _loc4_.push(param3);
         RoleMonsterControl.getInstance().enemyMove(_loc4_);
      }
      
      public function sayBeHit() : void
      {
         if(m_monInfo != null)
         {
            this.say(m_monInfo.atkTalk);
         }
      }
      
      public function sayAppear() : void
      {
         if(m_monInfo)
         {
            this.say(m_monInfo.appearTalk);
         }
      }
      
      public function say(param1:String) : void
      {
         if(this.m_sayTip.visible)
         {
            this.m_sayWords.push(param1);
         }
         else
         {
            this.realShowSaid(param1);
         }
      }
      
      private function sayShowTimeout() : void
      {
         this.m_sayTip.visible = false;
         TimeManage.getInstance().remove(sayShowTimeout);
      }
      
      private function sayTimerHander() : void
      {
         if(this.m_monInfo == null)
         {
            return;
         }
         if(this.m_sayTip.visible)
         {
            return;
         }
         if(this.m_sayWords.length == 0)
         {
            if((_m__aiState == 1 || _m__aiState == 1) && Math.random() > 0.95)
            {
               realShowSaid(this.m_monInfo.idleTalk);
            }
            return;
         }
         var _loc1_:String = this.m_sayWords.shift() as String;
         realShowSaid(_loc1_);
      }
      
      private function realShowSaid(param1:String) : void
      {
         if(param1 == "")
         {
            return;
         }
         this.m_sayTip.tipContent = TaskDataUtil.convertTextColor(param1);
         this.m_sayTip.visible = true;
         this.m_sayTip.x = this.m_sayTip.width * 0.5;
         TimeManage.getInstance().add(5000,sayShowTimeout);
      }
      
      protected function updateXYH() : void
      {
         if(h != int(m_data.h))
         {
            m_isDrawNextFrame = true;
         }
         h = int(m_data.h);
         x = int(m_data.x);
         y = int(m_data.y);
      }
      
      protected function renderShadow(param1:int, param2:Number, param3:Boolean) : void
      {
         var _loc5_:BitmapData = null;
         var _loc6_:String = null;
         var _loc4_:Array = null;
         if(m_stopRenderShadowAndName)
         {
            return;
         }
         if(m_data.isRideWater)
         {
            return;
         }
         if(staticCFG.bShadowShow)
         {
            if(m_shadowType != 0)
            {
               m_shadow.height = m_h;
               m_shadow.render(param1,1,param3);
            }
            else
            {
               m_drawMatrix.identity();
               if(m_backShadowType > 0)
               {
                  _loc6_ = FootRenderController.instance.getFootIconNameById(m_backShadowType);
                  _loc5_ = m_bitmapDataHolder.getResForBitmap(_loc6_);
               }
               if(_loc5_ == null)
               {
                  _loc5_ = m_bitmapDataHolder.getResForBitmap("SJ_Common_shadow");
               }
               _loc4_ = FootRenderController.instance.getFootIconPositionById(m_backShadowType);
               if(_loc4_ != null && _loc4_.length == 2)
               {
                  m_drawMatrix.tx = _loc4_[0];
                  m_drawMatrix.ty = _loc4_[1];
               }
               else
               {
                  m_drawMatrix.tx = -(int(_loc5_.width * 0.5));
                  m_drawMatrix.ty = -(int(_loc5_.height * 0.5)) - m_h;
               }
               if(m_h < 0)
               {
                  param2 = 1 + m_h / (2 * 560);
                  if(param2 < 0)
                  {
                     param2 = 0;
                  }
                  m_drawMatrix.scale(param2,param2);
                  m_drawMatrix.ty *= 1 / param2;
               }
               m_shape.graphics.beginBitmapFill(_loc5_,m_drawMatrix,false);
               m_shape.graphics.drawRect(m_drawMatrix.tx,m_drawMatrix.ty,_loc5_.width,_loc5_.height);
               m_shape.graphics.endFill();
            }
         }
      }
      
      private function get realDir() : int
      {
         if(!this.monsterInfo || this.monsterInfo.staticDir == 0)
         {
            return this.m_data.panelDir;
         }
         return this.monsterInfo.staticDir;
      }
      
      protected function renderName() : void
      {
         var _loc6_:TextField = null;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc1_:int = 0;
         var _loc2_:TextFormat = null;
         var _loc3_:String = null;
         if(staticCFG.monsterXYShow)
         {
            renderDebugName();
            return;
         }
         if(staticCFG.bPlayerNickShow)
         {
            if(m_nameBitmapData == null)
            {
               _loc6_ = TextFieldUtil.getCenterTextField();
               _loc6_.filters = TextFieldUtil.FontBorder;
               _loc6_.autoSize = "left";
               _loc5_ = "";
               if(m_monInfo != null)
               {
                  _loc5_ = m_monInfo.title;
               }
               _loc4_ = "FF0000";
               if(m_monInfo && m_monInfo.bossType == 1)
               {
                  _loc4_ = "FF0000";
                  _loc2_ = _loc6_.defaultTextFormat;
                  _loc2_.bold = true;
                  _loc6_.defaultTextFormat = _loc2_;
                  _loc1_ = 16;
               }
               else
               {
                  if(this.m_data.social == GameData.me.social)
                  {
                     _loc4_ = "00FF00";
                  }
                  else
                  {
                     _loc4_ = "FFFFFF";
                  }
                  _loc1_ = 13;
               }
               if(m_monInfo && m_monInfo.openPage > 0)
               {
                  _loc4_ = "FFFF00";
               }
               _loc3_ = "";
               if(_loc5_ != "")
               {
                  _loc3_ = _loc3_ + TextFieldUtil.getHtmlFont(_loc5_,_loc4_,_loc1_) + "\n";
               }
               if(!this.monsterInfo || this.monsterInfo.openPage == 0)
               {
                  _loc3_ += TextFieldUtil.getHtmlFont(m_data.name,_loc4_,_loc1_);
               }
               _loc6_.htmlText = _loc3_;
               m_nameBitmapData = new BitmapData(_loc6_.textWidth + 4,_loc6_.textHeight + 2,true,0);
               m_nameBitmapData.draw(_loc6_);
            }
            m_drawMatrix.identity();
            m_drawMatrix.ty = m_nameHeight - 50;
            m_drawMatrix.tx = m_nameBitmapData.width * -0.5;
            m_sayTip.y = m_nameHeight - 60;
            m_sayTip.x = m_nameBitmapData.width * -0.5;
            if(this.realDir == -1)
            {
               m_drawMatrix.scale(-1,1);
               m_shape.graphics.beginBitmapFill(m_nameBitmapData,m_drawMatrix,false);
               m_shape.graphics.drawRect(-m_drawMatrix.tx,m_drawMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
            }
            else
            {
               m_shape.graphics.beginBitmapFill(m_nameBitmapData,m_drawMatrix,false);
               m_shape.graphics.drawRect(m_drawMatrix.tx,m_drawMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
            }
            m_shape.graphics.endFill();
         }
      }
      
      protected function renderHPBar() : void
      {
         if(!this.m_showHPBar || !this.m_data || this.m_data.HP <= 0)
         {
            if(m_roleHpBar && m_roleHpBar.parent)
            {
               m_roleHpBar.parent.removeChild(m_roleHpBar);
            }
            return;
         }
         var _loc1_:int = this.m_data.HP * 100 / this.m_data.maxHP;
         if(!m_roleHpBar)
         {
            m_roleHpBar = new RoleHPBar();
            m_roleHpBar.x = m_roleHpBar.width * -0.5;
         }
         m_roleHpBar.y = m_nameHeight - m_roleHpBar.height - 30 - m_nameBitmapData.height + m_h;
         this.addChild(m_roleHpBar);
         m_roleHpBar.percent = _loc1_;
         if(this.realDir == -1)
         {
            m_roleHpBar.scaleY = -1;
         }
         else
         {
            m_roleHpBar.scaleX = 1;
         }
      }
      
      private function renderDebugName() : void
      {
         if(staticCFG.bPlayerNickShow)
         {
            if(m_nameBitmapData == null || debugText == null)
            {
               debugText = new TextField();
               debugText.autoSize = "left";
            }
            else
            {
               m_nameBitmapData.dispose();
            }
            debugText.htmlText = "<font color=\'#" + staticCFG.monsterNameColor.toString(16) + "\' size=\'12\'>" + m_data.name + "(" + x + ":" + y + ")</font>";
            m_nameBitmapData = new BitmapData(debugText.textWidth + 4,debugText.textHeight + 2,true,0);
            m_nameBitmapData.draw(debugText);
            m_nameHeight = -m_shape.height;
            m_drawMatrix.identity();
            m_drawMatrix.ty = m_nameHeight - 22;
            m_drawMatrix.tx = m_nameBitmapData.width * -0.5;
            if(this.realDir == -1)
            {
               m_drawMatrix.scale(-1,1);
               m_shape.graphics.beginBitmapFill(m_nameBitmapData,m_drawMatrix,false);
               m_shape.graphics.drawRect(-m_drawMatrix.tx,m_drawMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
            }
            else
            {
               m_shape.graphics.beginBitmapFill(m_nameBitmapData,m_drawMatrix,false);
               m_shape.graphics.drawRect(m_drawMatrix.tx,m_drawMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
            }
            m_shape.graphics.endFill();
         }
      }
      
      protected function renderDirection() : void
      {
         if(this.realDir != m_shape.scaleX)
         {
            m_shape.scaleX = this.realDir;
            m_isDrawNextFrame = true;
         }
      }
      
      public function clear() : void
      {
         if(this.m_body == null)
         {
            return;
         }
         this.m_body.removeEventListener("ActionChange",this.onBodyChange);
         this.m_body.removeEventListener("bitmapDataLoadComplete",this.onCellBitmapDataComplete);
         this.m_soulBody.removeEventListener("ActionChange",this.onBodyChange);
         this.m_soulBody.removeEventListener("bitmapDataLoadComplete",this.onCellBitmapDataComplete);
         if(this.m_data)
         {
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,this.onActIdChange);
         }
         this.m_shape.graphics.clear();
         this.m_renderManager.removeItem(this);
         this.clearAllEffect();
         if(this.m_nameBitmapData)
         {
            this.m_nameBitmapData.dispose();
            this.m_nameBitmapData = null;
         }
         this.m_data = null;
         TimeManage.getInstance().remove(this.sayTimerHander);
         TimeManage.getInstance().remove(this.sayShowTimeout);
         UIEffectManage.removeHighLightFromRole(this);
      }
      
      public function destroy() : void
      {
         if(this.m_body == null)
         {
            return;
         }
         this.m_renderManager.removeItem(this);
         this.m_body.destroy();
         this.m_weapon.destroy();
         this.m_weaponEff.destroy();
         this.m_soulBody.destroy();
         this.m_effect.destroy();
         this.m_shadow.destroy();
         this.m_body.removeEventListener("ActionChange",this.onBodyChange);
         this.m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,this.onActIdChange);
         this.m_data.removeEventListener(DataRoleEvent.CHANGE_HP,onChangeHP);
         this.m_body.removeEventListener("bitmapDataLoadComplete",this.onCellBitmapDataComplete);
         this.m_shape.graphics.clear();
         this.m_soulBody.removeEventListener("ActionChange",this.onBodyChange);
         this.m_soulBody.removeEventListener("bitmapDataLoadComplete",this.onCellBitmapDataComplete);
         if(this.m_shape.parent == this)
         {
            removeChild(this.m_shape);
         }
         this.m_renderManager.removeItem(this);
         this.clearAllEffect();
         this.m_effectDownDic = null;
         this.m_effectUPDic = null;
         if(this.m_nameBitmapData)
         {
            this.m_nameBitmapData.dispose();
         }
         (this.m_data as MonsterData).monsetAIData = null;
         this.m_actionDataHolder = null;
         this.m_bitmapDataHolder = null;
         this.m_renderManager = null;
         this.m_nameBitmapData = null;
         this.m_drawMatrix = null;
         this.m_body = null;
         this.m_weapon = null;
         this.m_weaponEff = null;
         this.m_effect = null;
         this.m_shadow = null;
         this.m_data = null;
         this.m_soulBody = null;
         this.filters = null;
         this.m_keyButton = null;
         this.m_isInitClick = false;
         this.removeEventListener("click",onClick);
         this.removeEventListener("mouseOut",onMouseOut);
         this.removeEventListener("mouseOver",onMouseOver);
         Global.g_LocalEvents.removeEventListener("UPDATA_S_ATTACK_KEYCODE_DOWN",onQuickKeyClick);
         m_mouseOver = false;
         UIEffectManage.removeHighLightFromRole(this);
         TimeManage.getInstance().remove(this.sayTimerHander);
         TimeManage.getInstance().remove(this.sayShowTimeout);
         m_showHPBar = false;
      }
      
      public function get data() : IroleData
      {
         return this.m_data;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function escapeTime() : void
      {
         var _loc5_:Number = Number(DateManage.getInstance().getTime().getTime());
         var _loc2_:Number = _loc5_ - this.m_data.startTime;
         var _loc4_:Number = m_monInfo.lastTime * 1000 - _loc2_;
         if((m_monInfo.isEscape != 1 || _loc4_ <= 0) && m_monInfo.id != 510193)
         {
            if(m_textField != null)
            {
               this.removeChild(m_textField);
               m_textField = null;
            }
            return;
         }
         if(m_textField == null)
         {
            m_textField = TextFieldUtil.getCenterTextField();
            m_textField.filters = TextFieldUtil.FontBorder;
            m_textField.autoSize = "left";
            this.addChild(m_textField);
         }
         var _loc3_:int = _loc4_ / 1000;
         var _loc1_:String = DateManage.getInstance().getChangeTimeFormat(_loc3_);
         m_textField.text = _loc1_;
         m_textField.y = m_nameHeight - m_textField.height - 15 - 50;
         if(this.realDir == -1)
         {
            m_textField.x = m_textField.width * 0.5;
         }
         else
         {
            m_textField.x = m_textField.width * -0.5;
         }
      }
      
      protected function renderFontShadow(param1:int, param2:Number, param3:Boolean) : void
      {
         var _loc5_:BitmapData = null;
         var _loc6_:String = null;
         var _loc4_:Array = null;
         if(staticCFG.bShadowShow)
         {
            if(m_shadowType != 0)
            {
               m_shadow.height = m_h;
               m_shadow.render(param1,1,param3);
            }
            else
            {
               m_drawMatrix.identity();
               if(m_frontShadowType > 0)
               {
                  _loc6_ = FootRenderController.instance.getFootIconNameById(m_frontShadowType);
                  _loc5_ = m_bitmapDataHolder.getResForBitmap(_loc6_);
               }
               if(_loc5_ == null)
               {
                  return;
               }
               _loc4_ = FootRenderController.instance.getFootIconPositionById(m_backShadowType);
               if(_loc4_ != null && _loc4_.length == 2)
               {
                  m_drawMatrix.tx = _loc4_[0];
                  m_drawMatrix.ty = _loc4_[1];
               }
               else
               {
                  m_drawMatrix.tx = -(int(_loc5_.width * 0.5));
                  m_drawMatrix.ty = -(int(_loc5_.height * 0.5)) - m_h;
               }
               if(m_h < 0)
               {
                  param2 = 1 + m_h / (2 * 560);
                  if(param2 < 0)
                  {
                     param2 = 0;
                  }
                  m_drawMatrix.scale(param2,param2);
                  m_drawMatrix.ty *= 1 / param2;
               }
               m_shape.graphics.beginBitmapFill(_loc5_,m_drawMatrix,false);
               m_shape.graphics.drawRect(m_drawMatrix.tx,m_drawMatrix.ty,_loc5_.width,_loc5_.height);
               m_shape.graphics.endFill();
            }
         }
      }
      
      public function get backShadowType() : uint
      {
         return m_backShadowType;
      }
      
      public function set backShadowType(param1:uint) : void
      {
         m_backShadowType = param1;
      }
      
      public function get frontShadowType() : uint
      {
         return m_frontShadowType;
      }
      
      public function set frontShadowType(param1:uint) : void
      {
         m_frontShadowType = param1;
      }
      
      public function stopRenderShadowAndName(param1:Boolean) : void
      {
         this.m_stopRenderShadowAndName = param1;
      }
   }
}

