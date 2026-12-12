package control.player
{
   import animation.ITween;
   import cfg.md5CFG;
   import cfg.staticCFG;
   import control.MessageControl;
   import control.TweenControl;
   import control.ai.AIManager;
   import control.ai.MonsterSkillAIManager;
   import control.catchCat.CatchCatCheck;
   import control.data.DataActionControl;
   import control.data.DataMonsterControl;
   import control.events.MapEvent;
   import control.map.MapControl;
   import control.map.MapGridControl;
   import control.map.astar.Node;
   import control.render.RenderContainerControl;
   import data.ActionData;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.RoleData;
   import data.SceneDropItemData;
   import data.TestResult;
   import data.baseData.RolePosData;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.events.EventDispatcher;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.desperatePass.DesperatePassControl;
   import func.sportGameThird.SportGameThirdControl;
   import net.protocol.game.Send;
   import newFunc.bonFire.BonFireControl;
   import newFunc.worldTreasure.WorldTreasureControl;
   import ui.adventure.AdventureMapContorl;
   import ui.newGuide.NewGuideControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class MoveAllPlayerControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:MoveAllPlayerControl;
      
      private var m_curSwithID:int;
      
      private var m_dropItemPicedArr:Array;
      
      private var m_SendTimeInterval:int = 500;
      
      private var m_currentSendTime:int = 0;
      
      private var m_frameTime:int = 1000;
      
      private var m_maxDis:int = 0;
      
      private var m_point:Point;
      
      public var m_behaviacTreeTime:int = 200;
      
      public var m_curbehaviacTreeTime:int = 0;
      
      public var mon_behaviacTreeTime:int = 100;
      
      public var mon_curbehaviacTreeTime:int = 0;
      
      private var m_mpMode3Checktime:int = 0;
      
      private var m_mpMode3PerTime:int = 1000;
      
      private var m_nearArr:Array = [];
      
      private const SEND_COOL_TIME:int = 1000;
      
      private var m_dropItemAllGetArr:Array;
      
      private var m_sendAllGetTime:int;
      
      public function MoveAllPlayerControl()
      {
         super();
         m_dropItemPicedArr = [];
         m_dropItemAllGetArr = [];
         if(g_instance)
         {
            throw Error("单列!");
         }
         TweenControl.getInstance().movePlayerTween = this;
      }
      
      public static function getInstance() : MoveAllPlayerControl
      {
         if(g_instance == null)
         {
            g_instance = new MoveAllPlayerControl();
         }
         return g_instance;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc5_:PlayerData = null;
         var _loc4_:MonsterData = null;
         var _loc3_:Dictionary = GameData.g_playerList.map.content;
         for each(_loc5_ in _loc3_)
         {
            moveRole(_loc5_,param1);
            MpMode3ValueChange(_loc5_,param1);
         }
         var _loc2_:Dictionary = GameData.g_monsterList.map.content;
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.HP > 0)
            {
               monsterAI(_loc4_,param1);
            }
         }
         checkIfNearDropItem();
         checkIfSendDropItemAllGet(param1);
         sendPlayerStateWhenJump(param1);
      }
      
      private function checkMonsterBehaviacTree(param1:MonsterData, param2:int) : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         mon_curbehaviacTreeTime += param2;
      }
      
      private function sendPlayerStateWhenJump(param1:int) : void
      {
         var _loc2_:IroleData = null;
         if(staticCFG.GameArea != 1)
         {
            _loc2_ = GameData.me;
            if(_loc2_)
            {
               if(_loc2_.actID == 5 || _loc2_.actID == 6 || _loc2_.actID == 35)
               {
                  m_currentSendTime += param1;
                  if(m_currentSendTime >= m_SendTimeInterval)
                  {
                     MessageControl.getInstance().sendMeMoveCMD();
                     m_currentSendTime %= m_SendTimeInterval;
                  }
               }
            }
         }
      }
      
      private function checkIfNearDropItem() : void
      {
         var _loc1_:SceneDropItemData = null;
         if(SportGameThirdControl.getInstance().checkIsTreasurePass() || SportGameThirdControl.getInstance().checkRedPacketCollect())
         {
            m_nearArr.length = 0;
            if(staticCFG.GameArea != 1 || SportGameThirdControl.getInstance().checkRedPacketCollect())
            {
               for each(_loc1_ in GameData.g_sceneDropItemDataList.content)
               {
                  if(!_loc1_.picked)
                  {
                     if(Math.abs(_loc1_.x - GameData.me.x) <= 50)
                     {
                        if(Math.abs(_loc1_.y - GameData.me.y) <= 30)
                        {
                           m_nearArr.push(_loc1_);
                        }
                     }
                  }
               }
               SportGameThirdControl.getInstance().checkIsNear(m_nearArr);
            }
            return;
         }
         if(staticCFG.GameArea != 1)
         {
            for each(_loc1_ in GameData.g_sceneDropItemDataList.content)
            {
               if(!_loc1_.picked)
               {
                  if(Math.abs(_loc1_.x - GameData.me.x) <= 50)
                  {
                     if(Math.abs(_loc1_.y - GameData.me.y) <= 30)
                     {
                        m_nearArr.push(_loc1_.id);
                        this.pickupOneItem(_loc1_);
                        continue;
                     }
                  }
                  if(m_nearArr.indexOf(_loc1_.id) != -1)
                  {
                     m_nearArr.splice(m_nearArr.indexOf(_loc1_.id),1);
                  }
               }
            }
            if(m_dropItemPicedArr.length > 0)
            {
               MessageControl.getInstance().sendDropItemPickup(m_dropItemPicedArr);
               m_dropItemPicedArr.length = 0;
            }
         }
      }
      
      private function MpMode3ValueChange(param1:PlayerData, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
         {
            return;
         }
         var _loc5_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.soulID);
         if((param1 as RoleData).m_curGMPSTate && _loc5_.extraSkillConsume[0] == 4)
         {
            _loc6_ = int(_loc5_.extraSkillConsume[4]);
            _loc7_ = 1000;
            (param1 as RoleData).m_curGMPTime += param2;
            if((param1 as RoleData).m_curGMPTime > _loc7_)
            {
               (param1 as RoleData).curGMP += _loc6_;
               (param1 as RoleData).m_curGMPTime -= _loc7_;
               RoleInfoManager.updateRoleGMP(param1 as RoleData);
            }
         }
         if(_loc5_.mpMode == 3 && param1.superEvolutionType > 0)
         {
            (param1 as RoleData).m_curFMPTime += param2;
            if((param1 as RoleData).m_curFMPTime > m_mpMode3PerTime)
            {
               switch(int(param1.superEvolutionType) - 1)
               {
                  case 0:
                     (param1 as RoleData).curEMP += 2;
                     RoleInfoManager.updateRole(param1 as RoleData);
                     break;
                  case 1:
                     _loc3_ = -3;
                     if((param1 as IroleData).buffContainer)
                     {
                        _loc4_ = (param1 as IroleData).buffContainer.empFmpChange();
                        if(_loc4_[0] == 2 && _loc4_[1] != 0)
                        {
                           _loc3_ = int(_loc4_[1]);
                        }
                     }
                     (param1 as RoleData).curFMP += _loc3_;
                     RoleInfoManager.updateRole(param1 as RoleData);
               }
               (param1 as RoleData).m_curFMPTime -= m_mpMode3PerTime;
            }
            return;
         }
      }
      
      public function pickupOneItem(param1:SceneDropItemData) : void
      {
         if(param1.picked == true)
         {
            return;
         }
         if(param1.pickUpSoulId > 0 && GameData.me.soulID != param1.pickUpSoulId)
         {
            return;
         }
         if(param1.owner > 0 && GameData.me.id != param1.owner)
         {
            return;
         }
         param1.picked = true;
         if(param1.dropType == 1)
         {
            m_dropItemAllGetArr.push(param1.id);
         }
         else
         {
            m_dropItemPicedArr.push(param1.id);
         }
      }
      
      private function checkIfSendDropItemAllGet(param1:int) : void
      {
         m_sendAllGetTime += param1;
         if(m_sendAllGetTime >= 1000)
         {
            m_sendAllGetTime -= 1000;
            if(m_dropItemAllGetArr.length > 0)
            {
               Send.sendPickupAllGetDropItem(m_dropItemAllGetArr);
               m_dropItemAllGetArr = [];
            }
         }
      }
      
      public function onSwitchMap() : void
      {
         if(staticCFG.GameArea == 1)
         {
            staticCFG.currentMoveXSpeed = 0.25;
            staticCFG.currentMoveYSpeed = 0.15;
         }
         else
         {
            staticCFG.currentMoveXSpeed = 0.25;
            staticCFG.currentMoveYSpeed = 0.15;
         }
      }
      
      public function roleMovePoint(param1:Number) : void
      {
         var _loc11_:int = 0;
         var _loc9_:PlayerData = GameData.me;
         if(!GameData.g_isClassicMode && !staticCFG.isHideScene())
         {
            this.clearFindPath();
            NewGuideControl.getInstance().continueDoTask();
            return;
         }
         var _loc5_:Boolean = AIManager.checkDistance(_loc9_.x,_loc9_.y,_loc9_.desPos.x,_loc9_.desPos.y,100);
         if(!_loc9_.findPath || _loc9_.findPath.length == 0 || _loc5_)
         {
            this.clearFindPath();
            NewGuideControl.getInstance().walkCompleteContinueGuide();
            MessageControl.getInstance().sendMeMoveCMD();
            return;
         }
         var _loc10_:Node = _loc9_.findPath[0];
         var _loc7_:Point = MapGridControl.getInstance().getGridXYByMapXY(_loc9_.x,_loc9_.y);
         if(!_loc9_.nextPos)
         {
            _loc9_.nextPos = new RolePosData();
         }
         _loc11_ = _loc9_.desPos.x - _loc9_.x > 0 ? 1 : -1;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(_loc7_.x > _loc10_.x)
         {
            _loc9_.nextPos.x = _loc10_.x * MapGridControl.getInstance().mapGridW;
         }
         else if(_loc7_.x < _loc10_.x)
         {
            _loc9_.nextPos.x = _loc10_.x * MapGridControl.getInstance().mapGridW + MapGridControl.getInstance().mapGridW;
         }
         else
         {
            _loc9_.nextPos.x = _loc9_.x;
         }
         if(_loc7_.y > _loc10_.y)
         {
            _loc9_.nextPos.y = _loc10_.y * MapGridControl.getInstance().mapGridH;
         }
         else if(_loc7_.y < _loc10_.y)
         {
            _loc9_.nextPos.y = _loc10_.x * MapGridControl.getInstance().mapGridH + MapGridControl.getInstance().mapGridH;
         }
         else
         {
            _loc9_.nextPos.y = _loc9_.y;
         }
         if(_loc9_.nextPos.x != _loc9_.x)
         {
            _loc4_ = _loc9_.nextPos.x - _loc9_.x > 0 ? 1 : -1;
         }
         if(_loc9_.nextPos.y != _loc9_.y)
         {
            _loc2_ = _loc9_.nextPos.y - _loc9_.y > 0 ? 1 : -1;
         }
         _loc9_.panelDir = _loc11_;
         _loc9_.actID = 3;
         var _loc6_:int = staticCFG.currentMoveXSpeed * param1 * _loc9_.speed * 0.001;
         var _loc3_:int = staticCFG.currentMoveYSpeed * param1 * _loc9_.speed * 0.001;
         _loc6_ *= _loc4_;
         _loc3_ *= _loc2_;
         _loc9_.moveSpeedX = _loc6_ * _loc4_;
         _loc9_.moveSpeedY = _loc3_ * _loc2_;
         var _loc8_:Point = proofDir(_loc9_,_loc6_,_loc3_);
         if(_loc9_.x == _loc8_.x && _loc9_.y == _loc8_.y)
         {
            if(_loc9_.findPath.length > 0)
            {
               _loc9_.findPath.shift();
            }
         }
         _loc9_.x = int(_loc8_.x);
         _loc9_.y = int(_loc8_.y);
         this.checkGrid();
         if(_loc9_ == GameData.me && _loc9_.curSkillID == 0)
         {
            m_frameTime -= param1;
            if(m_frameTime < 0)
            {
               m_frameTime = 200;
               if(!GameData.g_isClassicMode && staticCFG.GameArea == 1)
               {
                  MessageControl.getInstance().sendMeMoveCMD();
               }
            }
         }
         if(!NewGuideControl.getInstance().autoWalk)
         {
            BonFireControl.getInstance().checkInBonFireArea();
         }
      }
      
      private function checkGrid() : void
      {
         var _loc3_:Node = null;
         var _loc1_:int = 0;
         var _loc2_:Point = MapGridControl.getInstance().getGridXYByMapXY(GameData.me.x,GameData.me.y);
         _loc1_ = 0;
         while(_loc1_ < GameData.me.findPath.length)
         {
            _loc3_ = GameData.me.findPath[_loc1_];
            if(_loc2_.x == _loc3_.x && _loc2_.y == _loc3_.y)
            {
               GameData.me.findPath.shift();
               break;
            }
            _loc1_++;
         }
      }
      
      private function clearFindPath() : void
      {
         var _loc1_:PlayerData = GameData.me;
         _loc1_.actID = 1;
         _loc1_.desPos = null;
         _loc1_.nextPos = null;
         _loc1_.findPath = null;
      }
      
      private function moveRole(param1:PlayerData, param2:int) : void
      {
         var _loc11_:Point = null;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:Number = NaN;
         var _loc12_:Number = NaN;
         if(GameData.g_isClassicMode && Boolean(staticCFG.isHideScene()))
         {
            return;
         }
         if(GameData.me && param1.id == GameData.me.id && (GameData.me.findPath && GameData.me.findPath.length > 0))
         {
            roleMovePoint(param2);
         }
         if(WorldTreasureControl.getInstance().checkSelectBuffStatus())
         {
            return;
         }
         if(WorldTreasureControl.getInstance().checkSelectSkillStatus())
         {
            return;
         }
         if(DesperatePassControl.getInstance().checkSkillLvSelectStatus())
         {
            return;
         }
         if(param1.actID != 32 && param1.actID != 2 && param1.actID != 3 && param1.actID != 5 && param1.actID != 37 && param1.actID != 34 && param1.actID != 35 && param1.actID != 6 && param1.actID != 102 && param1.actID != 101 && param1.actID != 60 && param1.actID != 61)
         {
            return;
         }
         if(param1.buffContainer && param1.buffContainer.blockKeyMove(-1))
         {
            return;
         }
         var _loc10_:Number = RenderContainerControl.getInstance().getRoleSpeed(param1);
         param2 *= _loc10_;
         var _loc6_:int = param1.dir & (8 | 0x0A);
         var _loc7_:int = param1.dir & (4 | 5);
         if(_loc6_ == 8)
         {
            _loc8_ = -1;
         }
         else if(_loc6_ == 10)
         {
            _loc8_ = 1;
         }
         if(_loc7_ == 5)
         {
            _loc4_ = -1;
         }
         else if(_loc7_ == 4)
         {
            _loc4_ = 1;
         }
         if(CatchCatCheck.getInstance().checkCheat(staticCFG.currentMoveXSpeed,md5CFG.md5check[0]))
         {
            _loc9_ = CatchCatCheck.getInstance().cba(md5CFG.md5check[0]);
         }
         else
         {
            _loc9_ = Number(staticCFG.currentMoveXSpeed);
         }
         if(CatchCatCheck.getInstance().checkCheat(staticCFG.currentMoveYSpeed,md5CFG.md5check[1]))
         {
            _loc12_ = CatchCatCheck.getInstance().cba(md5CFG.md5check[1]);
         }
         else
         {
            _loc12_ = Number(staticCFG.currentMoveYSpeed);
         }
         if(_loc9_ < 0)
         {
            _loc9_ = 0;
         }
         if(_loc12_ < 0)
         {
            _loc12_ = 0;
         }
         var _loc5_:int = _loc9_ * param2 * param1.speed * 0.001;
         var _loc3_:int = _loc12_ * param2 * param1.speed * 0.001;
         _loc5_ *= _loc8_;
         _loc3_ *= _loc4_;
         param1.moveSpeedX = _loc5_;
         param1.moveSpeedY = _loc3_;
         if(param1.h == 0)
         {
            param1.jumpSpeedX = 0;
         }
         if(param1.jumpSpeedX != 0)
         {
            if(isSameDirection(param1.jumpSpeedX,param1.panelDir))
            {
               if(isSameDirection(_loc5_,param1.jumpSpeedX))
               {
                  _loc5_ = 0;
               }
               _loc5_ += param1.jumpSpeedX * param2 * _loc9_ * 0.001;
            }
         }
         if(_loc5_ != 0 || _loc3_ != 0)
         {
            _loc11_ = proofDir(param1,_loc5_,_loc3_);
            param1.x = int(_loc11_.x);
            param1.y = int(_loc11_.y);
            if(param1.footId > 0)
            {
               this.showFoot(param1);
            }
            else if(MapControl.getInstance().showSkinFootMark(param1.skinItem))
            {
               this.showSkinFoot(param1);
            }
            if(param1 == GameData.me && param1.curSkillID == 0)
            {
               m_frameTime -= param2;
               if(m_frameTime < 0)
               {
                  if(staticCFG.GameArea == 3)
                  {
                     m_frameTime = 100;
                  }
                  else if(staticCFG.GameArea == 2)
                  {
                     m_frameTime = 200;
                  }
                  else if(staticCFG.GameArea == 1)
                  {
                     m_frameTime = 500;
                  }
                  else
                  {
                     m_frameTime = 200;
                  }
                  if(!GameData.g_isClassicMode || staticCFG.GameArea != 1)
                  {
                     MessageControl.getInstance().sendMeMoveCMD();
                  }
               }
               BonFireControl.getInstance().checkInBonFireArea();
            }
         }
      }
      
      public function showSkinFoot(param1:PlayerData) : void
      {
         var _loc2_:int = 0;
         if(param1.actID == 2 || param1.actID == 3)
         {
            if(param1.footStepFrame >= 6)
            {
               _loc2_ = 0;
               if(param1.footStep == 0)
               {
                  _loc2_ = 29;
                  param1.footStep = 1;
               }
               else
               {
                  _loc2_ = 30;
                  param1.footStep = 0;
               }
               param1.footStepFrame = 0;
               RoleSceneEffectControl.getInstance().addEffectItem(_loc2_,param1.x - 20 * param1.panelDir,param1.y,param1.panelDir,2);
            }
            else
            {
               param1.footStepFrame++;
            }
         }
      }
      
      public function showFoot(param1:PlayerData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ActionData = null;
         if(param1.actID == 2 || param1.actID == 3)
         {
            if(!param1.buffContainer || param1.buffContainer.getBuffByType(28).length <= 0)
            {
               if(param1.footStepFrame >= 6)
               {
                  _loc4_ = 0;
                  _loc3_ = 2;
                  if(param1.footStep == 0)
                  {
                     _loc4_ = int(param1.leftFootResId);
                     param1.footStep = 1;
                  }
                  else
                  {
                     _loc4_ = int(param1.rightFootResId);
                     param1.footStep = 0;
                  }
                  param1.footStepFrame = 0;
                  _loc2_ = DataActionControl.getInstance().getActionData("ACT_movie",-1,_loc4_);
                  if(_loc2_)
                  {
                     RoleSceneEffectControl.getInstance().addEffectItem(_loc4_,param1.x - _loc2_.m_x * param1.panelDir,param1.y,param1.panelDir,2);
                  }
               }
               else
               {
                  param1.footStepFrame++;
               }
            }
         }
      }
      
      public function isSameDirection(param1:Number, param2:Number) : Boolean
      {
         if(param1 == 0)
         {
            if(param2 != 0)
            {
               return false;
            }
            return true;
         }
         if(param2 == 0)
         {
            if(param1 != 0)
            {
               return false;
            }
            return true;
         }
         return param1 / Math.abs(param1) == param2 / Math.abs(param2);
      }
      
      public function proofDir(param1:IroleData, param2:Number, param3:Number) : Point
      {
         var _loc5_:int = 0;
         var _loc7_:Number = param1.x + param2;
         var _loc6_:Number = param1.y + param3;
         var _loc8_:TestResult = MapGridControl.getInstance().hitTestMap(param1.x,param1.y,_loc7_,_loc6_);
         var _loc4_:Point = new Point(_loc7_,_loc6_);
         if(_loc8_.ceaseX)
         {
            _loc4_.x = MapGridControl.getInstance().mapBoardCheckX(param1.x,param1.y,_loc7_,_loc6_);
         }
         if(_loc8_.ceaseY)
         {
            _loc4_.y = MapGridControl.getInstance().mapBoardCheckY(_loc4_.x,param1.y,_loc4_.x,_loc6_);
         }
         if(RoleBulletControl.getInstance().checkExitShootBlockArea(_loc4_.x,_loc4_.y))
         {
            _loc4_.x = param1.x;
            _loc4_.y = param1.y;
         }
         checkSwitchMap(param1,_loc8_);
         if(this.m_maxDis > 0)
         {
            _loc5_ = Point.distance(this.m_point,_loc4_);
            if(_loc5_ > this.m_maxDis)
            {
               _loc4_.x = param1.x;
               _loc4_.y = param1.y;
            }
         }
         return _loc4_;
      }
      
      public function updateMaxDis(param1:int) : void
      {
         this.m_maxDis = param1;
         this.m_point = new Point(GameData.me.x,GameData.me.y);
         GameData.me.updateMaxDis(param1);
      }
      
      public function set curSwithID(param1:int) : void
      {
         var _loc2_:String = null;
         if(AdventureMapContorl.getInstance().checkIsWorldTreasure(0))
         {
            if(param1 != m_curSwithID)
            {
               if(RoleDropItemControl.getInstance().checkExitDropItem())
               {
                  _loc2_ = "掉落物未拾取";
                  if(!PromptControl.getInstance().checkExitAutoDestroyText(_loc2_))
                  {
                     PromptControl.getInstance().autoDestroyText(_loc2_);
                  }
               }
               else
               {
                  dispatchEvent(new MapEvent(MapEvent.MAP_SWITCHID_CHANGE,param1));
                  m_curSwithID = param1;
               }
            }
         }
         else
         {
            if(param1 != m_curSwithID)
            {
               dispatchEvent(new MapEvent(MapEvent.MAP_SWITCHID_CHANGE,param1));
            }
            m_curSwithID = param1;
         }
      }
      
      public function get curSwithID() : int
      {
         return m_curSwithID;
      }
      
      private function checkSwitchMap(param1:IroleData, param2:TestResult) : void
      {
         if(param1.id == GameData.g_id)
         {
            if(MapGridControl.getInstance().enableSwitch == false)
            {
               return;
            }
            if(param2.walkable)
            {
               if(param2.value != 0 && curSwithID == 0)
               {
                  curSwithID = param2.value;
               }
               else
               {
                  curSwithID = 0;
               }
            }
            else if(curSwithID == 0)
            {
               curSwithID = MapGridControl.getInstance().getTransportMapIdByMapXY(param1.x,param1.y);
            }
         }
      }
      
      private function monsterAI(param1:MonsterData, param2:Number) : void
      {
         var _loc4_:MonsterInfo = null;
         var _loc3_:SkillData = null;
         if(param1.clientAI)
         {
            _loc4_ = DataMonsterControl.getInstance().getMonInfo(param1.classID);
            if(_loc4_)
            {
               _loc4_.refreshSkillCoolTime(param2);
            }
            param1.monsetAIData.refreshEscapeTime(DateManage.getInstance().getTime().time);
         }
         if(param1.buffContainer && param1.buffContainer.blockKeyMove(-1))
         {
            return;
         }
         if(param1.curSkillID != 0)
         {
            return;
         }
         var _loc5_:Number = RenderContainerControl.getInstance().getRoleSpeed(param1);
         param2 *= _loc5_;
         if(param1.h != 0 || param1.speedZ != 0)
         {
            if(param1.jumpSpeedX != 0)
            {
               param1.x += param1.jumpSpeedX * param2 * 2;
            }
            return;
         }
         if(param1.clientAI && param1.curSkillID == 0)
         {
            if(param1.actID == 1 || param1.actID == 2 || param1.actID == 3)
            {
               if(param1.monsetAIData.canCheckAttack(DateManage.getInstance().getTime().time))
               {
                  _loc3_ = MonsterSkillAIManager.checkAttack(param1);
                  if(_loc3_)
                  {
                     param1.actID = 1;
                     Send.monsterMove(param1.id,int(param1.x),int(param1.y),int(param1.h),param1.dir,param1.panelDir,param1.actID);
                     MonsterSkillAIManager.releaseSkill(_loc3_,param1);
                     return;
                  }
               }
            }
         }
         if(param1.desPos.compare(param1.pos))
         {
            if(param1.actID == 8 || param1.actID == 9 || param1.actID == 12 || param1.actID == 10)
            {
               return;
            }
            if(param1.actID == 2 || param1.actID == 3)
            {
               param1.actID = 1;
            }
            AIManager.monsterStandAi(param1);
            return;
         }
         if(param1.actID == 2 || param1.actID == 3 || param1.actID == 5 || param1.actID == 6)
         {
            AIManager.monsterWalkAI(param1,param2);
         }
         else if(param1.actID == 8 || param1.actID == 9 || param1.actID == 12)
         {
            AIManager.monsterHurtAI(param1,param2);
         }
      }
      
      public function clear() : void
      {
         curSwithID = 0;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

