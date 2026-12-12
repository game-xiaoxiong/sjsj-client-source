package render.role
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.IRenderControl;
   import control.KeyControl;
   import control.MessageControl;
   import control.ObjectManager;
   import control.RenderControl;
   import control.TopPetControl;
   import control.TweenControl;
   import control.data.DataSoulAvatarControl;
   import control.effect.ActDeclayContol;
   import control.effect.HitEffectControl;
   import control.events.DataRoleEvent;
   import control.load.IBitmapDataHolder;
   import control.map.MapControl;
   import control.map.MapGridControl;
   import control.pass.PassControl;
   import control.player.ActionControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.player.me.SkillReleaseUtil;
   import control.ridePet.RidePetControl;
   import data.ActionData;
   import data.DataChatMsg;
   import data.GameData;
   import data.IActionDataHolder;
   import data.PlayerData;
   import data.SoulAvatarData;
   import data.equip.SuitDataControl;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import event.CellWrapperEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedSuperclassName;
   import func.girlBuff.GirlBuffControl;
   import func.passTitle.data.PassTitleData;
   import func.pumpkinCity.data.GhostLevelConfigData;
   import net.protocol.fight.Send;
   import net.protocol.map.Send;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.cell.CellGraphicsWrapperGroup;
   import render.cell.CellGraphicsWrapperPlayer;
   import render.cell.ICell;
   import render.effect.Effect;
   import ui.footrender.FootRenderController;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.CatchGodData;
   import ui.godcatch.GodCatchControl;
   import ui.map.BossPointArrow;
   import ui.sceneMovie.SoulGodShowMovie;
   import utils.BattleUtils;
   import utils.DateManage;
   import utils.TextFieldUtil;
   
   public class Player extends Sprite implements IRenderItem
   {
      
      public static var RIDE_HEIGHT:int = 80;
      
      public static var Effects:Array = [0,100570101,100570102,100570103,100570104];
      
      private static const F5:Array = [new GlowFilter(255,1,5,5,2,3)];
      
      protected const NICK_PATCH:int = -170;
      
      protected var m_h:Number = 0;
      
      protected var m_body_delay:Array;
      
      protected var m_body:ICell;
      
      protected var m_soulBody:ICell;
      
      protected var m_weapon:ICell;
      
      protected var m_weaponEff:ICell;
      
      protected var m_nameFrame:ICell;
      
      protected var m_talkFrame:PlayerTalk;
      
      protected var m_effect:ICell;
      
      protected var m_shadow:ICell;
      
      protected var m_data:PlayerData;
      
      protected var m_shape:Shape;
      
      protected var m_nameText:TextField;
      
      protected var m_vipName:TextField;
      
      protected var m_bitmapDataHolder:IBitmapDataHolder;
      
      protected var m_actionDataHolder:IActionDataHolder;
      
      protected var m_renderManager:IRenderControl;
      
      protected var m_stopRender:Boolean;
      
      protected var m_shadowMatrix:Matrix;
      
      protected var m_bodyChangeReturnID:int = -1;
      
      protected var m_shadowBt:Bitmap;
      
      protected var m_nameBitmapData:BitmapData;
      
      protected var m_nameHeight:int;
      
      protected var m_effectUPDic:Dictionary;
      
      protected var m_effectDownDic:Dictionary;
      
      protected var m_stopRenderShadowAndName:Boolean;
      
      protected var m_shadowType:int;
      
      protected var m_cellGroup:CellGraphicsWrapperGroup;
      
      protected var m_lastPlayerActId:int;
      
      private var m_lastPlayerActionData:ActionData;
      
      private var m_currentPlayerActionData:ActionData;
      
      protected var m_bodyLastFrameCurTime:int = 0;
      
      protected var m_falgPoint:Point;
      
      protected var m_mouseFilter:Array;
      
      protected var nameState:int = 0;
      
      protected var m_guide:Sprite;
      
      protected var m_isShowPlayerAll:Boolean;
      
      protected var m_isShowPlayer:Boolean;
      
      protected var m_isDraw:Boolean;
      
      protected var m_isDrawNextFrame:Boolean;
      
      public var select:Boolean = true;
      
      protected var m_fliters:Array;
      
      protected var m_txtGhostTitle:TextField;
      
      protected var m_ghostTitle:String;
      
      protected var m_backShadowType:uint = 0;
      
      protected var m_frontShadowType:uint = 0;
      
      protected var m_showHPBar:Boolean;
      
      protected var m_roleHpBar:RoleHPBar;
      
      private var m_mcTitlePosY:int;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcExtra:MovieClip;
      
      private var m_mcPassTitle:MovieClip;
      
      private var m_mcEmojiBg:MovieClip;
      
      private var m_mcEmoji:MovieClip;
      
      private var m_mcHeadMask:MovieClip;
      
      public var shadowScale:Number = 1;
      
      private var sendNewYearActTime:Number = 0;
      
      protected var m_weaponSuitId:int;
      
      private var m_soulHaloCell:ICell;
      
      private var m_haloId:int;
      
      private var m_haloResId:int;
      
      private var m_soulRideCell:ICell;
      
      protected var m_rideResId:int;
      
      private var m_progress:MovieClip;
      
      private var m_mcInteractive:PlayerInteractive;
      
      private var m_showInteractive:Boolean;
      
      private var m_delayFrame:int;
      
      private var m_isOutNull:Boolean = true;
      
      private var m_actionYoffset:int;
      
      private var m_ghostEffect:int;
      
      private const WEAPON_GHOST:String = "WeaponGhost";
      
      private var m_frameTime:int = 0;
      
      private var m_waitAction:int = 0;
      
      private var newYearStr:Array = ["恭喜发财，红包拿来","恭贺新春，步步高升","祝您心想事成、万事如意","祝您身体健康，岁岁平安"];
      
      private var m_showFrame:int;
      
      private var m_currentRidePetSoulId:int = -1;
      
      private var m_currentTopPetSoulId:int = -1;
      
      private var m_defaultFilter:Array;
      
      private var godMovie:SoulGodShowMovie;
      
      public function Player(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super();
         this.m_bitmapDataHolder = param1;
         this.m_actionDataHolder = param2;
         this.m_renderManager = param3;
         this.init();
      }
      
      public function set showHPBar(param1:Boolean) : void
      {
         this.m_showHPBar = param1;
      }
      
      public function get actionYoffset() : int
      {
         return m_actionYoffset;
      }
      
      protected function init() : void
      {
         mouseChildren = true;
         mouseEnabled = true;
         buttonMode = false;
         tabEnabled = false;
         m_shape = new Shape();
         addChild(m_shape);
         m_mouseFilter = [new GlowFilter(16770048,1,2,2,2,3)];
         m_cellGroup = new CellGraphicsWrapperGroup(m_bitmapDataHolder);
         m_soulBody = new CellGraphicsWrapperPlayer(m_bitmapDataHolder,m_shape.graphics,3);
         (m_soulBody as CellGraphicsWrapper).soulBodyOffset = 0;
         (m_soulBody as CellGraphicsWrapper).isBreakSoul = true;
         m_body = new CellGraphicsWrapperPlayer(m_bitmapDataHolder,m_shape.graphics,3);
         m_weapon = new CellGraphicsWrapperPlayer(m_bitmapDataHolder,m_shape.graphics,11);
         m_weaponEff = new CellGraphicsWrapperPlayer(m_bitmapDataHolder,m_shape.graphics,11);
         m_nameFrame = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics,11);
         m_cellGroup.addCell(m_body);
         m_cellGroup.addCell(m_soulBody);
         m_cellGroup.addCell(m_weapon);
         m_cellGroup.addCell(m_weaponEff);
         m_soulBody.addEventListener("bitmapDataLoadComplete",onLoadComplete);
         m_soulBody.addEventListener("complete",onActionComplete);
         m_body.addEventListener("complete",onActionComplete);
         m_body.addEventListener("bitmapDataLoadComplete",onLoadComplete);
         m_nameText = TextFieldUtil.getCenterTextField();
         m_nameText.filters = TextFieldUtil.FontBorder;
         m_nameText.autoSize = "none";
         m_nameText.width = 128;
         m_effect = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics,8);
         m_shadow = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics);
         m_shadowMatrix = new Matrix();
         m_effectUPDic = new Dictionary(true);
         m_effectDownDic = new Dictionary(true);
         m_body.addEventListener("ActionChange",onBodyChange);
         m_soulBody.addEventListener("ActionChange",onBodyChange);
         this.addEventListener("mouseOver",this.onMouseOver);
         this.addEventListener("mouseOut",this.onMouseOut);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(this.m_data && this.m_data.id != GameData.me.id)
         {
            if(staticCFG.isCommonArea() || Boolean(staticCFG.isHideScene()))
            {
               this.m_showInteractive = true;
               m_delayFrame = 0;
               addInteractive();
            }
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_showInteractive = false;
         m_delayFrame = 20;
      }
      
      protected function onLoadComplete(param1:CellWrapperEvent) : void
      {
         this.refresh(0);
      }
      
      private function onActionComplete(param1:Event) : void
      {
         switch(param1.currentTarget.data.m_id)
         {
            case 32:
               m_data.isRunStart = false;
               m_data.actID = 3;
               break;
            case 33:
               m_data.actID = 1;
               break;
            case 34:
               m_data.isRunTrun = false;
               m_data.actID = 3;
               break;
            case 38:
               m_data.actID = 1;
               break;
            case 37:
               m_data.isTurn = false;
               if(KeyControl.state[KeyControl.gMoveLeftCode] || KeyControl.state[KeyControl.gMoveRightCode])
               {
                  m_data.actID = 3;
               }
               else
               {
                  m_data.actID = 38;
               }
               m_data.finishTurn = true;
         }
         ActionControl.getInstance().resumeJumpUpOrDnow(m_data.id);
      }
      
      public function addTalk(param1:DataChatMsg) : void
      {
         if(!this.m_talkFrame)
         {
            this.m_talkFrame = ObjectManager.getInstance().getTalkFrame();
            this.addChild(this.m_talkFrame);
         }
         this.m_talkFrame.updataMsgItem(param1);
         this.m_talkFrame.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y;
      }
      
      protected function renderTalk(param1:int) : void
      {
         if(!this.m_talkFrame)
         {
            return;
         }
         if(this.m_talkFrame.isCompleted())
         {
            this.removeChild(this.m_talkFrame);
            this.m_talkFrame.destroy();
            this.m_talkFrame = null;
            return;
         }
         this.m_talkFrame.refresh(param1);
         this.m_talkFrame.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y + 52;
         this.m_talkFrame.x = 5;
      }
      
      public function addProgress(param1:MovieClip) : void
      {
         if(m_progress)
         {
            return;
         }
         m_progress = param1;
         this.addChild(m_progress);
         renderProgress();
      }
      
      public function addInteractive() : void
      {
         if(m_mcInteractive && m_mcInteractive.visible)
         {
            return;
         }
         if(!m_mcInteractive)
         {
            m_mcInteractive = new PlayerInteractive();
            m_mcInteractive.x = -20;
            this.addChild(m_mcInteractive);
         }
         m_mcInteractive.visible = true;
         m_mcInteractive.update(this.m_data);
         renderInteractive();
      }
      
      private function renderTitle() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         if(m_mcTitle)
         {
            if(m_nameBitmapData && this.m_shape)
            {
               _loc2_ = PassTitleData.getTitlePositionBotX(m_data.curPassTitle);
               _loc1_ = PassTitleData.getTitlePositionBotY(m_data.curPassTitle);
               this.m_mcTitle.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - 50 - m_mcTitlePosY + _loc1_;
               if(m_data.wheelSportTitle != 0 && !m_mcPassTitle)
               {
                  this.m_mcTitle.y -= 10;
               }
            }
         }
      }
      
      private function renderPassTitleMC() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         if(m_mcPassTitle)
         {
            if(m_nameBitmapData && this.m_shape)
            {
               if(m_data.curPassTitle == 0)
               {
                  this.m_mcPassTitle.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - 62;
               }
               else if(this.m_mcTitle)
               {
                  if(m_data.curPassTitle >= 32 && m_data.curPassTitle <= 41 || m_data.curPassTitle >= 67 && m_data.curPassTitle <= 70)
                  {
                     this.m_mcPassTitle.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - this.m_mcTitle.height - 20;
                  }
                  else if(m_data.curPassTitle == 135 || m_data.curPassTitle == 136 || m_data.curPassTitle == 138)
                  {
                     this.m_mcPassTitle.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - this.m_mcTitle.height;
                  }
                  else
                  {
                     this.m_mcPassTitle.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - this.m_mcTitle.height - 10;
                  }
               }
               else
               {
                  this.m_mcPassTitle.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - 62;
               }
               _loc2_ = PassTitleData.getTitlePositionTopX(m_data.wheelSportTitle);
               _loc1_ = PassTitleData.getTitlePositionTopY(m_data.wheelSportTitle);
               this.m_mcPassTitle.y += _loc1_;
            }
         }
      }
      
      private function renderEmojiMc(param1:MovieClip) : void
      {
         if(param1)
         {
            if(m_nameBitmapData && this.m_shape)
            {
               param1.y = m_nameHeight - m_nameBitmapData.height + this.m_shape.y - 52;
            }
         }
      }
      
      private function renderExtraMc(param1:MovieClip) : void
      {
         if(param1)
         {
            if(m_nameBitmapData && this.m_shape)
            {
               param1.y = m_nameHeight + this.m_data.h + 10;
            }
         }
      }
      
      private function renderHeadMaskMc(param1:MovieClip) : void
      {
         var _loc2_:SoulAvatarData = null;
         var _loc3_:Array = null;
         if(param1)
         {
            if(m_nameBitmapData && this.m_shape)
            {
               _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(this.m_data.soulID);
               _loc3_ = [];
               if(this.m_data.actID == 1 || this.m_data.actID == 4)
               {
                  _loc3_ = _loc2_.maskIdlePos;
               }
               else if(this.m_data.actID == 5 || this.m_data.actID == 6 || this.m_data.actID == 35 || this.m_data.actID == 36)
               {
                  _loc3_ = _loc2_.maskJumpPos;
               }
               else
               {
                  _loc3_ = _loc2_.maskWalkPos;
               }
               m_mcHeadMask.x = -m_mcHeadMask.width / 2 + int(_loc3_[0]) * this.m_data.panelDir;
               param1.y = m_nameHeight + this.m_shape.y - 13 + int(_loc3_[1]);
            }
            param1.visible = !this.checkInPersonalityAct();
         }
      }
      
      public function checkInPersonalityAct() : Boolean
      {
         return this.m_data.actID >= 60 && this.m_data.actID <= 85;
      }
      
      public function checkInNotInterruptAction() : Boolean
      {
         return false;
      }
      
      private function renderProgress() : void
      {
         if(m_progress)
         {
            this.m_progress.y = this.m_shape.y - 90;
            this.m_progress.x = -40;
         }
      }
      
      public function removeProgress() : void
      {
         if(m_progress)
         {
            this.removeChild(m_progress);
            m_progress = null;
         }
      }
      
      private function renderInteractive() : void
      {
         if(m_mcInteractive)
         {
            this.m_mcInteractive.y = this.m_shape.y - 158;
            if(!this.m_showInteractive)
            {
               if(m_delayFrame > 0)
               {
                  m_delayFrame = m_delayFrame - 1;
               }
               else
               {
                  this.m_mcInteractive.visible = false;
               }
            }
         }
      }
      
      public function removeInteractive() : void
      {
         if(m_mcInteractive)
         {
            m_mcInteractive.parent.removeChild(m_mcInteractive);
            m_mcInteractive = null;
         }
      }
      
      public function addGuide(param1:Sprite) : void
      {
         removeGuide();
         m_guide = param1;
         if(m_guide)
         {
            this.addChild(m_guide);
            renderGuide();
         }
      }
      
      public function removeGuide() : void
      {
         if(m_guide)
         {
            this.removeChild(m_guide);
         }
         m_guide = null;
      }
      
      private function renderGuide() : void
      {
         if(m_guide)
         {
            this.m_guide.y = this.m_shape.y - m_guide.height - 228;
            this.m_guide.x = 0;
         }
      }
      
      override public function set filters(param1:Array) : void
      {
         if(!param1 || param1.length == 0)
         {
            m_isOutNull = true;
            param1 = m_defaultFilter;
         }
         else
         {
            m_isOutNull = false;
         }
         super.filters = param1;
      }
      
      public function get data() : PlayerData
      {
         return m_data;
      }
      
      protected function onBodyChange(param1:Event) : void
      {
         if(m_data.isDead)
         {
            return;
         }
         m_isDrawNextFrame = true;
         m_bodyChangeReturnID = m_body.data.m_rid;
      }
      
      protected function isEffectDraw() : void
      {
         var _loc1_:ICell = null;
         if(m_isDrawNextFrame == true)
         {
            return;
         }
         if(m_effect.isDraw)
         {
            m_isDrawNextFrame = true;
            return;
         }
         for each(_loc1_ in m_effectUPDic)
         {
            if(_loc1_.isDraw)
            {
               m_isDrawNextFrame = true;
               return;
            }
         }
         for each(_loc1_ in m_effectDownDic)
         {
            if(_loc1_.isDraw)
            {
               m_isDrawNextFrame = true;
               return;
            }
         }
      }
      
      public function resetShadow(param1:int) : void
      {
         var _loc2_:ActionData = null;
         this.m_shadowType = param1;
         if(this.m_shadowType != 0)
         {
            _loc2_ = this.m_actionDataHolder.getActionData("ACT_movie",-1,this.m_shadowType);
            this.m_shadow.reset(_loc2_);
         }
      }
      
      public function removeEffect(param1:int) : void
      {
         if(this.m_effectUPDic == null)
         {
            return;
         }
         var _loc2_:ICell = this.m_effectUPDic[param1];
         if(_loc2_)
         {
            _loc2_.destroy();
            _loc2_.removeEventListener("ActionChange",this.onEffectIDChange);
            delete this.m_effectUPDic[param1];
         }
         _loc2_ = this.m_effectDownDic[param1];
         if(_loc2_)
         {
            _loc2_.destroy();
            _loc2_.removeEventListener("ActionChange",this.onEffectIDChange);
            delete this.m_effectDownDic[param1];
         }
         m_isDrawNextFrame = true;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
         var _loc7_:ActionData = null;
         if(!m_bitmapDataHolder || !m_actionDataHolder)
         {
            return;
         }
         var _loc6_:ICell = new CellGraphicsWrapper(this.m_bitmapDataHolder,this.m_shape.graphics,12);
         _loc6_.id = param2;
         if(param4 == "ACT_body")
         {
            _loc7_ = this.m_actionDataHolder.getPlayerActionData("ACT_body",param1,0,1);
         }
         else
         {
            _loc7_ = this.m_actionDataHolder.getActionData(param4,-1,param1);
         }
         if(!_loc7_)
         {
            return;
         }
         _loc6_.reset(_loc7_);
         if(_loc7_.m_rid != param1)
         {
            _loc6_.addEventListener("ActionChange",this.onEffectIDChange);
         }
         this.removeEffect(param2);
         if(param3 == 1)
         {
            this.m_effectUPDic[param2] = _loc6_;
         }
         else
         {
            this.m_effectDownDic[param2] = _loc6_;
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
         this.removeSoulHalo();
      }
      
      protected function onEffectIDChange(param1:Event) : void
      {
         var _loc2_:ICell = param1.target as ICell;
         this.removeEffect(_loc2_.id);
      }
      
      protected function renderBuffUp(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:ICell = null;
         for each(_loc3_ in this.m_effectUPDic)
         {
            _loc3_.render(param1,this.m_shape.scaleX,param2);
         }
      }
      
      protected function renderBuffDown(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:ICell = null;
         for each(_loc3_ in this.m_effectDownDic)
         {
            if(this.m_soulRideCell != _loc3_)
            {
               _loc3_.render(param1,this.m_shape.scaleX,param2);
            }
         }
         if(this.m_soulRideCell)
         {
            this.m_soulRideCell.render(param1,this.m_shape.scaleX,param2);
         }
      }
      
      public function reset(param1:PlayerData) : void
      {
         var _loc8_:ActionData = null;
         var _loc3_:ActionData = null;
         var _loc6_:int = 0;
         var _loc11_:Boolean = false;
         var _loc5_:SoulSlotXmlData = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:Boolean = false;
         var _loc2_:Array = null;
         var _loc9_:int = 0;
         _loc2_ = null;
         _loc9_ = 0;
         if(m_data)
         {
            m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_BODY,onSuitChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_WEAPON,onSuitChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_HEAD,onSuitChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_BACK,onSuitChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SOUL,onSoulChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SOUL_MASK,onSoulMaskChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_MODEL,onModelChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_SOUL,onSuitChange);
            m_data.removeEventListener("HALLOWEEN_EXPLOIT_CHANGED",onExploitChange);
            m_data.removeEventListener("CHANGE_PKKING_DAN",onDanChange);
            m_data.removeEventListener("TopPetChange",resetWhenTopPetChange);
            m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION_RUN,onChangeRun);
            m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION_STOP_RUN,onChangeStopRun);
            m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_DEITY_WEAPON,onDeityWeaponChange);
         }
         m_data = param1;
         if(!GameData.g_isClassicMode)
         {
            m_data.modelId = 2;
         }
         if(param1.id == GameData.me.id)
         {
            if(SoulModel.getInstance().getSoul(GameData.me.slotID))
            {
               m_data.rebirth = SoulModel.getInstance().getSoul(GameData.me.slotID).ball.soulRebirth;
            }
         }
         makeClassID();
         m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_SOUL,onSuitChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_BODY,onSuitChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_WEAPON,onSuitChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_DEITY_WEAPON,onDeityWeaponChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_HEAD,onSuitChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_BACK,onSuitChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SOUL,onSoulChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_SOUL_MASK,onSoulMaskChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_MODEL,onModelChange);
         m_data.addEventListener("HALLOWEEN_EXPLOIT_CHANGED",onExploitChange);
         m_data.addEventListener("CHANGE_PKKING_DAN",onDanChange);
         m_data.addEventListener(DataRoleEvent.CHANGE_ACTION_RUN,onChangeRun);
         m_data.addEventListener(DataRoleEvent.CHANGE_ACTION_STOP_RUN,onChangeStopRun);
         m_data.addEventListener("TopPetChange",resetWhenTopPetChange);
         if(m_data.modelId == 1)
         {
            if(this.m_data.weaponSuitId > 0)
            {
               _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",param1.classID,this.m_data.weaponSuitId,_loc6_);
               m_weaponSuitId = this.m_data.weaponSuitId;
            }
            else
            {
               _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",param1.classID,param1.suitSoulId,_loc6_);
               m_weaponSuitId = param1.suitSoulId;
            }
            if(_loc8_)
            {
               m_nameHeight = _loc8_.m_nameH;
            }
            _loc8_ = this.resetBodyAction(_loc8_);
         }
         else if(m_data.modelId == 4)
         {
            trace("玩家是亡灵状态：",param1.classID);
            _loc6_ = int(param1.actID);
            if(this.checkRideStatus(_loc6_))
            {
               _loc6_ = 1;
            }
            if(this.m_data.weaponSuitId > 0 && (param1.suitBodyId != 100 && param1.suitBodyId != 200))
            {
               _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",param1.classID,this.m_data.weaponSuitId,_loc6_);
               m_weaponSuitId = this.m_data.weaponSuitId;
            }
            else
            {
               _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",param1.classID,param1.suitBodyId,_loc6_);
               m_weaponSuitId = param1.suitBodyId;
            }
            if(_loc8_)
            {
               m_nameHeight = _loc8_.m_nameH;
            }
            _loc8_ = this.resetBodyAction(_loc8_);
         }
         else
         {
            _loc11_ = false;
            _loc5_ = GameData.g_soulKeyBox.getValue(this.m_data.soulID);
            if(_loc5_ && _loc5_.actType == 1)
            {
               _loc11_ = true;
            }
            if(param1.buffSoulId > 0 && this.m_data.skinItem == 0)
            {
               _loc4_ = int(param1.buffSoulId);
               _loc7_ = int(param1.buffSuitId);
               if(_loc11_ && param1.curSkillSuit >= 0 && _loc7_ != param1.curSkillSuit)
               {
                  _loc7_ = int(param1.curSkillSuit);
               }
            }
            else if(this.m_data.weaponSuitId > 0 && (param1.suitBodyId != 100 && param1.suitBodyId != 200))
            {
               _loc4_ = int(param1.classID);
               _loc7_ = int(this.m_data.weaponSuitId);
            }
            else
            {
               _loc4_ = int(param1.classID);
               _loc7_ = int(param1.suitBodyId);
               if(_loc11_ && param1.curSkillSuit >= 0 && _loc7_ != param1.curSkillSuit)
               {
                  _loc7_ = int(param1.curSkillSuit);
               }
            }
            if(param1.buffActId != 0)
            {
               _loc10_ = int(param1.buffActId);
            }
            else
            {
               _loc10_ = int(param1.actID);
            }
            if(this.checkRideStatus(_loc10_))
            {
               _loc10_ = 1;
            }
            if(_loc10_ == 3 || _loc10_ == 2)
            {
               if(m_data.personalityChangeAction && m_data.personalityChangeAction[0] == 1)
               {
                  _loc10_ = int(m_data.personalityChangeAction[1]);
               }
            }
            _loc12_ = param1.buffSoulId == 10096 && this.m_data.soulID != 10096;
            if(_loc12_)
            {
               _loc4_ = int(param1.buffSoulId);
               _loc7_ = int(param1.buffSuitId);
            }
            else
            {
               if(m_data.soulInt == 100)
               {
                  if(_loc5_ && _loc5_.actInt && _loc5_.actInt.length > 0)
                  {
                     _loc2_ = [];
                     _loc9_ = 0;
                     while(_loc9_ < _loc5_.actInt.length)
                     {
                        _loc2_ = _loc5_.actInt[_loc9_];
                        if(_loc10_ == _loc2_[0])
                        {
                           _loc10_ = int(_loc2_[1]);
                           break;
                        }
                        _loc9_++;
                     }
                  }
               }
               if(m_data.buffChangeAct && m_data.buffChangeAct.length > 0)
               {
                  _loc2_ = [];
                  _loc9_ = 0;
                  while(_loc9_ < m_data.buffChangeAct.length)
                  {
                     _loc2_ = m_data.buffChangeAct[_loc9_];
                     if(_loc10_ == _loc2_[0])
                     {
                        _loc10_ = int(_loc2_[1]);
                        break;
                     }
                     _loc9_++;
                  }
               }
            }
            _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",_loc4_,_loc7_,_loc10_);
            if(!_loc8_ && param1.actID == 13)
            {
               _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",_loc4_,_loc7_,12);
            }
            if(_loc8_)
            {
               if(_loc8_.changeAction > 0 && !staticCFG.isHideScene())
               {
                  _loc8_ = m_actionDataHolder.getPlayerActionData("ACT_body",_loc4_,_loc7_,_loc8_.changeAction);
               }
               if(this.m_data.soulID == 10180 && (this.m_data.actID == 251 || param1.buffActId == 253))
               {
                  m_nameHeight = _loc8_.m_nameH - 65;
               }
               else if(this.m_data.soulID == 10192 && _loc7_ == 1)
               {
                  m_nameHeight = _loc8_.m_nameH + 40;
               }
               else if(this.m_data.soulID == 10210 && !staticCFG.isHideScene())
               {
                  m_nameHeight = _loc8_.m_nameH + 20;
               }
               else if(this.m_data.soulID == 10212 && _loc7_ == 1)
               {
                  m_nameHeight = _loc8_.m_nameH - 20;
               }
               else if(this.m_data.soulID == 10311 && _loc7_ == 2)
               {
                  m_nameHeight = _loc8_.m_nameH - 20;
               }
               else
               {
                  m_nameHeight = _loc8_.m_nameH;
               }
            }
            m_weaponSuitId = _loc7_;
            _loc8_ = this.resetBodyAction(_loc8_);
         }
         if(_loc8_)
         {
            m_actionYoffset = _loc8_.m_y;
         }
         else
         {
            m_actionYoffset = 0;
         }
         if(this.m_data.IAmGP)
         {
            if(!_loc3_)
            {
               _loc3_ = SuitDataControl.getInstance().getNameFrameData(1);
            }
            _loc3_.m_y = m_nameHeight + 15;
            m_nameFrame.reset(_loc3_);
         }
         else
         {
            m_nameFrame.clear();
         }
         if(_loc8_ && _loc8_.m_delayEffect > 0)
         {
            ActDeclayContol.getInstance().addMonsterEff(m_data.id,m_data.actID,_loc8_.m_delayEffect);
         }
         if(param1.classID == 10046 && _loc7_ > 0 && param1.actID == 4603 || param1.classID == 10029 && _loc7_ > 0 && param1.actID == 8006 || param1.classID == 10040 && _loc7_ > 0 && param1.actID == 301 || param1.classID == 10152 && _loc7_ > 0)
         {
            m_effect.reset(m_actionDataHolder.getActionData("ACT_effect",param1.classID,int(param1.actID + _loc7_.toString())));
         }
         else
         {
            m_effect.reset(m_actionDataHolder.getActionData("ACT_effect",param1.classID,param1.actID));
         }
         m_cellGroup.reset();
         m_lastPlayerActId = param1.actID;
         m_lastPlayerActionData = _loc8_;
         m_currentPlayerActionData = _loc8_;
         m_isDrawNextFrame = true;
         refresh(0);
         preloadAll();
         this.checkGirlBuff();
         this.checkWeaponGhostEffect();
         this.onSoulMaskChange(null);
      }
      
      private function checkRideStatus(param1:int) : Boolean
      {
         if((staticCFG.isHideScene() || BossPointArrow.getBossPointArrow().checkShowArrow() && RoleMonsterControl.getInstance().getMousterLength() == 0) && this.m_data.waterProof > 0 && (param1 == 2 || param1 == 3))
         {
            return true;
         }
         return false;
      }
      
      public function addTestEffect() : void
      {
         var _loc2_:Effect = null;
         var _loc1_:ActionData = this.m_actionDataHolder.getActionData("ACT_buff",-1,30);
         if(!_loc1_)
         {
            return;
         }
         _loc2_ = ObjectManager.getInstance().getEffect();
         _loc2_.y = this.y;
         if(this.m_data.panelDir == 1)
         {
            _loc2_.x = this.x - 100;
         }
         else
         {
            _loc2_.x = this.x + 100;
         }
         _loc2_.blockX = _loc2_.x / MapGridControl.getInstance().mapGridW;
         _loc2_.blockY = _loc2_.y / MapGridControl.getInstance().mapGridH;
         if(!HitEffectControl.checkPositionValid(_loc2_))
         {
            return;
         }
         var _loc3_:ActionData = _loc1_.clone();
         _loc2_.setRandomData(_loc3_);
         RenderControl.getInstance().addItem(_loc2_);
         Global.g_SceneManager.addChildToScene(_loc2_,3);
      }
      
      public function startSoulBreak() : void
      {
         if(m_soulBody)
         {
            (m_soulBody as CellGraphicsWrapper).startBreakSoul();
         }
      }
      
      protected function checkWeaponGhostEffect() : void
      {
         var _loc2_:WeaponGhostData = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:Boolean = false;
         var _loc1_:CatchGodData = null;
         var _loc7_:int = 0;
         if(m_data.actID == 1 || m_data.actID == 3 || m_data.actID == 2 || m_data.actID == 37 || m_data.actID == 34 || m_data.actID == 33 || m_data.actID == 32 || m_data.actID == 33 || m_data.actID == 38)
         {
            _loc2_ = GameData.g_weaponGhostList.getProp(m_data.showGhost);
            if(_loc2_)
            {
               m_data.weaponGhost;
               _loc6_ = true;
               if(m_data.weaponGhost)
               {
                  _loc1_ = GodCatchControl.instance.getCatchGodDataBySoulId(m_data.soulID);
                  if(_loc1_ && _loc1_.IsOpen == 1)
                  {
                     _loc7_ = 1;
                     while(_loc7_ < m_data.weaponGhost.length)
                     {
                        _loc3_ = m_data.weaponGhost[_loc7_];
                        if(_loc3_ && _loc3_.length >= 3)
                        {
                           _loc4_ += GodSelectedControl.getInstance().getQiHunScoreByIdAndLevel(int(_loc3_[0]),int(_loc3_[2]));
                        }
                        _loc7_++;
                     }
                     if(_loc4_ < GodSelectedControl.getInstance().effectScore)
                     {
                        _loc6_ = false;
                     }
                  }
               }
               if(_loc6_)
               {
                  if(m_data.actID == 1 || m_data.actID == 33 || m_data.actID == 38)
                  {
                     _loc5_ = m_data.soulID * 100 + _loc2_.effect[0];
                  }
                  else
                  {
                     _loc5_ = m_data.soulID * 100 + _loc2_.effect[1];
                  }
               }
            }
            if(m_ghostEffect != _loc5_)
            {
               if(m_ghostEffect > 0)
               {
                  this.removeEffect(m_ghostEffect);
               }
               if(_loc5_ > 0)
               {
                  addEffect(_loc5_,_loc5_,1);
               }
               m_ghostEffect = _loc5_;
            }
         }
         else if(m_ghostEffect > 0)
         {
            this.removeEffect(m_ghostEffect);
            m_ghostEffect = 0;
         }
      }
      
      protected function checkGirlBuff() : void
      {
         if(getDefinitionByName(getQualifiedSuperclassName(this)) == Player)
         {
            return;
         }
         GirlBuffControl.getInstance().addBuffToPlayer(m_data);
      }
      
      private function resetBodyAction(param1:ActionData) : ActionData
      {
         var _loc2_:ActionData = null;
         if(!param1)
         {
            bodyReset(null);
            return null;
         }
         if(m_body.data == param1)
         {
            return param1;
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
         bodyReset(_loc2_);
         return _loc2_;
      }
      
      protected function bodyReset(param1:ActionData) : void
      {
         var _loc2_:Boolean = false;
         if(m_data.soulID == 10060)
         {
            if(param1 && param1.m_id == 19)
            {
               _loc2_ = true;
            }
         }
         else if(m_data.checkIsRunAndJumpSoul())
         {
            if(param1 && (param1.m_id == 32 || param1.m_id == 33 || param1.m_id == 34 || param1.m_id == 38 || param1.m_id == 37))
            {
               _loc2_ = true;
            }
         }
         if(m_data.soulID == 10311 && param1 && param1.m_id == 60)
         {
            param1.m_scaleX = -1;
         }
         m_body.reset(param1,_loc2_);
         m_soulBody.reset(param1,_loc2_);
         this.resetWeapon(param1);
         this.resetWeaponEff(param1);
      }
      
      protected function resetWeapon(param1:ActionData) : void
      {
         var _loc2_:ActionData = null;
         if(m_data.weaponSuitId > 0 && (m_data.suitBodyId != 100 && m_data.suitBodyId != 200))
         {
            m_weaponSuitId = m_data.weaponSuitId;
         }
         var _loc3_:int = 1;
         if(m_data.buffActId != 0)
         {
            _loc3_ = int(m_data.buffActId);
         }
         else
         {
            _loc3_ = int(m_data.actID);
         }
         if(this.checkRideStatus(_loc3_))
         {
            _loc3_ = 1;
         }
         _loc2_ = m_actionDataHolder.getPlayerActionData("ACT_weapon",m_data.classID,m_weaponSuitId,_loc3_);
         if(_loc2_ && param1)
         {
            if(_loc2_.changeAction > 0 && !staticCFG.isHideScene())
            {
               _loc2_ = m_actionDataHolder.getPlayerActionData("ACT_weapon",m_data.classID,m_weaponSuitId,_loc2_.changeAction);
            }
            else
            {
               _loc2_.m_dIval = param1.m_dIval;
            }
         }
         m_weapon.reset(_loc2_);
      }
      
      protected function resetWeaponEff(param1:ActionData) : void
      {
         if(m_data.weaponSuitId > 0 && (m_data.suitBodyId != 100 && m_data.suitBodyId != 200))
         {
            m_weaponSuitId = m_data.weaponSuitId;
         }
         var _loc3_:int = int(m_data.actID);
         if(m_data.buffActId && m_data.buffActId != 0)
         {
            _loc3_ = int(m_data.buffActId);
         }
         if(this.checkRideStatus(_loc3_))
         {
            _loc3_ = 1;
         }
         if(_loc3_ == 3 || _loc3_ == 2)
         {
            if(m_data.personalityChangeAction && m_data.personalityChangeAction[0] == 1)
            {
               _loc3_ = int(m_data.personalityChangeAction[1]);
            }
         }
         var _loc2_:ActionData = m_actionDataHolder.getPlayerActionData("ACT_weaponEff",m_data.classID,m_weaponSuitId,_loc3_);
         if(!_loc2_ && param1)
         {
            _loc2_ = m_actionDataHolder.getPlayerActionData("ACT_weaponEff",m_data.classID,m_weaponSuitId,param1.m_id);
         }
         if(_loc2_ && param1)
         {
            _loc2_.m_dIval = param1.m_dIval;
         }
         m_weaponEff.reset(_loc2_);
      }
      
      protected function preloadAll() : void
      {
         var _loc1_:Array = m_actionDataHolder.getAllPlayerActionData("ACT_body",m_data.classID,m_data.suitBodyId,m_data.actID);
         for each(var _loc2_:ActionData in _loc1_)
         {
            LoadingConf.g_resManager.getResForBitmap(_loc2_.m_cName,3,null,_loc2_,_loc2_.m_filterColor);
         }
      }
      
      protected function onExploitChange(param1:Event) : void
      {
         var _loc2_:PlayerData = param1.target as PlayerData;
         m_ghostTitle = GhostLevelConfigData.getInstance().getGhostTitle(_loc2_.halloweenExploit);
         trace("收到玩家战鬼等级：" + _loc2_.halloweenExploit);
         m_data.titleOptionChanged = true;
      }
      
      public function checkCurActionDataFrame(param1:int, param2:int) : Boolean
      {
         if(this.m_lastPlayerActionData)
         {
            if(this.m_body.currentFrame >= this.m_lastPlayerActionData.m_dStiff - 1)
            {
               return param1 == 0 ? this.m_body.currentFrame <= this.m_lastPlayerActionData.m_dStiff - 1 + param2 : this.m_body.currentFrame > this.m_lastPlayerActionData.m_dStiff - 1 + param2;
            }
            return true;
         }
         return false;
      }
      
      public function checkDSkillFrameBefore(param1:int = 0) : Boolean
      {
         if(m_body.data && param1 > 0)
         {
            return m_body.currentFrame <= param1;
         }
         return false;
      }
      
      protected function onActIdChange(param1:Event) : void
      {
         var _loc2_:PlayerData = param1.target as PlayerData;
         this.m_bodyChangeReturnID = -1;
         if(this.m_lastPlayerActId != _loc2_.actID)
         {
            if(this.m_lastPlayerActionData && this.m_lastPlayerActionData.clearBuffId > 0)
            {
               net.protocol.fight.Send.sendBuffDisappear(this.m_lastPlayerActionData.clearBuffId);
            }
            this.reset(_loc2_);
         }
         this.m_lastPlayerActId = _loc2_.actID;
         if(this.m_data.id == GameData.me.id && _loc2_.actID == 1 && this.m_data.soulID == 10189)
         {
            m_waitAction = 40;
         }
         else
         {
            m_waitAction = 0;
         }
         m_frameTime = 0;
      }
      
      private function renderWaitAction(param1:int) : void
      {
         if(m_waitAction > 0)
         {
            m_frameTime += param1;
            if(m_frameTime >= 15000)
            {
               this.m_data.actID = this.m_waitAction;
               MessageControl.getInstance().sendMeMoveCMD();
               this.m_waitAction = 0;
               this.m_frameTime = 0;
            }
         }
      }
      
      protected function onSuitChange(param1:DataRoleEvent) : void
      {
         reset(m_data);
      }
      
      protected function onDeityWeaponChange(param1:DataRoleEvent) : void
      {
         reset(m_data);
      }
      
      public function makeClassID() : void
      {
         m_data.classID = m_data.soulID;
      }
      
      protected function onSoulChange(param1:DataRoleEvent) : void
      {
         this.makeClassID();
         this.reset(this.m_data);
         m_data.titleOptionChanged = true;
         this.checkGirlBuff();
         this.checkSoulBuff();
      }
      
      protected function onSoulMaskChange(param1:DataRoleEvent) : void
      {
         if(this.m_data.soulMaskId > 0 && (staticCFG.isHideScene() && !GameData.g_isClassicMode || Boolean(staticCFG.isCommonArea())))
         {
            if(param1)
            {
               this.removeHeadMask();
            }
            this.drawHeadMask();
         }
         else
         {
            this.removeHeadMask();
         }
      }
      
      private function checkSoulBuff() : void
      {
         var _loc1_:IRenderItem = null;
         if(this.m_data)
         {
            _loc1_ = RolePlayerControl.getInstance().getPlayer(this.m_data.id);
            if(_loc1_)
            {
               if(this.m_data.curCMP > 0)
               {
                  if(this.m_data.soulID == 10057)
                  {
                     _loc1_.addEffect(Effects[this.m_data.curCMP],Effects[this.m_data.curCMP],2);
                  }
                  else
                  {
                     _loc1_.removeEffect(Effects[this.m_data.curCMP]);
                  }
               }
            }
         }
      }
      
      protected function onModelChange(param1:DataRoleEvent) : void
      {
         this.makeClassID();
         this.reset(this.m_data);
         m_data.titleOptionChanged = true;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_stopRender)
         {
            return;
         }
         if(!m_data)
         {
            this.destroy();
            return;
         }
         if(m_data.pauseTime > 0)
         {
            renderPause(param1);
         }
         else if(m_data.pauseTime < 0)
         {
            renderNormal(param1 - m_data.pauseTime);
            m_data.pauseTime = 0;
         }
         else
         {
            renderNormal(param1);
         }
         renderHPBar();
      }
      
      public function sayNewYearTalk() : void
      {
         var _loc1_:DataChatMsg = new DataChatMsg();
         _loc1_.channelId = 0;
         _loc1_.msgStr = newYearStr[int(Math.random() * 4)];
         _loc1_.playerID = this.data.id;
         this.addTalk(_loc1_);
      }
      
      private function checkNewYearAct() : void
      {
         if(this.m_data.actID == 60 && SkillReleaseUtil.checkSoulInArray(this.m_data.soulID))
         {
            if(!this.m_talkFrame)
            {
               this.sayNewYearTalk();
            }
            if(DateManage.getInstance().getTime().time - sendNewYearActTime > 60000)
            {
               if(SkillReleaseUtil.checkExitNewYearAct())
               {
                  net.protocol.map.Send.sendNewYearGreeting();
                  sendNewYearActTime = DateManage.getInstance().getTime().time;
               }
            }
         }
      }
      
      protected function renderHPBar() : void
      {
         if(!m_showHPBar || !m_data || m_data.HP <= 0)
         {
            if(m_roleHpBar && m_roleHpBar.parent)
            {
               m_roleHpBar.parent.removeChild(m_roleHpBar);
            }
            return;
         }
         var _loc1_:int = m_data.HP / m_data.maxHP * 100;
         if(!m_roleHpBar)
         {
            m_roleHpBar = new RoleHPBar();
            m_roleHpBar.x = m_roleHpBar.width * -0.5;
         }
         m_roleHpBar.y = m_nameHeight - m_roleHpBar.height - m_nameBitmapData.height + m_h;
         this.addChild(m_roleHpBar);
         m_roleHpBar.percent = _loc1_;
         if(this.m_data.panelDir == -1)
         {
            m_roleHpBar.scaleY = -1;
         }
         else
         {
            m_roleHpBar.scaleX = 1;
         }
      }
      
      protected function renderNormal(param1:int) : void
      {
         if(MapControl.getInstance().mapData.isParkourInstance)
         {
            m_data.panelDir = 1;
         }
         updateXYH();
         renderDirection();
         isEffectDraw();
         m_isShowPlayerAll = this.isShowPlayerAll();
         m_isShowPlayer = this.isShowPlayer() && m_isShowPlayerAll;
         m_isDraw = m_isShowPlayer && (m_isDrawNextFrame || Boolean(m_cellGroup.isDraw()) || Boolean(m_data.titleOptionChanged));
         m_isDrawNextFrame = false;
         if(!m_isShowPlayer || m_isDraw)
         {
            m_shape.graphics.clear();
            renderShadow(param1,m_isShowPlayerAll);
         }
         renderBuffDown(param1,m_isDraw);
         if(m_data.modelId == 4)
         {
            m_body.render(param1,1,m_isDraw);
            m_soulBody.render(param1,1,m_isDraw);
            m_weapon.render(param1,1,m_isDraw);
            m_weaponEff.render(param1,1,m_isDraw);
         }
         else
         {
            checkRenderBody(param1);
         }
         if(!m_isShowPlayer || m_isDraw)
         {
            renderFrontShadow(param1,m_isShowPlayerAll);
         }
         m_effect.render(param1,1,m_isDraw);
         m_nameFrame.render(param1,1,m_isDraw);
         renderBuffUp(param1,m_isDraw);
         if(!m_isShowPlayer || m_isDraw)
         {
            renderName(m_isShowPlayerAll);
         }
         renderTalk(param1);
         renderGuide();
         renderProgress();
         renderInteractive();
         renderTitle();
         renderPassTitleMC();
         renderExtraMc(this.m_mcExtra);
         this.renderEmojiMc(this.m_mcEmojiBg);
         this.renderEmojiMc(this.m_mcEmoji);
         this.renderHeadMaskMc(this.m_mcHeadMask);
         if(m_bodyChangeReturnID != -1)
         {
            if((m_bodyChangeReturnID == 1 || m_bodyChangeReturnID == 33 || m_bodyChangeReturnID == 38) && this.m_data.h != 0)
            {
               m_data.actID = 6;
            }
            else
            {
               m_data.actID = m_bodyChangeReturnID;
            }
            m_bodyChangeReturnID = -1;
         }
         setPlayerData(param1);
         renderVibrate();
         renderWaitAction(param1);
         if(staticCFG.currentFightArea == 11 || staticCFG.currentFightArea == 12)
         {
            setDefaultFilter();
         }
         else
         {
            this.defaultFilter = null;
         }
      }
      
      private function checkRenderBody(param1:int) : void
      {
         if((staticCFG.currentFightArea == 11 || staticCFG.currentFightArea == 12) && Boolean(this.m_data.isDead) && this.m_data.actID == 13)
         {
            this.drawTomb();
            m_body.render(param1,1,false);
            m_weapon.render(param1,1,false);
            m_weaponEff.render(param1,1,false);
         }
         else
         {
            m_body.render(param1,1,m_isDraw);
            m_soulBody.render(param1,1,m_isDraw);
            m_weapon.render(param1,1,m_isDraw);
            m_weaponEff.render(param1,1,m_isDraw);
         }
      }
      
      private function drawTomb() : void
      {
         var _loc2_:Matrix = null;
         var _loc1_:BitmapData = Global.g_ResourcesManager.getResForBitmap("interface1_Tomb_Png");
         if(_loc1_)
         {
            _loc2_ = new Matrix();
            _loc2_.identity();
            _loc2_.translate(-_loc1_.width / 2,-_loc1_.height + 5);
            m_shape.graphics.beginBitmapFill(_loc1_,_loc2_,false);
            m_shape.graphics.drawRect(_loc2_.tx,_loc2_.ty,_loc1_.width,_loc1_.height);
            m_shape.graphics.endFill();
         }
      }
      
      protected function isShowPlayerAll() : Boolean
      {
         if(m_data.id == GameData.g_id)
         {
            m_isDrawNextFrame = true;
            return true;
         }
         if(staticCFG.gShowPlayerAll)
         {
            return true;
         }
         return false;
      }
      
      protected function isShowPlayer() : Boolean
      {
         if(m_data.id == GameData.g_id)
         {
            return true;
         }
         if(staticCFG.GameArea == 1)
         {
            if(staticCFG.bPlayerShow)
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      protected function renderPause(param1:int) : void
      {
         updateXYH();
         m_shape.graphics.clear();
         renderShadow(0);
         renderFrontShadow(0);
         renderBuffDown(param1);
         m_body.render(0);
         m_soulBody.render(0);
         m_weapon.render(0);
         m_weaponEff.render(0);
         m_nameFrame.render(0);
         m_effect.render(0);
         renderBuffUp(param1);
         renderName();
         renderTalk(param1);
         renderGuide();
         renderProgress();
         renderVibrate();
      }
      
      protected function renderVibrate() : void
      {
         this.m_shape.x = this.m_data.vibrateX;
      }
      
      public function checkLastFrame() : Boolean
      {
         if(m_body.data)
         {
            return m_body.currentFrame == m_body.data.m_fNum - 1;
         }
         return false;
      }
      
      public function checkDstiffFrame() : Boolean
      {
         if(m_body.data)
         {
            return m_body.currentFrame >= m_body.data.m_dStiff - 1;
         }
         return false;
      }
      
      public function checkWstiffFrame() : Boolean
      {
         if(m_body.data && m_body.data.m_wStiff != null && m_body.data.m_wStiff.length > 0)
         {
            return m_body.currentFrame >= m_body.data.m_wStiff[0] && m_body.currentFrame <= m_body.data.m_wStiff[1];
         }
         return false;
      }
      
      public function checkMarkToMSStiff(param1:int = 0) : Boolean
      {
         if(m_body.data && m_body.data.m_MSStiff != null && m_body.data.m_MSStiff.length > 0)
         {
            return m_body.currentFrame >= m_body.data.m_MSStiff[0] && param1 == m_body.data.m_MSStiff[1];
         }
         return false;
      }
      
      public function checkDSkillFrame(param1:int = 0) : Boolean
      {
         if(m_body.data && m_body.data.m_dSkill > 0)
         {
            return m_body.currentFrame >= m_body.data.m_dSkill - 1;
         }
         return false;
      }
      
      public function checkdAttackFrame() : Boolean
      {
         if(m_body.data && m_body.data.m_dAttack > 0)
         {
            return m_body.currentFrame >= m_body.data.m_dAttack - 1;
         }
         return false;
      }
      
      public function checkdRunFrame() : Boolean
      {
         if(m_body.data && m_body.data.m_dRun > 0)
         {
            return m_body.currentFrame >= m_body.data.m_dRun - 1;
         }
         return false;
      }
      
      public function checkFirstFrame() : Boolean
      {
         if(m_body.data)
         {
            return m_body.currentFrame == 0;
         }
         return false;
      }
      
      protected function setPlayerData(param1:int) : void
      {
         if(m_data.id == GameData.g_id)
         {
            m_data.stiff = m_body.stiff;
            m_data.jump = m_body.jump;
            m_data.framePassTime = m_body.framePassTime;
         }
      }
      
      protected function updateXYH() : void
      {
         if(m_isDrawNextFrame || h != int(m_data.h))
         {
            m_isDrawNextFrame = true;
         }
         else
         {
            m_isDrawNextFrame = false;
         }
         if(!this.m_soulRideCell)
         {
            this.h = int(this.m_data.h);
         }
         else
         {
            this.h = int(this.m_data.h) - RIDE_HEIGHT;
         }
         this.x = int(this.m_data.x);
         this.y = int(this.m_data.y);
      }
      
      public function stopRenderShadowAndName(param1:Boolean) : void
      {
         this.m_stopRenderShadowAndName = param1;
      }
      
      protected function renderShadow(param1:int, param2:Boolean = true) : void
      {
         var _loc4_:BitmapData = null;
         var _loc6_:* = null;
         var _loc3_:Number = NaN;
         var _loc7_:String = null;
         var _loc5_:Array = null;
         if(m_stopRenderShadowAndName || !param2 || Boolean(m_data.isRideWater))
         {
            this.removeSoulHalo();
            this.removeSoulRide();
            return;
         }
         if(staticCFG.bShadowShow)
         {
            if(m_shadowType != 0)
            {
               m_shadow.height = m_h;
               m_shadow.render(param1);
               this.removeSoulHalo();
            }
            else
            {
               m_shadowMatrix.identity();
               if(m_backShadowType > 0)
               {
                  _loc7_ = FootRenderController.instance.getFootIconNameById(m_backShadowType);
                  _loc4_ = m_bitmapDataHolder.getResForBitmap(_loc7_);
               }
               else if(m_data.id == GameData.g_id)
               {
                  if(this.m_data.soulInt == 100)
                  {
                     _loc4_ = m_bitmapDataHolder.getResForBitmap("avatar_tx_ziquanda");
                  }
                  else
                  {
                     _loc4_ = m_bitmapDataHolder.getResForBitmap("avatar_tx_lvquan");
                  }
               }
               else if(this.m_data.soulInt == 100)
               {
                  _loc4_ = m_bitmapDataHolder.getResForBitmap("avatar_tx_ziquanxiao");
               }
               else
               {
                  _loc4_ = m_bitmapDataHolder.getResForBitmap("SJ_Common_shadow");
               }
               if(_loc4_ == null)
               {
                  _loc4_ = m_bitmapDataHolder.getResForBitmap("SJ_Common_shadow");
               }
               _loc5_ = FootRenderController.instance.getFootIconPositionById(m_backShadowType);
               if(_loc5_ != null && _loc5_.length == 2)
               {
                  m_shadowMatrix.tx = _loc5_[0];
                  m_shadowMatrix.ty = _loc5_[1];
               }
               else
               {
                  m_shadowMatrix.tx = -(int(_loc4_.width * 0.5));
                  m_shadowMatrix.ty = -(int(_loc4_.height * 0.5)) - m_h;
               }
               if(m_h < 0)
               {
                  _loc3_ = 1 + m_h / (2 * 560);
                  if(_loc3_ < 0)
                  {
                     _loc3_ = 0;
                  }
                  m_shadowMatrix.scale(_loc3_,_loc3_);
                  m_shadowMatrix.ty *= 1 / _loc3_;
               }
               else
               {
                  m_shadowMatrix.scale(this.shadowScale,this.shadowScale);
               }
               if(this.m_data.waterProof > 0 && this.m_data.actID != 80 && (staticCFG.isHideScene() || BossPointArrow.getBossPointArrow().checkShowArrow() && RoleMonsterControl.getInstance().getMousterLength() == 0))
               {
                  if(this.m_data.waterResId != this.m_rideResId)
                  {
                     this.removeSoulRide();
                     this.m_rideResId = this.m_data.waterResId;
                     if(!this.m_soulRideCell)
                     {
                        this.addEffect(this.m_rideResId,this.m_rideResId,2,"ACT_body");
                        m_soulRideCell = this.m_effectDownDic[this.m_rideResId];
                        this.reset(this.m_data);
                     }
                  }
                  if(this.m_soulRideCell)
                  {
                     m_soulRideCell.offsetY = -50 - m_h;
                  }
               }
               else
               {
                  this.removeSoulRide();
               }
               if(this.m_data.soulHaloId > 0)
               {
                  m_shadowMatrix.scale(0,0);
                  if(this.m_haloId != this.m_data.soulHaloId)
                  {
                     this.removeSoulHalo();
                     this.m_haloId = this.m_data.soulHaloId;
                     this.m_haloResId = this.m_data.soulHaloResId;
                     if(!m_soulHaloCell)
                     {
                        this.addEffect(this.m_data.soulHaloResId,this.m_haloResId,2);
                        m_soulHaloCell = this.m_effectDownDic[this.m_haloResId];
                     }
                  }
                  m_soulHaloCell.offsetY = -m_h;
               }
               else
               {
                  this.removeSoulHalo();
               }
               m_shape.graphics.beginBitmapFill(_loc4_,m_shadowMatrix,false);
               m_shape.graphics.drawRect(m_shadowMatrix.tx,m_shadowMatrix.ty,_loc4_.width,_loc4_.height);
               m_shape.graphics.endFill();
            }
         }
      }
      
      private function removeSoulHalo() : void
      {
         if(this.m_haloResId > 0)
         {
            this.removeEffect(this.m_haloResId);
            this.m_haloId = 0;
            this.m_haloResId = 0;
            m_soulHaloCell = null;
         }
      }
      
      private function removeSoulRide() : void
      {
         if(this.m_rideResId > 0)
         {
            this.removeEffect(this.m_rideResId);
            this.m_rideResId = 0;
            m_soulRideCell = null;
         }
      }
      
      private function getBuff(param1:int) : Boolean
      {
         if(this.m_data.buffContainer)
         {
            if(this.m_data.buffContainer.getBuffById(param1))
            {
               return true;
            }
         }
         return false;
      }
      
      protected function renderName(param1:Boolean = true) : void
      {
         if(m_stopRenderShadowAndName || !param1)
         {
            return;
         }
         if(staticCFG.bPlayerNickShow)
         {
            updateNameAndTitle();
            m_shadowMatrix.identity();
            m_shadowMatrix.ty = m_nameHeight - m_nameBitmapData.height;
            m_shadowMatrix.tx = m_nameBitmapData.width * -0.5;
            if(m_data.panelDir == -1)
            {
               m_shadowMatrix.scale(-1,1);
               m_shape.graphics.beginBitmapFill(m_nameBitmapData,m_shadowMatrix,false);
               m_shape.graphics.drawRect(-m_shadowMatrix.tx,m_shadowMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
            }
            else
            {
               m_shape.graphics.beginBitmapFill(m_nameBitmapData,m_shadowMatrix,false);
               m_shape.graphics.drawRect(m_shadowMatrix.tx,m_shadowMatrix.ty,m_nameBitmapData.width,m_nameBitmapData.height);
            }
            m_shape.graphics.endFill();
         }
      }
      
      protected function renderDirection() : void
      {
         if(this.m_data.panelDir != this.m_shape.scaleX)
         {
            this.m_shape.scaleX = m_data.panelDir;
            m_isDrawNextFrame = true;
         }
      }
      
      public function set stopRender(param1:Boolean) : void
      {
         this.m_stopRender = param1;
      }
      
      public function resetWhenRidePetChange(param1:RidePet = null) : void
      {
         var _loc3_:int = 0;
         if(param1 == null)
         {
            _loc3_ = RidePetControl.getInstance().getWaterProof(m_data);
            param1 = RidePetControl.getInstance().getExistedRidePet(m_data.id);
            if(param1)
            {
               m_body.offsetY = param1.floatH;
               m_soulBody.offsetY = param1.floatH;
               if(m_currentRidePetSoulId != -1 && m_currentRidePetSoulId != _loc3_)
               {
                  m_currentRidePetSoulId = _loc3_;
                  param1.data.soulID = m_currentRidePetSoulId;
               }
               else
               {
                  m_currentRidePetSoulId = _loc3_;
               }
            }
         }
         else
         {
            _loc3_ = int(param1.data.soulID);
            m_body.offsetY = param1.floatH;
            m_soulBody.offsetY = param1.floatH;
         }
         var _loc2_:int = 26;
         switch(_loc3_ - 1003)
         {
            case 0:
         }
         this.m_shape.y = this.h - _loc2_;
      }
      
      public function resetWhenTopPetChange(param1:Event = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TopPet = null;
         if(m_data == null)
         {
            return;
         }
         if(_loc2_ == null)
         {
            _loc3_ = TopPetControl.getInstance().getWeaponSoul(m_data);
            _loc2_ = TopPetControl.getInstance().getExistedTopPet(m_data.id);
            if(_loc2_)
            {
               if(_loc3_ == 0)
               {
                  m_currentTopPetSoulId = 0;
                  TopPetControl.getInstance().removeTopPetFromRole(m_data);
               }
               else
               {
                  m_currentTopPetSoulId = _loc3_;
                  if(_loc2_.data)
                  {
                     _loc2_.data.soulID = m_currentTopPetSoulId;
                  }
               }
            }
            else if(_loc3_ != 0)
            {
               TopPetControl.getInstance().checkAndAddTopPet(m_data);
            }
         }
         else if(_loc2_.data)
         {
            _loc3_ = int(_loc2_.data.soulID);
         }
         this.m_shape.y = this.h;
      }
      
      public function set h(param1:Number) : void
      {
         this.m_h = param1;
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
         return this.m_h;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function removeExtraArrow() : void
      {
         if(this.m_mcExtra)
         {
            if(this.m_mcExtra.parent)
            {
               this.m_mcExtra.parent.removeChild(this.m_mcExtra);
            }
            this.m_mcExtra.stop();
            this.m_mcExtra = null;
         }
      }
      
      public function destroy() : void
      {
         this.clear();
         m_cellGroup.destroy();
         m_body.destroy();
         m_body.removeEventListener("ActionChange",this.onBodyChange);
         m_soulBody.destroy();
         m_soulBody.removeEventListener("ActionChange",this.onBodyChange);
         m_weapon.destroy();
         m_weaponEff.destroy();
         m_effect.destroy();
         m_shadow.destroy();
         m_ghostEffect = 0;
         m_shape.graphics.clear();
         if(m_shape.parent == this)
         {
            removeChild(m_shape);
         }
         this.clearAllEffect();
         this.m_effectDownDic = null;
         this.m_effectUPDic = null;
         if(this.m_nameBitmapData)
         {
            this.m_nameBitmapData.dispose();
         }
         if(this.m_mcTitle)
         {
            if(this.m_mcTitle.parent)
            {
               this.m_mcTitle.parent.removeChild(this.m_mcTitle);
            }
            this.m_mcTitle.stop();
            this.m_mcTitle = null;
         }
         stopEmojiMc();
         removeExtraArrow();
         removeInteractive();
         removeSoulHalo();
         removeSoulRide();
         if(this.m_mcPassTitle)
         {
            if(this.m_mcPassTitle.parent)
            {
               this.m_mcPassTitle.parent.removeChild(this.m_mcPassTitle);
            }
            this.m_mcPassTitle.stop();
            this.m_mcPassTitle = null;
         }
         this.m_actionDataHolder = null;
         this.m_bitmapDataHolder = null;
         this.m_renderManager = null;
         this.m_nameBitmapData = null;
         this.m_shadowMatrix = null;
         m_cellGroup = null;
         m_body = null;
         m_soulBody = null;
         m_weapon = null;
         m_weaponEff = null;
         m_effect = null;
         m_shadow = null;
         m_data = null;
         if(this.parent)
         {
            this.parent.removeChild(this);
         }
         staticCFG.popSpriteList(this);
      }
      
      public function clear() : void
      {
         if(!this.m_data)
         {
            return;
         }
         if(this.m_talkFrame)
         {
            this.removeChild(this.m_talkFrame);
            this.m_talkFrame.destroy();
            this.m_talkFrame = null;
         }
         if(this.m_nameBitmapData)
         {
            this.m_nameBitmapData.dispose();
            this.m_nameBitmapData = null;
         }
         this.graphics.clear();
         m_body.removeEventListener("bitmapDataLoadComplete",onLoadComplete);
         m_soulBody.removeEventListener("bitmapDataLoadComplete",onLoadComplete);
         m_data.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_BODY,onSuitChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_WEAPON,onSuitChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_DEITY_WEAPON,onDeityWeaponChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_HEAD,onSuitChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_BACK,onSuitChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SOUL,onSoulChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SOUL_MASK,onSoulMaskChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_MODEL,onModelChange);
         m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_SOUL,onSuitChange);
         m_data.removeEventListener("HALLOWEEN_EXPLOIT_CHANGED",onExploitChange);
         m_data.removeEventListener("CHANGE_PKKING_DAN",onDanChange);
         m_data = null;
         TweenControl.getInstance().removeTween(this);
         this.m_renderManager.removeItem(this);
         super.filters = null;
         this.defaultFilter = null;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      protected function teamLeaderFlagHandler(param1:LocalEvent) : void
      {
      }
      
      private function onSoulLevelUp(param1:LocalEvent) : void
      {
      }
      
      protected function drawNameAndTitle() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Matrix = null;
         var _loc3_:Matrix = null;
         if(m_data.titleOptionChanged || !m_nameBitmapData || Boolean(m_data.soulIntChanged))
         {
            if(m_data.titleOptionChanged)
            {
               m_data.titleOptionChanged = false;
            }
            if(m_data.soulIntChanged)
            {
               m_data.soulIntChanged = false;
            }
            m_nameText.htmlText = m_data.getTitleAndName(this.nameState);
            if(m_data.isTeamleader == 1)
            {
               _loc1_ = m_nameText.textHeight + 55;
            }
            else
            {
               _loc1_ = m_nameText.textHeight + 24;
            }
            if(!m_nameBitmapData)
            {
               m_nameBitmapData = new BitmapData(188,_loc1_,true,0);
            }
            if(this.m_mcTitle)
            {
               if(this.m_mcTitle.parent)
               {
                  this.m_mcTitle.parent.removeChild(this.m_mcTitle);
               }
               this.m_mcTitle.stop();
               this.m_mcTitle = null;
            }
            if(this.m_mcPassTitle)
            {
               if(this.m_mcPassTitle.parent)
               {
                  this.m_mcPassTitle.parent.removeChild(this.m_mcPassTitle);
               }
               this.m_mcPassTitle.stop();
               this.m_mcPassTitle = null;
            }
            if(this.m_mcExtra)
            {
               if(this.m_mcExtra.parent)
               {
                  this.m_mcExtra.parent.removeChild(this.m_mcExtra);
               }
               this.m_mcExtra.stop();
               this.m_mcExtra = null;
            }
            if(m_nameBitmapData.height != _loc1_)
            {
               m_nameBitmapData.dispose();
               m_nameBitmapData = new BitmapData(188,_loc1_,true,0);
            }
            else
            {
               m_nameBitmapData.fillRect(m_nameBitmapData.rect,0);
            }
            _loc2_ = new Matrix();
            _loc2_.tx = 30;
            _loc2_.ty = 20;
            drawName(_loc2_);
            if(this.m_data.IAmGP)
            {
               drawVipName(_loc2_);
            }
            _loc3_ = new Matrix();
            _loc3_.tx = 30;
            _loc3_.ty = -20;
            if(m_data.curPassTitle != 0 && m_data.wheelSportTitle != 0)
            {
               drawPassTitle(_loc2_);
               drawPassTitle1(_loc3_);
            }
            else if(m_data.curPassTitle == 0 && m_data.wheelSportTitle != 0)
            {
               drawPassTitle1(_loc3_);
            }
            else
            {
               drawPassTitle(_loc2_);
            }
            if(m_data.checkShowExtraConsume())
            {
               drawExtraConsume();
            }
            else
            {
               removeExtraArrow();
            }
         }
      }
      
      private function drawName(param1:Matrix) : void
      {
         m_nameBitmapData.draw(m_nameText,param1);
         var _loc2_:int = m_nameText.text.indexOf(m_data.name);
         var _loc3_:Rectangle = m_nameText.getCharBoundaries(_loc2_);
         if(_loc3_)
         {
            param1.tx += _loc3_.x - 2;
            param1.ty += _loc3_.y - 2;
         }
      }
      
      private function drawMyselfArrow() : void
      {
         var _loc2_:Matrix = new Matrix();
         _loc2_.tx = 0;
         _loc2_.ty = 25;
         var _loc1_:String = "SJ_PKView_MySelf";
         var _loc3_:BitmapData = Global.g_ResourcesManager.getResForBitmap(_loc1_);
         m_nameBitmapData.draw(_loc3_,_loc2_);
      }
      
      private function drawVipName(param1:Matrix) : void
      {
         if(!m_vipName)
         {
            m_vipName = TextFieldUtil.getCommonTextField();
            m_vipName.filters = TextFieldUtil.VipBorder;
         }
         m_vipName.text = m_data.name;
         m_nameBitmapData.draw(m_vipName,param1);
         var _loc4_:Matrix = new Matrix();
         _loc4_.tx = 0;
         _loc4_.ty = 25;
         var _loc2_:String = "Fla_Icon_GP" + this.m_data.vipLevel + "_Png";
         var _loc3_:BitmapData = Global.g_ResourcesManager.getResForBitmap(_loc2_);
         m_nameBitmapData.draw(_loc3_,_loc4_);
      }
      
      private function drawGhostTitle(param1:Matrix) : void
      {
         var _loc2_:TextFormat = null;
         switch(int(staticCFG.currentFightArea) - 4)
         {
            case 0:
               if(int(staticCFG.g_mapID / 1000) != 91)
               {
                  return;
               }
               break;
            case 3:
               if(PassControl.getInstance().follow.getShowType() != 1)
               {
                  return;
               }
               break;
            default:
               return;
         }
         if(!m_txtGhostTitle)
         {
            m_txtGhostTitle = TextFieldUtil.getCommonTextField(16711680);
            _loc2_ = m_txtGhostTitle.defaultTextFormat;
            _loc2_.bold = true;
            _loc2_.size = 16;
            m_txtGhostTitle.defaultTextFormat = _loc2_;
         }
         param1.tx = 60;
         m_txtGhostTitle.htmlText = m_ghostTitle;
         m_nameBitmapData.draw(m_txtGhostTitle,param1);
      }
      
      private function getPassTitleIndex(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:PassTitleData = null;
         if(param1 > 0)
         {
            _loc3_ = PassTitleData.getTitleResId(param1);
            _loc4_ = PassTitleData.getTitleDataById(param1);
            if(param1 >= 17 && param1 <= 20 || param1 >= 56 && param1 <= 63)
            {
               _loc2_ = _loc3_;
            }
            else if(_loc4_ && _loc4_.nation > 0)
            {
               _loc2_ = m_data.country + "_" + _loc3_;
            }
            else
            {
               _loc2_ = _loc3_;
            }
         }
         else
         {
            _loc2_ = m_data.country + "_0";
         }
         return _loc2_;
      }
      
      private function playExtraMc(param1:Matrix = null) : void
      {
         if(!this.m_mcExtra)
         {
            switch(int(this.m_data.getExtraConsumeType()) - 1)
            {
               case 0:
                  m_mcExtra = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_ExtraConsume_1") as MovieClip;
            }
            if(this.m_mcExtra)
            {
               this.addChild(m_mcExtra);
               m_mcExtra.x = -m_mcExtra.width / 2;
               this.renderExtraMc(m_mcExtra);
            }
         }
      }
      
      private function playTitleMc(param1:Matrix) : void
      {
         if(!m_mcTitle)
         {
            m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + PassTitleData.getTitleResId(m_data.curPassTitle)) as MovieClip;
            this.addChild(m_mcTitle);
            m_mcTitle.x = -m_mcTitle.width / 2;
            if(m_data.curPassTitle >= 82 && m_data.curPassTitle <= 93 || m_data.curPassTitle >= 67 && m_data.curPassTitle <= 70 || m_data.curPassTitle >= 109 && m_data.curPassTitle <= 114 || m_data.curPassTitle >= 129 && m_data.curPassTitle <= 134)
            {
               if(m_data.curPassTitle == 83)
               {
                  m_mcTitlePosY = 20;
               }
               else
               {
                  m_mcTitlePosY = 10;
               }
            }
            else if(m_data.curPassTitle >= 95 && m_data.curPassTitle <= 97)
            {
               m_mcTitlePosY = 16;
            }
            else if(m_data.wheelSportTitle == 135 || m_data.wheelSportTitle == 136 || m_data.wheelSportTitle == 138)
            {
               m_mcTitlePosY = 16;
            }
            else
            {
               m_mcTitlePosY = 0;
            }
            renderTitle();
         }
      }
      
      private function playPassTitleMc(param1:Matrix) : void
      {
         var _loc2_:Number = NaN;
         if(!m_mcPassTitle)
         {
            m_mcPassTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + PassTitleData.getWheelTitleResId(m_data.wheelSportTitle)) as MovieClip;
            _loc2_ = PassTitleData.getTitleScale(m_data.wheelSportTitle);
            m_mcPassTitle.scaleX = _loc2_;
            m_mcPassTitle.scaleY = _loc2_;
            this.addChild(m_mcPassTitle);
            m_mcPassTitle.x = -m_mcPassTitle.width / 2;
            renderPassTitleMC();
         }
      }
      
      private function drawPassTitle(param1:Matrix) : void
      {
         var _loc7_:String = null;
         var _loc4_:BitmapData = null;
         var _loc3_:Number = NaN;
         var _loc8_:Matrix = null;
         var _loc9_:BitmapData = null;
         var _loc5_:BitmapData = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         if(this is VipPet || this is RidePet)
         {
            return;
         }
         if(this is Player4Buffer)
         {
            return;
         }
         if(this is Player4Story && this.m_data.id != GameData.g_id)
         {
            return;
         }
         var _loc10_:PassTitleData = PassTitleData.getTitleDataById(m_data.curPassTitle);
         if(_loc10_ && _loc10_.showType == 2)
         {
            playTitleMc(param1);
         }
         else
         {
            _loc7_ = getPassTitleIndex(m_data.curPassTitle);
            _loc4_ = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc7_);
            param1.identity();
            if(_loc4_)
            {
               _loc3_ = PassTitleData.getTitleScale(m_data.curPassTitle);
               if(_loc3_ != 1)
               {
                  _loc8_ = new Matrix();
                  _loc8_.scale(_loc3_,_loc3_);
                  _loc9_ = new BitmapData(_loc4_.width * _loc3_,_loc4_.height * _loc3_,true,0);
                  _loc9_.draw(_loc4_,_loc8_);
                  _loc4_ = _loc9_;
               }
               _loc5_ = m_nameBitmapData;
               _loc2_ = _loc4_.width > _loc5_.width ? _loc4_.width : _loc5_.width;
               _loc6_ = _loc4_.height + _loc5_.height - 15;
               m_nameBitmapData = new BitmapData(_loc2_,_loc6_,true,0);
               param1.tx = _loc2_ / 2 - _loc4_.width / 2;
               m_nameBitmapData.draw(_loc4_,param1);
               param1.tx = _loc2_ / 2 - _loc5_.width / 2;
               param1.ty = _loc4_.height - 20;
               m_nameBitmapData.draw(_loc5_,param1);
            }
         }
      }
      
      private function drawPassTitle1(param1:Matrix) : void
      {
         var _loc6_:String = null;
         var _loc5_:BitmapData = null;
         var _loc3_:Number = NaN;
         var _loc7_:Matrix = null;
         var _loc9_:BitmapData = null;
         var _loc4_:BitmapData = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         if(this is VipPet || this is RidePet)
         {
            return;
         }
         if(this is Player4Buffer)
         {
            return;
         }
         if(this is Player4Story && this.m_data.id != GameData.g_id)
         {
            return;
         }
         var _loc10_:PassTitleData = PassTitleData.getTitleDataById(m_data.wheelSportTitle);
         if(_loc10_ && _loc10_.showType == 2)
         {
            playPassTitleMc(param1);
         }
         else
         {
            _loc6_ = PassTitleData.getWheelTitleResId(m_data.wheelSportTitle);
            if(_loc10_.nation > 0)
            {
               _loc5_ = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + m_data.country + "_" + _loc6_);
            }
            else
            {
               _loc5_ = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc6_);
            }
            param1.identity();
            if(_loc5_)
            {
               _loc3_ = PassTitleData.getTitleScale(m_data.wheelSportTitle);
               if(_loc3_ != 1)
               {
                  _loc7_ = new Matrix();
                  _loc7_.scale(_loc3_,_loc3_);
                  _loc9_ = new BitmapData(_loc5_.width * _loc3_,_loc5_.height * _loc3_,true,0);
                  _loc9_.draw(_loc5_,_loc7_);
                  _loc5_ = _loc9_;
               }
               _loc4_ = m_nameBitmapData;
               _loc8_ = _loc5_.width > _loc4_.width ? _loc5_.width : _loc4_.width;
               _loc2_ = _loc5_.height + _loc4_.height - 15;
               m_nameBitmapData = new BitmapData(_loc8_,_loc2_,true,0);
               param1.tx = _loc8_ / 2 - _loc5_.width / 2;
               m_nameBitmapData.draw(_loc5_,param1);
               param1.tx = _loc8_ / 2 - _loc4_.width / 2;
               param1.ty = _loc5_.height - 20;
               m_nameBitmapData.draw(_loc4_,param1);
            }
         }
      }
      
      public function updateNameAndTitle() : void
      {
         drawNameAndTitle();
      }
      
      public function drawEmoji() : void
      {
         if(m_data.emojiId > 0)
         {
            playEmojiMc();
         }
         else
         {
            stopEmojiMc();
         }
      }
      
      public function drawHeadMask() : void
      {
         if(!this.m_mcHeadMask)
         {
            m_mcHeadMask = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_SoulMask_" + m_data.soulMaskId) as MovieClip;
            if(m_mcHeadMask)
            {
               this.addChild(m_mcHeadMask);
               this.renderHeadMaskMc(this.m_mcHeadMask);
            }
         }
      }
      
      public function removeHeadMask() : void
      {
         if(this.m_mcHeadMask)
         {
            if(this.m_mcHeadMask.parent)
            {
               this.m_mcHeadMask.parent.removeChild(this.m_mcHeadMask);
               this.m_mcHeadMask.stop();
               this.m_mcHeadMask = null;
            }
         }
      }
      
      public function drawExtraConsume() : void
      {
         if(!this.m_mcExtra)
         {
            this.playExtraMc();
         }
         if(this.m_mcExtra)
         {
            this.m_mcExtra.gotoAndStop(this.m_data.arrowCount + 1);
         }
      }
      
      public function playEmojiMc(param1:Matrix = null) : void
      {
         if(!m_mcEmoji)
         {
            this.m_mcEmojiBg = Global.g_ResourcesManager.getResForDisObj("fla_EmojiBg_Mc") as MovieClip;
            m_mcEmojiBg.x = -m_mcEmojiBg.width / 2;
            this.addChild(m_mcEmojiBg);
            m_mcEmoji = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + m_data.emojiId) as MovieClip;
            this.addChild(m_mcEmoji);
            m_mcEmoji.x = -m_mcEmoji.width / 2;
            renderEmojiMc(m_mcEmojiBg);
            renderEmojiMc(m_mcEmoji);
         }
      }
      
      public function stopEmojiMc() : void
      {
         if(m_mcEmoji)
         {
            m_mcEmoji.parent.removeChild(m_mcEmoji);
            m_mcEmoji.stop();
            m_mcEmoji = null;
         }
         if(m_mcEmojiBg)
         {
            m_mcEmojiBg.parent.removeChild(m_mcEmojiBg);
            m_mcEmojiBg.stop();
            m_mcEmojiBg = null;
         }
      }
      
      private function set defaultFilter(param1:Array) : void
      {
         if(this.m_defaultFilter == param1)
         {
            if(m_isOutNull)
            {
               if(isFilterNull(super.filters) && !isFilterNull(param1))
               {
                  super.filters = param1;
               }
               else if(!isFilterNull(super.filters) && isFilterNull(param1))
               {
                  super.filters = param1;
               }
            }
            return;
         }
         if(m_isOutNull)
         {
            super.filters = param1;
         }
         if(!super.filters || super.filters.length <= 0)
         {
            super.filters = param1;
         }
         m_defaultFilter = param1;
      }
      
      private function isFilterNull(param1:Array) : Boolean
      {
         return !super.filters || super.filters.length <= 0;
      }
      
      protected function setDefaultFilter() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         var _loc3_:* = null;
         if(m_data.social == GameData.me.social)
         {
            this.defaultFilter = null;
         }
         else
         {
            this.defaultFilter = F5;
         }
      }
      
      protected function renderFrontShadow(param1:int, param2:Boolean = true) : void
      {
         var _loc4_:BitmapData = null;
         var _loc6_:* = null;
         var _loc3_:Number = NaN;
         var _loc7_:String = null;
         var _loc5_:Array = null;
         if(m_stopRenderShadowAndName || !param2)
         {
            return;
         }
         if(staticCFG.bShadowShow)
         {
            if(m_shadowType != 0)
            {
               m_shadow.height = m_h;
               m_shadow.render(param1);
            }
            else
            {
               m_shadowMatrix.identity();
               if(m_frontShadowType > 0)
               {
                  _loc7_ = FootRenderController.instance.getFootIconNameById(m_frontShadowType);
                  _loc4_ = m_bitmapDataHolder.getResForBitmap(_loc7_);
               }
               if(_loc4_ == null)
               {
                  return;
               }
               _loc5_ = FootRenderController.instance.getFootIconPositionById(m_backShadowType);
               if(_loc5_ != null && _loc5_.length == 2)
               {
                  m_shadowMatrix.tx = _loc5_[0];
                  m_shadowMatrix.ty = _loc5_[1];
               }
               else
               {
                  m_shadowMatrix.tx = -(int(_loc4_.width * 0.5));
                  m_shadowMatrix.ty = -(int(_loc4_.height * 0.5)) - m_h;
               }
               if(m_h < 0)
               {
                  _loc3_ = 1 + m_h / (2 * 560);
                  if(_loc3_ < 0)
                  {
                     _loc3_ = 0;
                  }
                  m_shadowMatrix.scale(_loc3_,_loc3_);
                  m_shadowMatrix.ty *= 1 / _loc3_;
               }
               m_shape.graphics.beginBitmapFill(_loc4_,m_shadowMatrix,false);
               m_shape.graphics.drawRect(m_shadowMatrix.tx,m_shadowMatrix.ty,_loc4_.width,_loc4_.height);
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
      
      protected function onDanChange(param1:Event) : void
      {
         var _loc2_:PlayerData = param1.target as PlayerData;
         _loc2_.titleOptionChanged = true;
         this.updateNameAndTitle();
      }
      
      private function onChangeRun(param1:Event) : void
      {
         BattleUtils.cerateMoveData(1);
      }
      
      private function onChangeStopRun(param1:Event) : void
      {
         BattleUtils.cerateMoveData(0);
      }
      
      public function showDaShen() : void
      {
         if(!godMovie)
         {
            godMovie = new SoulGodShowMovie();
         }
         godMovie.start(this);
      }
   }
}

